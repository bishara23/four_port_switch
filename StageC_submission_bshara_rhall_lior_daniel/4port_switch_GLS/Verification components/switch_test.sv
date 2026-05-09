`include "timescale.sv"

//------------------------------------------------------------------------------
// switch_test.sv

module switch_test #(
  //------------------
  // top-level configuration 

  parameter time         CLK_PERIOD          = 10ns,

  parameter int unsigned PKTS_PER_PORT       = 1000,       // RANDOM attempts per port
  parameter int unsigned DIR_PER_PORT        = 5,        // DIRECTED pkts_per_src per burst
  parameter int unsigned TIMEOUT_CYCLES      = 800000,   // completion timeout (cycles)
  parameter bit          VERBOSE             = 1'b1,     // driver/monitor verbosity

  // mid-run reset configuration
  parameter bit          MIDRST_EN           = 1'b1,
  parameter int unsigned MIDRST_LOW_CYCLES   = 10,
  // if 0 then default to (PKTS_PER_PORT * NUM_PORTS) / 2
  parameter int unsigned MIDRST_AT_ATTEMPTS  = (PKTS_PER_PORT + 3) * 4
);
  import packet_pkg::*;


  // local constants

  localparam int unsigned NUM_PORTS = 4;

  // Computed mid-reset trigger 
  localparam int unsigned MIDRST_AT_EFF =
	(MIDRST_AT_ATTEMPTS != 0) ? MIDRST_AT_ATTEMPTS
							  : ((PKTS_PER_PORT * NUM_PORTS) / 2);


  // clk / reset
  logic clk;
  logic rst_n;

  //hold reset low before starting clock
  initial begin
	clk   = 1'b0;
	rst_n = 1'b0;
	#100ns;
	forever #(CLK_PERIOD/2) clk = ~clk;
  end

  // deassert reset only after many clean clock edges
  initial begin
	wait (clk === 1'b0);
	repeat (30) @(posedge clk);
	@(negedge clk);
	rst_n = 1'b1;
  end


  // interfaces

  port_if if0(.clk(clk), .rst_n(rst_n));
  port_if if1(.clk(clk), .rst_n(rst_n));
  port_if if2(.clk(clk), .rst_n(rst_n));
  port_if if3(.clk(clk), .rst_n(rst_n));

  virtual port_if vifs [NUM_PORTS];

  // drive all inputs to idle (used at time-0 and around mid-reset)
  task automatic force_inputs_idle();
	if0.valid_in <= 1'b0; if0.source_in <= '0; if0.target_in <= '0; if0.data_in <= '0;
	if1.valid_in <= 1'b0; if1.source_in <= '0; if1.target_in <= '0; if1.data_in <= '0;
	if2.valid_in <= 1'b0; if2.source_in <= '0; if2.target_in <= '0; if2.data_in <= '0;
	if3.valid_in <= 1'b0; if3.source_in <= '0; if3.target_in <= '0; if3.data_in <= '0;
  endtask

  initial begin
	vifs[0] = if0; vifs[1] = if1; vifs[2] = if2; vifs[3] = if3;
	force_inputs_idle();
  end


  // DUT 

  logic       p0_valid_out; logic [3:0] p0_source_out, p0_target_out; logic [7:0] p0_data_out;
  logic       p1_valid_out; logic [3:0] p1_source_out, p1_target_out; logic [7:0] p1_data_out;
  logic       p2_valid_out; logic [3:0] p2_source_out, p2_target_out; logic [7:0] p2_data_out;
  logic       p3_valid_out; logic [3:0] p3_source_out, p3_target_out; logic [7:0] p3_data_out;

  switch_4port_synth_top dut (
	.clk(clk), .rst_n(rst_n),

	.p0_valid_in (if0.valid_in),  .p0_source_in(if0.source_in),  .p0_target_in(if0.target_in),  .p0_data_in(if0.data_in),
	.p0_valid_out(p0_valid_out),  .p0_source_out(p0_source_out), .p0_target_out(p0_target_out), .p0_data_out(p0_data_out),

	.p1_valid_in (if1.valid_in),  .p1_source_in(if1.source_in),  .p1_target_in(if1.target_in),  .p1_data_in(if1.data_in),
	.p1_valid_out(p1_valid_out),  .p1_source_out(p1_source_out), .p1_target_out(p1_target_out), .p1_data_out(p1_data_out),

	.p2_valid_in (if2.valid_in),  .p2_source_in(if2.source_in),  .p2_target_in(if2.target_in),  .p2_data_in(if2.data_in),
	.p2_valid_out(p2_valid_out),  .p2_source_out(p2_source_out), .p2_target_out(p2_target_out), .p2_data_out(p2_data_out),

	.p3_valid_in (if3.valid_in),  .p3_source_in(if3.source_in),  .p3_target_in(if3.target_in),  .p3_data_in(if3.data_in),
	.p3_valid_out(p3_valid_out),  .p3_source_out(p3_source_out), .p3_target_out(p3_target_out), .p3_data_out(p3_data_out)
  );

  // drive DUT outputs into the interface (so the monitor reads interface signals)
  always_comb begin
	if0.valid_out  = p0_valid_out; if0.source_out = p0_source_out; if0.target_out = p0_target_out; if0.data_out = p0_data_out;
	if1.valid_out  = p1_valid_out; if1.source_out = p1_source_out; if1.target_out = p1_target_out; if1.data_out = p1_data_out;
	if2.valid_out  = p2_valid_out; if2.source_out = p2_source_out; if2.target_out = p2_target_out; if2.data_out = p2_data_out;
	if3.valid_out  = p3_valid_out; if3.source_out = p3_source_out; if3.target_out = p3_target_out; if3.data_out = p3_data_out;
  end


  // stageB objects

  typedef checker#(NUM_PORTS) checker_t;
  checker_t  chk;
  packet_vc  vc[NUM_PORTS];

  mailbox #(packet) exp_mbx;
  mailbox #(packet) act_mbx[NUM_PORTS];


  // DUT input FIFO observability (netlist hierarchy)

  function automatic logic in_fifo_full(input int unsigned p);
	case (p)
	  0: in_fifo_full = dut.dut.GEN_IN_FIFO_0__u_in_fifo.full;
	  1: in_fifo_full = dut.dut.GEN_IN_FIFO_1__u_in_fifo.full;
	  2: in_fifo_full = dut.dut.GEN_IN_FIFO_2__u_in_fifo.full;
	  3: in_fifo_full = dut.dut.GEN_IN_FIFO_3__u_in_fifo.full;
	  default: in_fifo_full = 1'bx;
	endcase
  endfunction

  function automatic logic in_fifo_wr_en(input int unsigned p);
	case (p)
	  0: in_fifo_wr_en = dut.dut.GEN_IN_FIFO_0__u_in_fifo.wr_en;
	  1: in_fifo_wr_en = dut.dut.GEN_IN_FIFO_1__u_in_fifo.wr_en;
	  2: in_fifo_wr_en = dut.dut.GEN_IN_FIFO_2__u_in_fifo.wr_en;
	  3: in_fifo_wr_en = dut.dut.GEN_IN_FIFO_3__u_in_fifo.wr_en;
	  default: in_fifo_wr_en = 1'bx;
	endcase
  endfunction


  // accounting

  typedef enum int {PH_RAND=0, PH_DIR=1} phase_e;
  phase_e cur_phase;

  int unsigned rand_attempted [NUM_PORTS];
  int unsigned rand_accepted  [NUM_PORTS];
  int unsigned rand_drop_full [NUM_PORTS];

  int unsigned dir_attempted  [NUM_PORTS];
  int unsigned dir_accepted   [NUM_PORTS];
  int unsigned dir_drop_full  [NUM_PORTS];

  function automatic int unsigned sum_rand_attempted();
	int unsigned tot;
	tot = 0;
	for (int p=0; p<NUM_PORTS; p++) tot += rand_attempted[p];
	return tot;
  endfunction

 
  // expected snooper (publish only if accepted)

  task automatic snoop_accept_and_publish_expected(
	input int unsigned      src_port,
	input virtual port_if   vif,
	input mailbox #(packet) exp_to_chk
  );
	packet p;
	forever begin
	  @(posedge vif.clk);
	  if (vif.rst_n !== 1'b1) continue;

	  if (vif.valid_in === 1'b1) begin
		if (cur_phase == PH_RAND) rand_attempted[src_port]++; else dir_attempted[src_port]++;

		if (in_fifo_wr_en(src_port) === 1'b1) begin
		  if (cur_phase == PH_RAND) rand_accepted[src_port]++; else dir_accepted[src_port]++;

		  p = new($sformatf("EXP_%s_s%0d_t%0t",
							(cur_phase==PH_RAND) ? "RAND" : "DIR",
							src_port, $time));
		  p.source   = vif.source_in;
		  p.target   = vif.target_in;
		  p.data     = vif.data_in;
		  p.pkt_type = p.calc_type(p.target);
		  exp_to_chk.put(p);	// packet accepted then send to checker
		end else begin
		  if (cur_phase == PH_RAND) rand_drop_full[src_port]++; else dir_drop_full[src_port]++;
		end
	  end
	end
  endtask


  // mid-run reset injection (during RANDOM phase)

  task automatic inject_midrun_reset();
	wait (rst_n === 1'b1);
	if (!MIDRST_EN) return;

	wait (cur_phase == PH_RAND);

	while (sum_rand_attempted() < MIDRST_AT_EFF) @(posedge clk);

	@(negedge clk);
	$display("=== TB MID-RESET START @T=%0t (after_rand_attempts=%0d) ===", $time, sum_rand_attempted());
	rst_n <= 1'b0;
	force_inputs_idle();

	repeat (MIDRST_LOW_CYCLES) @(posedge clk);

	@(negedge clk);
	rst_n <= 1'b1;
	force_inputs_idle();
	$display("=== TB MID-RESET END   @T=%0t ===", $time);
  endtask


  // directed contention helpers
  
  // wait until fifo has available space

  task automatic drive_when_fifo_has_space(
	input int unsigned src_idx,
	input packet       p
  );
	while (rst_n !== 1'b1) @(posedge clk);

	// treat X as not safe
	while (in_fifo_full(src_idx) !== 1'b0) @(posedge clk);

	vifs[src_idx].drive_packet(p);
  endtask

  // function that send pkts_per_src to out_id

  task automatic burst_4way_contention_on_output(
	input int unsigned out_id,
	input int unsigned pkts_per_src
  );
	packet p;
	logic [3:0] tgt_onehot;

	tgt_onehot = (4'b0001 << out_id);

	fork
	  begin : SRC0
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s0_%0d", out_id, k));
		  p.source = 4'b0001;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  p.pkt_type = p.calc_type(p.target);
		  drive_when_fifo_has_space(0, p);
		end
	  end
	  begin : SRC1
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s1_%0d", out_id, k));
		  p.source = 4'b0010;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  p.pkt_type = p.calc_type(p.target);
		  drive_when_fifo_has_space(1, p);
		end
	  end
	  begin : SRC2
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s2_%0d", out_id, k));
		  p.source = 4'b0100;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  p.pkt_type = p.calc_type(p.target);
		  drive_when_fifo_has_space(2, p);
		end
	  end
	  begin : SRC3
		for (int k = 0; k < pkts_per_src; k++) begin
		  p = new($sformatf("dir_c_out%0d_s3_%0d", out_id, k));
		  p.source = 4'b1000;
		  p.target = (p.source == tgt_onehot) ? 4'b1111 : tgt_onehot;
		  p.data   = $urandom_range(8'h00, 8'hFF);
		  p.pkt_type = p.calc_type(p.target);
		  drive_when_fifo_has_space(3, p);
		end
	  end
	join

	repeat (80) @(posedge clk);
  endtask


  //

  task automatic wait_in_fifos_have_space(input int unsigned stable_cycles);
	int unsigned stable;
	stable = 0;

	while (stable < stable_cycles) begin
	  @(negedge clk);
	  if (rst_n !== 1'b1) begin
		stable = 0;
		continue;
	  end

	  if ((in_fifo_full(0) === 1'b0) &&
		  (in_fifo_full(1) === 1'b0) &&
		  (in_fifo_full(2) === 1'b0) &&
		  (in_fifo_full(3) === 1'b0)) begin
		stable++;
	  end else begin
		stable = 0;
	  end
	end
  endtask

//----------------------------------
  // completion helpers
  
  
  // calculates how many packets left unobserved after run

  function automatic int unsigned leftover_count(input checker_t c);
	int unsigned tot;
	tot = 0;
	for (int p=0; p<NUM_PORTS; p++) tot += c.exp_q[p].size();
	return tot;
  endfunction
  
  // calculates how many packets observed but not send to expected after run

  function automatic int unsigned act_mbx_total_pending(input checker_t c);
	int unsigned tot;
	tot = 0;
	for (int p=0; p<NUM_PORTS; p++) tot += c.act_mbx[p].num();
	return tot;
  endfunction
  
  // function that gives the tb time to complete the test

  task automatic wait_for_completion(
	input checker_t    c,
	input int unsigned exp_goal,
	input int unsigned timeout_cyc
  );
	int unsigned stable;
	stable = 0;

	for (int unsigned cyc=0; cyc<timeout_cyc; cyc++) begin
	  @(negedge clk);
	  if ((c.exp_seen >= exp_goal) &&
		  (leftover_count(c) == 0) &&
		  (c.exp_mbx.num() == 0) &&
		  (act_mbx_total_pending(c) == 0)) begin
		stable++;
		if (stable >= 20) return;
	  end else begin
		stable = 0;
	  end
	end

	$fatal(1,
	  "TIMEOUT: exp_seen=%0d/%0d leftover=%0d exp_mbx=%0d act_pending=%0d @T=%0t",
	  c.exp_seen, exp_goal, leftover_count(c), c.exp_mbx.num(), act_mbx_total_pending(c), $time
	);
  endtask

  //-----------------------------------------------------------
  // test control

  initial begin
	int unsigned total_acc;

	$display("=== TB RESET START @T=%0t ===", $time);

	// init accounting
	for (int p=0; p<NUM_PORTS; p++) begin
	  rand_attempted[p] = 0; rand_accepted[p] = 0; rand_drop_full[p] = 0;
	  dir_attempted[p]  = 0; dir_accepted[p]  = 0; dir_drop_full[p]  = 0;
	end

	// mailboxes
	exp_mbx = new();
	for (int p=0; p<NUM_PORTS; p++) act_mbx[p] = new();

	// Checker (has internal RESET_WATCH)
	chk = new("chk", null);
	chk.set_expected_mbx(exp_mbx);
	chk.set_reset_vif(if0);
	for (int p=0; p<NUM_PORTS; p++) chk.set_actual_mbx(p, act_mbx[p]);
	chk.run();

	// Build VCs (Stage-B driver + Stage-B monitor)
	for (int p=0; p<NUM_PORTS; p++) begin
	  vc[p] = new($sformatf("vc%0d", p), null);
	  vc[p].configure(vifs[p], p);
	  vc[p].set_num_packets(PKTS_PER_PORT);

	  // do NOT publish expected from driver (snooper publishes accepted expected)
	  vc[p].set_expected_mbx(null);
	  vc[p].ag.drv.set_expected_mbx(null);

	  // publish ACTUAL via Stage-B monitor
	  vc[p].ag.mon.set_to_checker(act_mbx[p]);

	  vc[p].ag.drv.set_verbose(VERBOSE);
	  vc[p].ag.mon.set_verbose(VERBOSE);
	end

	wait (rst_n === 1'b1);
	$display("=== TB RESET END   @T=%0t ===", $time);

	// Start expected snoopers
	fork
	  snoop_accept_and_publish_expected(0, if0, exp_mbx);
	  snoop_accept_and_publish_expected(1, if1, exp_mbx);
	  snoop_accept_and_publish_expected(2, if2, exp_mbx);
	  snoop_accept_and_publish_expected(3, if3, exp_mbx);
	join_none

	// Start monitors
	fork
	  vc[0].ag.mon.run();
	  vc[1].ag.mon.run();
	  vc[2].ag.mon.run();
	  vc[3].ag.mon.run();
	join_none

	// -------------------------
	// RANDOM phase (driver + sequencer)
	// -------------------------
	cur_phase = PH_RAND;
	@(posedge clk);
	$display("=== START RANDOM phase at T=%0t ===", $time);

	// start drivers
	fork
	  vc[0].ag.drv.run();
	  vc[1].ag.drv.run();
	  vc[2].ag.drv.run();
	  vc[3].ag.drv.run();
	join_none

	// optional mid-run reset thread (during random)
	fork
	  inject_midrun_reset();
	join_none

	// run sequencers (blocking until they finish)
	fork
	  vc[0].ag.seq.run();
	  vc[1].ag.seq.run();
	  vc[2].ag.seq.run();
	  vc[3].ag.seq.run();
	join

	$display("=== END   RANDOM phase at T=%0t ===", $time);

	// drain
	wait_in_fifos_have_space(50);

	// -------------------------
	// DIRECTED phase contention like Stage-B

	cur_phase = PH_DIR;
	@(posedge clk);
	$display("=== START DIRECTED phase at T=%0t ===", $time);

	for (int o = 0; o < NUM_PORTS; o++) begin
	  burst_4way_contention_on_output(o, DIR_PER_PORT);
	end

	$display("=== END   DIRECTED phase at T=%0t ===", $time);

	// compute accepted goal
	total_acc = 0;
	for (int p=0; p<NUM_PORTS; p++) total_acc += rand_accepted[p] + dir_accepted[p];

	// wait for checker to drain everything expected/actual
	wait_for_completion(chk, total_acc, TIMEOUT_CYCLES);

	// reports
	chk.report();

	$display("INJECTION ACCOUNTING (RANDOM):");
	for (int p=0; p<NUM_PORTS; p++) begin
	  $display("  port%0d: attempted=%0d accepted=%0d drop_full=%0d",
			   p, rand_attempted[p], rand_accepted[p], rand_drop_full[p]);
	end

	$display("INJECTION ACCOUNTING (DIRECTED):");
	for (int p=0; p<NUM_PORTS; p++) begin
	  $display("  port%0d: attempted=%0d accepted=%0d drop_full=%0d",
			   p, dir_attempted[p], dir_accepted[p], dir_drop_full[p]);
	end

	$display("TOTAL accepted (rand+dir) = %0d", total_acc);

	if ((chk.get_error_count() != 0) || (leftover_count(chk) != 0)) begin
	  $fatal(1, "TEST FAIL: errors=%0d leftover=%0d",
			 chk.get_error_count(), leftover_count(chk));
	end

	$display("=== TEST PASS ===");
	$finish;
  end

endmodule
