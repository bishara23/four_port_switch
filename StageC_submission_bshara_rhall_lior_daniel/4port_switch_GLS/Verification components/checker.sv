
// checker.sv (Stage B)

class checker #(parameter int unsigned NUM_PORTS = 4) extends component_base;

  // expected stream: one copy per accepted/injected packet
  mailbox #(packet) exp_mbx;

  // actual streams: one mailbox per output port
  mailbox #(packet) act_mbx [NUM_PORTS];

  // expected queues per output port
  packet exp_q [NUM_PORTS][$];

  // optional reset hook (lets switch_test register a vif to observe reset)
  virtual port_if reset_vif;

  // stats
  int unsigned exp_seen = 0;
  int unsigned act_seen [NUM_PORTS];
  int unsigned error_count = 0;
  
 
  // expected "illegal/edge" accounting (based on tgt_eff)

  int unsigned exp_drop_total = 0;          // expected drops (no outputs)
  int unsigned exp_drop_tgt0  = 0;          // target == 0
  int unsigned exp_drop_self  = 0;          // unicast to self
  int unsigned exp_mcast_self_sanitized = 0; // multicast included self -> routed to others only

  // -----------------------------
  // functional coverage (expected)

  packet::pkt_type_e     cov_type;
  logic [NUM_PORTS-1:0]  cov_src;
  logic [NUM_PORTS-1:0]  cov_tgt_eff;
  int unsigned           cov_ones_eff;

  covergroup cg_exp;
	option.per_instance = 1;
	
	//all types?
	cp_type: coverpoint cov_type {
	  bins single    = {packet::PKT_SINGLE};
	  bins multicast = {packet::PKT_MULTICAST};
	  bins broadcast = {packet::PKT_BROADCAST};
	}
	
	// all sources possible?
	cp_src_onehot: coverpoint cov_src iff (!$isunknown(cov_src)) {
		bins src_onehot[] = { 4'b0001, 4'b0010, 4'b0100, 4'b1000 };
	  }
	//trg
	cp_ones: coverpoint cov_ones_eff {
	  bins one   = {1};
	  bins two   = {2};
	  bins three = {3};
	  bins four  = {NUM_PORTS}; // for 4-port, this is 4
	}

	// type vs destination count (ignore impossible combos)
	cx_type_ones: cross cp_type, cp_ones {
	  ignore_bins single_not_one =
		binsof(cp_type.single) && !binsof(cp_ones.one);

	  ignore_bins bcast_not_four =
		binsof(cp_type.broadcast) && !binsof(cp_ones.four);

	  ignore_bins mcast_not_2_3 =
		binsof(cp_type.multicast) && (binsof(cp_ones.one) || binsof(cp_ones.four));
	}
  endgroup

  function new(string n, component_base p=null);
	super.new(n,p);
	exp_mbx    = null;
	reset_vif  = null;
	for (int i=0; i<NUM_PORTS; i++) begin
	  act_mbx[i]  = null;
	  act_seen[i] = 0;
	end
	cg_exp = new();
  endfunction

  // -----------------------------------
  // configuration

  function void set_expected_mbx(mailbox #(packet) mbx);
	exp_mbx = mbx;
  endfunction

  function void set_actual_mbx(int unsigned port, mailbox #(packet) mbx);
	if (port >= NUM_PORTS)
	  $fatal(1, "%s: set_actual_mbx invalid port=%0d", pathname(), port);
	act_mbx[port] = mbx;
  endfunction

  function void set_reset_vif(virtual port_if vif_in);
	reset_vif = vif_in;
  endfunction

  function int unsigned get_error_count();
	return error_count;
  endfunction

  function real cov_percent();
	return cg_exp.get_coverage();
  endfunction

  // gate coverage sampling under reset using reset_vif
  function void cov_sample_expected(packet p_eff);
	if (reset_vif != null) begin
	  if (reset_vif.rst_n !== 1'b1) return;
	end

	cov_type     = p_eff.pkt_type;
	cov_src      = p_eff.source;
	cov_tgt_eff  = p_eff.target;
	cov_ones_eff = $countones(p_eff.target);
	cg_exp.sample();
  endfunction

  // -----------------------------
  // helpers

  function automatic packet clone_pkt(packet p, string nm);
	packet c;
	c = new(nm);
	c.source   = p.source;
	c.target   = p.target;
	c.data     = p.data;
	c.pkt_type = p.pkt_type;
	return c;
  endfunction
  
  //one hot to index function

  function automatic int onehot_to_index(logic [NUM_PORTS-1:0] v);
	int idx;
	idx = 0;
	for (int b=0; b<NUM_PORTS; b++) if (v[b]) idx = b;
	return idx;
  endfunction

  function automatic logic [NUM_PORTS-1:0] target_eff_like_rtl(
	logic [NUM_PORTS-1:0] src,
	logic [NUM_PORTS-1:0] tgt
  );
	int ones;
	int src_idx;

	ones = $countones(tgt);

	if (ones == 0) return '0;

	if (ones == 1) begin
	  if ((tgt & src) != 0) return '0;
	  else                  return tgt;
	end

	if (ones >= 2 && ones <= (NUM_PORTS-1)) begin
	  src_idx = onehot_to_index(src);
	  target_eff_like_rtl = tgt;
	  target_eff_like_rtl[src_idx] = 1'b0;	//disable this index
	  return target_eff_like_rtl;
	end

	return tgt; // broadcast
  endfunction

  task automatic flush_all();
	packet tmp;
	if (exp_mbx != null) begin
	  while (exp_mbx.try_get(tmp)) begin end
	end
	for (int p=0; p<NUM_PORTS; p++) begin
	  if (act_mbx[p] != null) begin
		while (act_mbx[p].try_get(tmp)) begin end
	  end
	  exp_q[p].delete();
	end
  endtask

  // -------------------------------------
  // expected handling

  task automatic accept_expected(packet p_in);
	  packet p;
	  packet p_cov;
	  logic [NUM_PORTS-1:0] tgt_eff;
	  int ones;

	  p = clone_pkt(p_in, {p_in.get_name(), "_exp"});

	  if (!$onehot(p.source)) begin
		$error("%s: EXP non-onehot source=%b", pathname(), p.source);
		error_count++;
	  end

	  //compute what RTL will actually service (drop / remove-self-on-mcast)
	  tgt_eff = target_eff_like_rtl(p.source, p.target);
	  ones    = $countones(p.target);

	  //count this injected/accepted transaction (even if it becomes a drop)
	  exp_seen++;

	  // track multicast-with-self sanitization (NOT a drop)
	  // multicast is 2..NUM_PORTS-1 ones; "includes self" means (target & source) != 0
	  if ((ones >= 2) && (ones <= (NUM_PORTS-1)) && ((p.target & p.source) != 0)) begin
		exp_mcast_self_sanitized++;
	  end

	  // if RTL would drop it, we expect NO outputs. Any output will be flagged as UNEXPECTED.
	  if (tgt_eff == '0) begin
		exp_drop_total++;

		// classify why (mirrors target_eff_like_rtl rules)
		if (ones == 0) begin
		  exp_drop_tgt0++;
		end else if ((ones == 1) && ((p.target & p.source) != 0)) begin
		  exp_drop_self++;
		end

		//per-drop print
		 $display("%s: EXPECTED DROP SEEN src=%b tgt=%b data=0x%0h @T=%0t",
		          pathname(), p.source, p.target, p.data, $time);

		return;
	  end

	  // coverage should reflect EFFECTIVE routing behavior (post-sanitization)
	  p_cov          = clone_pkt(p, {p.get_name(), "_cov"});
	  p_cov.target   = tgt_eff;
	  p_cov.pkt_type = p_cov.calc_type(p_cov.target);
	  cov_sample_expected(p_cov);

	  // Queue expected arrivals per *effective* destination bit,
	  // but keep the packet fields as originally observed on the output interface.
	  for (int d = 0; d < NUM_PORTS; d++) begin
		if (tgt_eff[d]) begin
		  exp_q[d].push_back(clone_pkt(p, $sformatf("%s_to_out%0d", p.get_name(), d)));
		end
	  end
	endtask



  task automatic check_actual_on_port(int unsigned port, packet got_in);
	packet got;
	int match_idx;

	got = clone_pkt(got_in, {got_in.get_name(), "_act"});
	got.pkt_type = got.calc_type(got.target);
	act_seen[port]++;
	
	//loopback policy:
	//broadcast is allowed to appear on the source output.
	//unicast-to-self should be dropped.
	//multicast-with-self should be sanitized (no output on the source port).
	if ($onehot(got.source) && got.source[port]) begin
	  if ($countones(got.target) == NUM_PORTS) begin
		// Broadcast: allow loopback
	  end else begin
		$error("%s: LOOPBACK VIOLATION (non-broadcast) on out%0d: src=%b tgt=%b data=0x%0h",
			   pathname(), port, got.source, got.target, got.data);
		error_count++;
	  end
	end

	if (!$onehot(got.source)) begin
	  $error("%s: ACT out%0d non-onehot source=%b", pathname(), port, got.source);
	  error_count++;
	end

	match_idx = -1;
	for (int i=0; i<exp_q[port].size(); i++) begin
	  if (exp_q[port][i].source === got.source &&
		  exp_q[port][i].target === got.target &&
		  exp_q[port][i].data   === got.data) begin
		match_idx = i;
		break;
	  end
	end

	if (match_idx == -1) begin
	  $error("%s: UNEXPECTED/NO-MATCH on out%0d: src=%b tgt=%b data=0x%0h",
			 pathname(), port, got.source, got.target, got.data);
	  error_count++;
	  return;
	end

	exp_q[port].delete(match_idx);
	$display("%s: PASS out%0d src=%b tgt=%b data=0x%0h",
			 pathname(), port, got.source, got.target, got.data);
  endtask

  // -------------------------------
  // run

  task run();
	if (exp_mbx == null)
	  $fatal(1, "%s: checker exp_mbx is null", pathname());

	for (int i=0; i<NUM_PORTS; i++) begin
	  if (act_mbx[i] == null)
		$fatal(1, "%s: checker act_mbx[%0d] is null", pathname(), i);
	end

	if (reset_vif != null) begin
	  // Wait until reset is released initially
	  @(posedge reset_vif.clk);
	  wait (reset_vif.rst_n === 1'b1);

	  fork
		begin : RESET_WATCH
		  forever begin
			@(negedge reset_vif.rst_n);
			$display("=== CHECKER RESET START @T=%0t ===", $time);
			flush_all();
			@(posedge reset_vif.clk);
			wait (reset_vif.rst_n === 1'b1);
			$display("=== CHECKER RESET END   @T=%0t ===", $time);
		  end
		end
	  join_none
	end

	fork
	  begin : EXP_THREAD
		packet p;
		forever begin
		  exp_mbx.get(p);
		  accept_expected(p);
		end
	  end
	join_none

	for (int q=0; q<NUM_PORTS; q++) begin
	  automatic int unsigned port = q;
	  fork
		begin : ACT_THREAD
		  packet got;
		  forever begin
			act_mbx[port].get(got);
			check_actual_on_port(port, got);
		  end
		end
	  join_none
	end
  endtask

  task report();
	int unsigned leftover = 0;

	for (int p=0; p<NUM_PORTS; p++) begin
	  leftover += exp_q[p].size();
	  if (exp_q[p].size() != 0) begin
		$error("%s: DROP? %0d expected packet(s) still pending for out%0d",
			   pathname(), exp_q[p].size(), p);
	  end
	end

	if (error_count == 0 && leftover == 0)
	  $display("%s: CHECKER PASS (exp_seen=%0d)", pathname(), exp_seen);
	else
	  $error("%s: CHECKER FAIL (errors=%0d leftover=%0d exp_seen=%0d)",
			 pathname(), error_count, leftover, exp_seen);

	$display("%s: FUNC COVERAGE (expected) = %0.2f%%", pathname(), cov_percent());

	$display("%s: EXPECTED DROPS total=%0d (tgt0=%0d, unicast_self=%0d)",
			 pathname(), exp_drop_total, exp_drop_tgt0, exp_drop_self);

	$display("%s: EXPECTED SANITIZE (mcast included self -> no loopback) = %0d",
			 pathname(), exp_mcast_self_sanitized);

  endtask

endclass
