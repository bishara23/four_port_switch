
// switch_test.sv

module switch_test;
  import packet_pkg::*;


  //params

  localparam int unsigned NUM_PORTS            = 4;
  localparam int unsigned PKTS_PER_VC          = 600;
  localparam int unsigned POST_RUN_SETTLE_CYC  = 10;

  localparam int unsigned WAIT_DRAIN_STABLE    = 50;
  localparam int unsigned WAIT_EXPECT_TIMEOUT  = 200_000;
  localparam int unsigned WAIT_DRAIN_TIMEOUT   = 400_000;

  localparam int unsigned DIR_CONTEND_PKTS_PER_SRC = 5;

  localparam bit DO_RESET_DURING_TRAFFIC  = 1;


  //clk / rst_n

  bit clk = 0;
  always #5 clk = ~clk;
  bit rst_n;


  //phase tracking for accounting

  typedef enum int unsigned { PH_RAND = 0, PH_DIR = 1 } phase_e;
  phase_e cur_phase;

  //RANDOM accounting
  int unsigned attempted_rand [NUM_PORTS];
  int unsigned accepted_rand  [NUM_PORTS];
  int unsigned drop_full_rand [NUM_PORTS];

  //DIRECTED accounting
  int unsigned attempted_dir  [NUM_PORTS];
  int unsigned accepted_dir   [NUM_PORTS];
  int unsigned drop_full_dir  [NUM_PORTS];

  mailbox #(packet) exp_mbx;


  // Interfaces + DUT

  port_if port0(clk, rst_n), port1(clk, rst_n), port2(clk, rst_n), port3(clk, rst_n);

  switch_4port dut(
	.clk  (clk),
	.rst_n(rst_n),
	.port0(port0), .port1(port1), .port2(port2), .port3(port3)
  );


  // coverage component

  coverage_comp #(
	.NUM_PORTS   (4),
	.RR_W        (2),
	.ST_IDLE_VAL (0)
  ) cov_u (
	.clk         (clk),
	.rst_n       (rst_n),

	.state       (dut.state),
	.pending_mask(dut.pending_mask),
	.rr_ptr      (dut.rr_ptr),
	.grant_valid (dut.grant_valid_q),
	.grant_idx   (dut.grant_idx_q),

	.valid_in    ('{port0.valid_in, port1.valid_in, port2.valid_in, port3.valid_in}),
	.fifo_full   (dut.in_fifo_full),
	.fifo_wr_en  (dut.in_fifo_wr_en)
  );

  // ---------------------------------------------------------
  // FSM coverage - we wanna see if all legal transitions satisfied

  covergroup cg_fsm @(posedge clk);
	option.per_instance = 1;

	cp_state: coverpoint dut.state iff (rst_n) {
	  bins IDLE  = {dut.ST_IDLE};
	  bins RECV  = {dut.ST_RECV};
	  bins ROUTE = {dut.ST_ROUTE};
	  bins SEND  = {dut.ST_SEND};

	  bins IDLE_to_RECV   = (dut.ST_IDLE  => dut.ST_RECV);
	  bins RECV_to_ROUTE  = (dut.ST_RECV  => dut.ST_ROUTE);

	  bins ROUTE_to_SEND  = (dut.ST_ROUTE => dut.ST_SEND);
	  bins ROUTE_to_RECV  = (dut.ST_ROUTE => dut.ST_RECV);
	  bins ROUTE_to_IDLE  = (dut.ST_ROUTE => dut.ST_IDLE);

	  bins SEND_to_ROUTE  = (dut.ST_SEND  => dut.ST_ROUTE);
	}
  endgroup
  cg_fsm fsm_cov = new();

  // ----------------------------------------------------------
  // RESET assertions 

  //we check reset behavior starting ONE clock later using |=>.

  //after reset is observed low on a clock edge, outputs must be deasserted next cycle
  property p_reset_valid_out_low_next;
	@(posedge clk)
	  (!rst_n) |=> (
		(port0.valid_out === 1'b0) &&
		(port1.valid_out === 1'b0) &&
		(port2.valid_out === 1'b0) &&
		(port3.valid_out === 1'b0)
	  );
  endproperty

  a_reset_valid_out_low_next: assert property (p_reset_valid_out_low_next)
	else $error("RESET: valid_out not low after 1-cycle reset latency at T=%0t (v0=%b v1=%b v2=%b v3=%b)",
				$time, port0.valid_out, port1.valid_out, port2.valid_out, port3.valid_out);

  //after reset is observed low, all input FIFOs must be empty next cycle
  genvar rgi;
  generate
	for (rgi = 0; rgi < NUM_PORTS; rgi++) begin : GEN_RST_FIFO_EMPTY
	  property p_reset_fifo_empty_next;
		@(posedge clk) (!rst_n) |=> (dut.in_fifo_empty[rgi] === 1'b1);
	  endproperty

	  a_reset_fifo_empty_next: assert property (p_reset_fifo_empty_next)
		else $error("RESET: in_fifo_empty[%0d] not 1 after 1-cycle reset latency at T=%0t (empty=%b)",
					rgi, $time, dut.in_fifo_empty[rgi]);
	end
  endgenerate

  // --------------------------------------------------------------------------
  // FSM arc checking (immediate assertions)   here we search for illegal transitions that occurred

  always @(posedge clk) begin
	  if (!rst_n) begin
		// no checks during reset
	  end else begin
		if ($past(dut.state) == dut.ST_RECV) begin
		  A_FSM_RECV_TO_ROUTE:
		  assert (dut.state == dut.ST_ROUTE)
			else $error("FSM illegal transition: RECV -> %0d at T=%0t", dut.state, $time);
		end

		if ($past(dut.state) == dut.ST_SEND) begin
		  A_FSM_SEND_TO_ROUTE:
		  assert (dut.state == dut.ST_ROUTE)
			else $error("FSM illegal transition: SEND -> %0d at T=%0t", dut.state, $time);
		end

		if ($past(dut.state) == dut.ST_IDLE) begin
		  A_FSM_IDLE_ARC:
		  assert (dut.state == dut.ST_IDLE || dut.state == dut.ST_RECV)
			else $error("FSM illegal transition: IDLE -> %0d at T=%0t", dut.state, $time);
		end

		if ($past(dut.state) == dut.ST_ROUTE) begin
		  A_FSM_ROUTE_ARC:
		  assert (dut.state == dut.ST_SEND ||
				  dut.state == dut.ST_RECV ||
				  dut.state == dut.ST_IDLE)
			else $error("FSM illegal transition: ROUTE -> %0d at T=%0t", dut.state, $time);
		end
	  end
	end


  // ---------------------------------------------------------------------
  //helper: valid_in by index

  function automatic bit get_valid_in(int unsigned idx);
	case (idx)
	  0: return port0.valid_in;
	  1: return port1.valid_in;
	  2: return port2.valid_in;
	  3: return port3.valid_in;
	  default: return 1'b0;
	endcase
  endfunction

  // ---------------------------------------------------
  //protocol/FIFO assertions

  always @(posedge clk) begin
	  if (rst_n) begin
		// FIFO accept rule: never accept when full; accept implies TB tried (valid_in)
		for (int i = 0; i < NUM_PORTS; i++) begin
		  A_FIFO_NO_ACCEPT_WHEN_FULL:
		  assert (!(dut.in_fifo_full[i] && dut.in_fifo_wr_en[i]))
			else $error("FIFO rule violated: accepted while full on in%0d at T=%0t", i, $time);

		  if (dut.in_fifo_wr_en[i]) begin
			A_FIFO_WR_EN_REQUIRES_VALID:
			assert (get_valid_in(i))
			  else $error("FIFO rule violated: wr_en without valid_in on in%0d at T=%0t", i, $time);
		  end
		end

		// Output protocol checks
		if (port0.valid_out) begin
		  A_OUT0_SRC_ONEHOT:
		  assert ($onehot(port0.source_out))
			else $error("out0: non-onehot source_out=%b", port0.source_out);

		  A_OUT0_TGT_NONZERO:
		  assert (port0.target_out != '0)
			else $error("out0: target_out==0");

		  A_OUT0_TGT_INCLUDES_SELF:
		  assert (port0.target_out[0])
			else $error("out0: target_out missing bit0, tgt=%b", port0.target_out);
		end

		if (port1.valid_out) begin
		  A_OUT1_SRC_ONEHOT:
		  assert ($onehot(port1.source_out))
			else $error("out1: non-onehot source_out=%b", port1.source_out);

		  A_OUT1_TGT_NONZERO:
		  assert (port1.target_out != '0)
			else $error("out1: target_out==0");

		  A_OUT1_TGT_INCLUDES_SELF:
		  assert (port1.target_out[1])
			else $error("out1: target_out missing bit1, tgt=%b", port1.target_out);
		end

		if (port2.valid_out) begin
		  A_OUT2_SRC_ONEHOT:
		  assert ($onehot(port2.source_out))
			else $error("out2: non-onehot source_out=%b", port2.source_out);

		  A_OUT2_TGT_NONZERO:
		  assert (port2.target_out != '0)
			else $error("out2: target_out==0");

		  A_OUT2_TGT_INCLUDES_SELF:
		  assert (port2.target_out[2])
			else $error("out2: target_out missing bit2, tgt=%b", port2.target_out);
		end

		if (port3.valid_out) begin
		  A_OUT3_SRC_ONEHOT:
		  assert ($onehot(port3.source_out))
			else $error("out3: non-onehot source_out=%b", port3.source_out);

		  A_OUT3_TGT_NONZERO:
		  assert (port3.target_out != '0)
			else $error("out3: target_out==0");

		  A_OUT3_TGT_INCLUDES_SELF:
		  assert (port3.target_out[3])
			else $error("out3: target_out missing bit3, tgt=%b", port3.target_out);
		end
	  end
	end


  // ----------------------------------
  // wait helpers

  task automatic wait_checker_drained(
	checker #(NUM_PORTS) chk,
	int unsigned stable_need     = WAIT_DRAIN_STABLE,
	int unsigned timeout_cycles  = WAIT_DRAIN_TIMEOUT
  );
	int unsigned stable_cycles;
	int unsigned cycles;
	stable_cycles = 0;
	cycles        = 0;

	while (!rst_n) @(posedge clk);

	while ((stable_cycles < stable_need) && (cycles < timeout_cycles)) begin
	  bit empty_now;
	  @(posedge clk);
	  cycles++;

	  empty_now = 1'b1;

	  for (int p = 0; p < NUM_PORTS; p++) begin
		if (chk.act_mbx[p].num() != 0) empty_now = 1'b0;
	  end

	  if (chk.exp_mbx.num() != 0) empty_now = 1'b0;

	  for (int p = 0; p < NUM_PORTS; p++) begin
		if (chk.exp_q[p].size() != 0) empty_now = 1'b0;
	  end

	  if (empty_now) stable_cycles++;
	  else           stable_cycles = 0;
	end

	if (cycles >= timeout_cycles) begin
	  $display("WARNING: wait_checker_drained() timed out.");
	  $display("  act mbx counts: out0=%0d out1=%0d out2=%0d out3=%0d",
			   chk.act_mbx[0].num(), chk.act_mbx[1].num(), chk.act_mbx[2].num(), chk.act_mbx[3].num());
	  $display("  exp_mbx num   : %0d", chk.exp_mbx.num());
	  $display("  exp_q sizes   : out0=%0d out1=%0d out2=%0d out3=%0d",
			   chk.exp_q[0].size(), chk.exp_q[1].size(), chk.exp_q[2].size(), chk.exp_q[3].size());
	end
  endtask

  task automatic wait_all_expected_seen(
	checker #(NUM_PORTS) chk,
	int unsigned total_injected,
	int unsigned timeout_cycles = WAIT_EXPECT_TIMEOUT
  );
	int unsigned cycles;
	cycles = 0;

	while (!rst_n) @(posedge clk);

	while ((chk.exp_seen < total_injected) && (cycles < timeout_cycles)) begin
	  @(posedge clk);
	  cycles++;
	end

	if (cycles >= timeout_cycles) begin
	  $display("WARNING: wait_all_expected_seen() timed out. exp_seen=%0d / %0d",
			   chk.exp_seen, total_injected);
	end
  endtask

  // --------------------------------------------------------------
  //expected snoop on ACCEPT (reset-safe, phase-aware)

  task automatic snoop_accept_and_publish_expected(
	input int unsigned src_idx,
	mailbox #(packet)  exp_mbx_local
  );
	packet p;
	bit    did_attempt;
	bit    did_accept;

	while (!rst_n) @(posedge clk);

	forever begin
	  @(posedge clk);

	  if (!rst_n) begin
		continue;
	  end

	  did_attempt = 1'b0;
	  case (src_idx)
		0: did_attempt = port0.valid_in;
		1: did_attempt = port1.valid_in;
		2: did_attempt = port2.valid_in;
		3: did_attempt = port3.valid_in;
		default: did_attempt = 1'b0;
	  endcase

	  did_accept  = did_attempt && !dut.in_fifo_full[src_idx];

	  if (did_attempt) begin
		  A_ACCEPT_MATCHES_WR_EN: assert (did_accept == dut.in_fifo_wr_en[src_idx])
		  else $error("ACCEPT mismatch src%0d: (valid&&!full)=%0b but wr_en=%0b at T=%0t",
					  src_idx, did_accept, dut.in_fifo_wr_en[src_idx], $time);
	  end

	  if (did_attempt) begin
		if (cur_phase == PH_RAND) attempted_rand[src_idx]++; else attempted_dir[src_idx]++;
	  end

	  if (did_attempt && !did_accept) begin
		if (cur_phase == PH_RAND) drop_full_rand[src_idx]++; else drop_full_dir[src_idx]++;
	  end

	  if (did_accept) begin
		if (cur_phase == PH_RAND) accepted_rand[src_idx]++; else accepted_dir[src_idx]++;

		p = new($sformatf("exp_src%0d", src_idx));
		case (src_idx)
		  0: begin p.source = port0.source_in; p.target = port0.target_in; p.data = port0.data_in; end
		  1: begin p.source = port1.source_in; p.target = port1.target_in; p.data = port1.data_in; end
		  2: begin p.source = port2.source_in; p.target = port2.target_in; p.data = port2.data_in; end
		  3: begin p.source = port3.source_in; p.target = port3.target_in; p.data = port3.data_in; end
		endcase
		exp_mbx_local.put(p);
	  end
	end
  endtask

  function automatic int unsigned calc_total_accepted_all();
	int unsigned s;
	s = 0;
	for (int i = 0; i < NUM_PORTS; i++) begin
	  s += accepted_rand[i];
	  s += accepted_dir[i];
	end
	return s;
  endfunction
  
  // wait until the FSM reach idle back

  task automatic wait_dut_idle(int unsigned timeout_cycles = 400_000);
	int unsigned c;
	bit no_pending, no_grants, no_full;

	c = 0;
	while (!rst_n) @(posedge clk);

	while (c < timeout_cycles) begin
	  @(posedge clk);
	  c++;

	  no_pending = (dut.pending_mask[0] == 4'b0000) &&
				   (dut.pending_mask[1] == 4'b0000) &&		//we trandferred everything
				   (dut.pending_mask[2] == 4'b0000) &&
				   (dut.pending_mask[3] == 4'b0000);

	  no_grants  = (!dut.grant_valid_q[0]) &&
				   (!dut.grant_valid_q[1]) &&				//no other grands
				   (!dut.grant_valid_q[2]) &&
				   (!dut.grant_valid_q[3]);

	  no_full    = (!dut.in_fifo_full[0]) &&
				   (!dut.in_fifo_full[1]) &&				//no grands and fifos are not full
				   (!dut.in_fifo_full[2]) &&
				   (!dut.in_fifo_full[3]);

	  if ((dut.state == dut.ST_IDLE) && no_pending && no_grants && no_full)
		return;
	end

	$display("WARNING: wait_dut_idle() timed out at T=%0t", $time);
  endtask

  // if fifo have space 

  task automatic drive_when_fifo_has_space(
	int unsigned src_idx,
	packet       p
  );
	while (!rst_n) @(posedge clk);
	while (dut.in_fifo_full[src_idx]) @(posedge clk);

	case (src_idx)
	  0: port0.drive_packet(p);
	  1: port1.drive_packet(p);		//drive packet from port_if
	  2: port2.drive_packet(p);
	  3: port3.drive_packet(p);
	  default: /* do nothing */ ;
	endcase
  endtask

  // task where we force contention on a port that we choose

  task automatic burst_4way_contention_on_output(
	int unsigned out_id,
	int unsigned pkts_per_src = 20
  );
	packet p;
	logic [3:0] tgt_onehot;

	tgt_onehot = 4'b0001 << out_id;

	fork
	  begin : SRC0
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s0_%0d", out_id, k));
		  p.source = 4'b0001;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;		//if target =source then broadcast since its legal to do so
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  drive_when_fifo_has_space(0, p);
		end
	  end
	  begin : SRC1
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s1_%0d", out_id, k));
		  p.source = 4'b0010;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;		//if target =source then broadcast since its legal to do so
		  p.data   = $urandom_range(8'h00, 8'hFF);		
		  drive_when_fifo_has_space(1, p);
		end
	  end
	  begin : SRC2
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s2_%0d", out_id, k));
		  p.source = 4'b0100;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;		//if target =source then broadcast since its legal to do so
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  drive_when_fifo_has_space(2, p);
		end
	  end
	  begin : SRC3
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s3_%0d", out_id, k));
		  p.source = 4'b1000;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;		//if target =source then broadcast since its legal to do so
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  drive_when_fifo_has_space(3, p);
		end
	  end
	join

	repeat (80) @(posedge clk);
  endtask

  // task so we can check reset behaviour during traffic

  task automatic pulse_reset_during_traffic(int unsigned timeout_cycles = 50_000);
	int unsigned c;
	c = 0;

	while (c < timeout_cycles) begin
	  @(posedge clk);
	  c++;

	  if (port0.valid_in || port1.valid_in || port2.valid_in || port3.valid_in ||
		  dut.in_fifo_wr_en[0] || dut.in_fifo_wr_en[1] || dut.in_fifo_wr_en[2] || dut.in_fifo_wr_en[3] ||
		  (dut.state != dut.ST_IDLE)) begin
		break;
	  end
	end

	if (c >= timeout_cycles) begin
	  $display("WARNING: pulse_reset_during_traffic() timed out waiting for traffic.");
	  return;
	end

	rst_n = 0;
	repeat (3) @(posedge clk);
	rst_n = 1;
	$display("=== TB RESET PULSE END   @T=%0t ===", $time);			//ended

	repeat (20) @(posedge clk);
  endtask


  // TEST

  initial begin
	packet_vc vc0, vc1, vc2, vc3;
	checker #(NUM_PORTS) chk;

	for (int i = 0; i < NUM_PORTS; i++) begin
	  attempted_rand[i] = 0; accepted_rand[i] = 0; drop_full_rand[i] = 0;
	  attempted_dir[i]  = 0; accepted_dir[i]  = 0; drop_full_dir[i]  = 0;
	end

	exp_mbx   = new();
	cur_phase = PH_RAND;

	chk = new("chk", null);

	// Initial reset
	$display("=== TB INITIAL RESET START @T=%0t ===", $time);
	rst_n = 0;
	repeat (3) @(posedge clk);
	rst_n = 1;
	$display("=== TB INITIAL RESET END   @T=%0t ===", $time);

	// Start expected snoopers
	fork
	  snoop_accept_and_publish_expected(0, exp_mbx);
	  snoop_accept_and_publish_expected(1, exp_mbx);
	  snoop_accept_and_publish_expected(2, exp_mbx);
	  snoop_accept_and_publish_expected(3, exp_mbx);
	join_none

	// Build VCs
	vc0 = new("vc0", null);
	vc1 = new("vc1", null);
	vc2 = new("vc2", null);
	vc3 = new("vc3", null);

	vc0.configure(port0, 0); vc1.configure(port1, 1);
	vc2.configure(port2, 2); vc3.configure(port3, 3);

	// Connect checker
	chk.set_expected_mbx(exp_mbx);
	chk.set_actual_mbx(0, vc0.get_mon2chk());
	chk.set_actual_mbx(1, vc1.get_mon2chk());
	chk.set_actual_mbx(2, vc2.get_mon2chk());
	chk.set_actual_mbx(3, vc3.get_mon2chk());
	chk.set_reset_vif(port0);
	chk.run();

	// ----------------------------
	// RANDOM phase

	vc0.set_num_packets(PKTS_PER_VC);
	vc1.set_num_packets(PKTS_PER_VC);
	vc2.set_num_packets(PKTS_PER_VC);
	vc3.set_num_packets(PKTS_PER_VC);

	if (DO_RESET_DURING_TRAFFIC) begin
	  fork
		begin : RAND_TRAFFIC
		  fork
			vc0.run();
			vc1.run();
			vc2.run();
			vc3.run();
		  join
		end
		begin : RAND_RESET
		  pulse_reset_during_traffic();
		end
	  join
	end else begin
	  fork
		vc0.run();
		vc1.run();
		vc2.run();
		vc3.run();
	  join
	end

	wait_dut_idle(400_000);

	// -------------------------------------------
	// DIRECTED phase

	cur_phase = PH_DIR;
	@(posedge clk);

	$display("=== START DIRECTED phase at T=%0t ===", $time);

	for (int o = 0; o < NUM_PORTS; o++) begin
	  burst_4way_contention_on_output(o, DIR_CONTEND_PKTS_PER_SRC);
	end

	$display("=== END   DIRECTED phase at T=%0t ===", $time);

	repeat (POST_RUN_SETTLE_CYC) @(posedge clk);

	// ------------------------------------------------------------------------------
	// Drain + Reports

	wait_all_expected_seen(chk, calc_total_accepted_all(), WAIT_EXPECT_TIMEOUT);
	wait_checker_drained(chk, WAIT_DRAIN_STABLE, WAIT_DRAIN_TIMEOUT);

	cov_u.report_cov();
	chk.report();
	$display("FSM COVERAGE = %0.2f%%", fsm_cov.get_coverage());

	$display("INJECTION ACCOUNTING (RANDOM):");
	for (int i = 0; i < NUM_PORTS; i++) begin
	  $display("  port%0d: attempted=%0d accepted=%0d drop_full=%0d",
			   i, attempted_rand[i], accepted_rand[i], drop_full_rand[i]);
	end

	$display("INJECTION ACCOUNTING (DIRECTED):");
	for (int i = 0; i < NUM_PORTS; i++) begin
	  $display("  port%0d: attempted=%0d accepted=%0d drop_full=%0d",
			   i, attempted_dir[i], accepted_dir[i], drop_full_dir[i]);
	end

	$display("TOTAL accepted (rand+dir) = %0d", calc_total_accepted_all());

	#50 $finish;
  end

endmodule
