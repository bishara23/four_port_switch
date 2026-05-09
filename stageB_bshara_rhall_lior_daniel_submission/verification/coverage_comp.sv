
// coverage_comp.sv
//standalone coverage component for 4-port switch
// - Arbitration / contention coverage per output
// - Backpressure (FIFO full / drops) per input
// - Reset-during-traffic temporal coverage (cover property)

module coverage_comp #(
  parameter int unsigned NUM_PORTS    = 4,
  parameter int unsigned RR_W         = (NUM_PORTS <= 1) ? 1 : $clog2(NUM_PORTS),
  parameter int unsigned STATE_W      = 2,
  parameter int unsigned ST_IDLE_VAL  = 0  // switch_4port enum: ST_IDLE value
)(
  input  logic                     clk,
  input  logic                     rst_n,

  // DUT internal taps
  input  logic [STATE_W-1:0]       state,
  input  logic [NUM_PORTS-1:0]     pending_mask [NUM_PORTS],   // [in][out-bit]
  input  logic [RR_W-1:0]          rr_ptr       [NUM_PORTS],   // per output
  input  logic                     grant_valid  [NUM_PORTS],   // per output
  input  logic [RR_W-1:0]          grant_idx    [NUM_PORTS],   // per output: which input granted

  // input-side flow control taps
  input  logic                     valid_in     [NUM_PORTS],   // TB attempt (portX.valid_in)
  input  logic                     fifo_full    [NUM_PORTS],   // dut.in_fifo_full
  input  logic                     fifo_wr_en   [NUM_PORTS]    // dut.in_fifo_wr_en (accept)
);

  // ------------------------------------
  // Helpers: count requesters per output
  // req_cnt[out] = number of inputs that currently request that output
  // using pending_mask[in][out]

  int unsigned req_cnt [NUM_PORTS];

  always_comb begin
	for (int o = 0; o < NUM_PORTS; o++) begin
	  req_cnt[o] = 0;
	  for (int i = 0; i < NUM_PORTS; i++) begin
		if (pending_mask[i][o]) req_cnt[o]++;
	  end
	end
  end

  // -------------------
  // 1) Arbitration / contention coverage (per output)

  covergroup cg_arb_per_out (int unsigned out_id) @(posedge clk);
	option.per_instance = 1;

	// sample arbitration-related coverage only when not in reset

	cp_reqclass: coverpoint req_cnt[out_id] iff (rst_n) {
	  bins none     = {0};
	  bins single   = {1};
	  bins contend  = {[2:NUM_PORTS]}; // 2..NUM_PORTS
	}

	cp_gvalid: coverpoint grant_valid[out_id] iff (rst_n) {
	  bins no  = {0};
	  bins yes = {1};
	}

	// winner only sampled on valid grant
	cp_gidx: coverpoint grant_idx[out_id] iff (rst_n && grant_valid[out_id]) {
	  bins in[] = {[0:NUM_PORTS-1]}; // parametric bins
	}

	// RR pointer coverage
	cp_rrptr: coverpoint rr_ptr[out_id] iff (rst_n) {
	  bins p[] = {[0:NUM_PORTS-1]};
	}

	// main goal: under contention, each input wins at least once
	cx_contend_winner: cross cp_reqclass, cp_gidx {
	  ignore_bins no_contention =
		binsof(cp_reqclass.none) || binsof(cp_reqclass.single);
	}
  endgroup

  cg_arb_per_out arb_cov [NUM_PORTS];

  initial begin
	for (int o = 0; o < NUM_PORTS; o++) begin
	  arb_cov[o] = new(o);
	end
  end

  //----------------------------------------------------------
  // 2) Backpressure / FIFO-full coverage (per input)

  logic attempted_evt [NUM_PORTS];
  logic accepted_evt  [NUM_PORTS];
  logic dropped_evt   [NUM_PORTS];

  always_comb begin
	for (int i = 0; i < NUM_PORTS; i++) begin
	  attempted_evt[i] = valid_in[i];
	  accepted_evt[i]  = fifo_wr_en[i];
	  dropped_evt[i]   = valid_in[i] && !fifo_wr_en[i];
	end
  end

  covergroup cg_backpressure (int unsigned in_id) @(posedge clk);
	option.per_instance = 1;

	cp_attempt: coverpoint attempted_evt[in_id] iff (rst_n) { bins no={0}; bins yes={1}; }
	cp_accept : coverpoint accepted_evt[in_id]  iff (rst_n) { bins no={0}; bins yes={1}; }
	cp_drop   : coverpoint dropped_evt[in_id]   iff (rst_n) { bins no={0}; bins yes={1}; }

	cx_attempt_drop: cross cp_attempt, cp_drop {
	  ignore_bins impossible_drop_without_attempt =
		binsof(cp_attempt.no) && binsof(cp_drop.yes);
	}

	// correlate drops with full flag (sanity)
	cp_full: coverpoint fifo_full[in_id] iff (rst_n) { bins no={0}; bins yes={1}; }
	cx_drop_full: cross cp_drop, cp_full {
	  illegal_bins drop_without_full =
		binsof(cp_drop.yes) && binsof(cp_full.no);
	}
  endgroup

  cg_backpressure bp_cov [NUM_PORTS];

  initial begin
	for (int i = 0; i < NUM_PORTS; i++) begin
	  bp_cov[i] = new(i);
	end
  end

  //---------------------------------------------------
  // 3) Reset-during-traffic temporal coverage

  logic traffic_active;

  always_comb begin
	traffic_active = 1'b0;
	for (int i = 0; i < NUM_PORTS; i++) begin
	  traffic_active |= valid_in[i];
	  traffic_active |= fifo_wr_en[i];
	end
  end

  // cover: reset asserted (rst_n falls) while traffic was active in previous cycle
  // $past / $fell are standard SVA sampling functions. :contentReference[oaicite:5]{index=5}
  cover property (@(posedge clk) $fell(rst_n) && $past(traffic_active));

  // ----------------------------
  // reporting helpers

  function automatic real arb_cov_percent();
	real s;
	s = 0.0;
	for (int o = 0; o < NUM_PORTS; o++) begin
	  s += arb_cov[o].get_coverage();
	end
	return s / NUM_PORTS;
  endfunction

  function automatic real bp_cov_percent();
	real s;
	s = 0.0;
	for (int i = 0; i < NUM_PORTS; i++) begin
	  s += bp_cov[i].get_coverage();
	end
	return s / NUM_PORTS;
  endfunction

  task automatic report_cov();
	$display("COVERAGE_COMP SUMMARY:");
	$display("  ARB (avg over outputs) = %0.2f%%", arb_cov_percent());
	$display("  BP  (avg over inputs)  = %0.2f%%", bp_cov_percent());

	for (int o = 0; o < NUM_PORTS; o++) begin
	  $display("  ARB out%0d = %0.2f%%", o, arb_cov[o].get_coverage());
	end
	for (int i = 0; i < NUM_PORTS; i++) begin
	  $display("  BP  in%0d  = %0.2f%%", i, bp_cov[i].get_coverage());
	end
  endtask

endmodule
