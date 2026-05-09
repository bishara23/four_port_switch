// gls_io_checks_bind.sv

module gls_io_checks #(
  parameter int unsigned NUM_PORTS        = 4,
  parameter int unsigned DATA_W           = 8,
  parameter int unsigned PROGRESS_WINDOW  = 2000
)(
  input logic clk,
  input logic rst_n,

  // -------------------------
  // port 0 inputs/outputs

  input  logic                  p0_valid_in,
  input  logic [NUM_PORTS-1:0]   p0_source_in,
  input  logic [NUM_PORTS-1:0]   p0_target_in,
  input  logic [DATA_W-1:0]      p0_data_in,
  input  logic                  p0_valid_out,
  input  logic [NUM_PORTS-1:0]   p0_source_out,
  input  logic [NUM_PORTS-1:0]   p0_target_out,
  input  logic [DATA_W-1:0]      p0_data_out,

  // port 1
  input  logic                  p1_valid_in,
  input  logic [NUM_PORTS-1:0]   p1_source_in,
  input  logic [NUM_PORTS-1:0]   p1_target_in,
  input  logic [DATA_W-1:0]      p1_data_in,
  input  logic                  p1_valid_out,
  input  logic [NUM_PORTS-1:0]   p1_source_out,
  input  logic [NUM_PORTS-1:0]   p1_target_out,
  input  logic [DATA_W-1:0]      p1_data_out,

  // port 2
  input  logic                  p2_valid_in,
  input  logic [NUM_PORTS-1:0]   p2_source_in,
  input  logic [NUM_PORTS-1:0]   p2_target_in,
  input  logic [DATA_W-1:0]      p2_data_in,
  input  logic                  p2_valid_out,
  input  logic [NUM_PORTS-1:0]   p2_source_out,
  input  logic [NUM_PORTS-1:0]   p2_target_out,
  input  logic [DATA_W-1:0]      p2_data_out,

  // port 3
  input  logic                  p3_valid_in,
  input  logic [NUM_PORTS-1:0]   p3_source_in,
  input  logic [NUM_PORTS-1:0]   p3_target_in,
  input  logic [DATA_W-1:0]      p3_data_in,
  input  logic                  p3_valid_out,
  input  logic [NUM_PORTS-1:0]   p3_source_out,
  input  logic [NUM_PORTS-1:0]   p3_target_out,
  input  logic [DATA_W-1:0]      p3_data_out
);

  // -------------------------
  // array views for loops

  logic                 valid_in    [NUM_PORTS];
  logic [NUM_PORTS-1:0] source_in   [NUM_PORTS];
  logic [NUM_PORTS-1:0] target_in   [NUM_PORTS];
  logic [DATA_W-1:0]    data_in     [NUM_PORTS];

  logic                 valid_out   [NUM_PORTS];
  logic [NUM_PORTS-1:0] source_out  [NUM_PORTS];
  logic [NUM_PORTS-1:0] target_out  [NUM_PORTS];
  logic [DATA_W-1:0]    data_out    [NUM_PORTS];

  // map
  always_comb begin
	valid_in[0]   = p0_valid_in;   source_in[0]  = p0_source_in;   target_in[0] = p0_target_in;   data_in[0] = p0_data_in;
	valid_in[1]   = p1_valid_in;   source_in[1]  = p1_source_in;   target_in[1] = p1_target_in;   data_in[1] = p1_data_in;
	valid_in[2]   = p2_valid_in;   source_in[2]  = p2_source_in;   target_in[2] = p2_target_in;   data_in[2] = p2_data_in;
	valid_in[3]   = p3_valid_in;   source_in[3]  = p3_source_in;   target_in[3] = p3_target_in;   data_in[3] = p3_data_in;

	valid_out[0]  = p0_valid_out;  source_out[0] = p0_source_out;  target_out[0]= p0_target_out;  data_out[0]= p0_data_out;
	valid_out[1]  = p1_valid_out;  source_out[1] = p1_source_out;  target_out[1]= p1_target_out;  data_out[1]= p1_data_out;
	valid_out[2]  = p2_valid_out;  source_out[2] = p2_source_out;  target_out[2]= p2_target_out;  data_out[2]= p2_data_out;
	valid_out[3]  = p3_valid_out;  source_out[3] = p3_source_out;  target_out[3]= p3_target_out;  data_out[3]= p3_data_out;
  end

  // -------------------------
  // helpers

  function automatic bit onehot_known(input logic [NUM_PORTS-1:0] v);
	return (!$isunknown(v) && $onehot(v));
  endfunction

  function automatic int unsigned ones_cnt(input logic [NUM_PORTS-1:0] v);
	return $countones(v);
  endfunction

  // reset stable detector: asserted for >=2 cycles
  logic [1:0] rst_low_cnt;
  always_ff @(posedge clk) begin
	if (!rst_n) begin
	  if (rst_low_cnt != 2'b11) rst_low_cnt <= rst_low_cnt + 1'b1;
	end else begin
	  rst_low_cnt <= 2'b00;
	end
  end
  wire rst_stable_low = (rst_low_cnt >= 2);

  //-------------------------------
  // assertions (GLS-safe)

  genvar i;
  generate
	for (i = 0; i < NUM_PORTS; i++) begin : GEN_IO_SVA

	  // 1) during reset (after it has been low a bit), outputs must be known 0
	  property p_rst_outputs_quiet;
		@(posedge clk) rst_stable_low |-> (valid_out[i] === 1'b0);
	  endproperty
	  A_RST_OUTPUTS_QUIET: assert property (p_rst_outputs_quiet)
		else $error("%m: out%0d valid_out not 0/known during reset", i);

	  // 2) input legality: if valid_in, the source must be onehot+known and match that port
	  property p_in_src_onehot_and_match;
		@(posedge clk) disable iff (!rst_n)
		  valid_in[i] |-> (onehot_known(source_in[i]) && source_in[i][i]);
	  endproperty
	  A_IN_SRC_MATCH: assert property (p_in_src_onehot_and_match)
		else $error("%m: in%0d source_in invalid/non-onehot/mismatch (%b)", i, source_in[i]);

	  // 3) input no-X when valid_in
	  property p_in_no_x_when_valid;
		@(posedge clk) disable iff (!rst_n)
		  valid_in[i] |-> (!$isunknown({source_in[i], target_in[i], data_in[i]}));
	  endproperty
	  A_IN_NO_X: assert property (p_in_no_x_when_valid)
		else $error("%m: in%0d X on input fields when valid", i);

	  // 4) output no-X when valid_out
	  property p_out_no_x_when_valid;
		@(posedge clk) disable iff (!rst_n)
		  valid_out[i] |-> (!$isunknown({source_out[i], target_out[i], data_out[i]}));
	  endproperty
	  A_OUT_NO_X: assert property (p_out_no_x_when_valid)
		else $error("%m: out%0d X on output fields when valid", i);

	  // 5) output source must be onehot+known when valid_out
	  property p_out_src_onehot;
		@(posedge clk) disable iff (!rst_n)
		  valid_out[i] |-> onehot_known(source_out[i]);
	  endproperty
	  A_OUT_SRC_ONEHOT: assert property (p_out_src_onehot)
		else $error("%m: out%0d non-onehot source_out (%b)", i, source_out[i]);

	  // 6) output must never claim target==0 when valid_out (drop must not leak)
	  property p_out_target_nonzero;
		@(posedge clk) disable iff (!rst_n)
		  valid_out[i] |-> (target_out[i] != '0);
	  endproperty
	  A_OUT_TGT_NONZERO: assert property (p_out_target_nonzero)
		else $error("%m: out%0d target_out==0 while valid_out==1", i);

	  // 7) loopback policy (matches your checker):
	  //    if a packet appears on its own source output, it must be broadcast.
	  property p_loopback_only_bcast;
		@(posedge clk) disable iff (!rst_n)
		  (valid_out[i] && onehot_known(source_out[i]) && source_out[i][i]) |-> (ones_cnt(target_out[i]) == NUM_PORTS);
	  endproperty
	  A_LOOPBACK_ONLY_BCAST: assert property (p_loopback_only_bcast)
		else $error("%m: out%0d loopback violation (non-broadcast loopback)", i);

	end
  endgenerate

  //----------------------------
  // coverage: Output traffic per port

  int unsigned out_ones [NUM_PORTS];

  always_comb begin
	for (int k = 0; k < NUM_PORTS; k++) begin
	  out_ones[k] = ones_cnt(target_out[k]);
	end
  end

  covergroup cg_out_port (int unsigned out_id) @(posedge clk);
	option.per_instance = 1;

	cp_src: coverpoint source_out[out_id] iff (rst_n && valid_out[out_id] && onehot_known(source_out[out_id])) {
	  bins src[] = {4'b0001, 4'b0010, 4'b0100, 4'b1000};
	}

	cp_ones: coverpoint out_ones[out_id] iff (rst_n && valid_out[out_id] && !$isunknown(target_out[out_id])) {
	  bins one   = {1};
	  bins two   = {2};
	  bins three = {3};
	  bins four  = {NUM_PORTS};
	  illegal_bins zero = {0};
	}

	cx_src_x_ones: cross cp_src, cp_ones;

  endgroup

  cg_out_port out_cov [NUM_PORTS];

  initial begin
	for (int o = 0; o < NUM_PORTS; o++) out_cov[o] = new(o);
  end

  //---------------------------
  // coverage: input edge/illegal suite actually hit in GLS

  typedef enum int unsigned { EDGE_LEGAL=0, EDGE_TGT0=1, EDGE_UC_SELF=2, EDGE_MC_SELF=3 } edge_e;
  edge_e edge_class [NUM_PORTS];

  always_comb begin
	for (int k = 0; k < NUM_PORTS; k++) begin
	  edge_class[k] = EDGE_LEGAL;

	  if (!$isunknown({source_in[k], target_in[k]})) begin
		if (target_in[k] == '0) begin
		  edge_class[k] = EDGE_TGT0;
		end else if ($countones(target_in[k]) == 1 && ((target_in[k] & source_in[k]) != 0)) begin
		  edge_class[k] = EDGE_UC_SELF;
		end else if (($countones(target_in[k]) >= 2) && ($countones(target_in[k]) <= (NUM_PORTS-1)) &&
					 ((target_in[k] & source_in[k]) != 0)) begin
		  edge_class[k] = EDGE_MC_SELF;
		end
	  end
	end
  end

  covergroup cg_in_edges (int unsigned in_id) @(posedge clk);
	option.per_instance = 1;
	cp_edge: coverpoint edge_class[in_id] iff (rst_n && valid_in[in_id] && !$isunknown({source_in[in_id], target_in[in_id]})) {
	  bins legal    = {EDGE_LEGAL};
	  bins tgt0     = {EDGE_TGT0};
	  bins uc_self  = {EDGE_UC_SELF};
	  bins mc_self  = {EDGE_MC_SELF};
	}
  endgroup

  cg_in_edges in_edge_cov [NUM_PORTS];

  initial begin
	for (int s = 0; s < NUM_PORTS; s++) in_edge_cov[s] = new(s);
  end

  // -------------------------
  // SVA cover properties 


  // reset asserted while traffic was active (input attempt)
  wire any_valid_in = valid_in[0] | valid_in[1] | valid_in[2] | valid_in[3];
  cover property (@(posedge clk) $fell(rst_n) && $past(any_valid_in));

  // progress after reset: each output eventually sees traffic after reset deassert
  generate
	for (i = 0; i < NUM_PORTS; i++) begin : GEN_PROGRESS_COV
	  cover property (@(posedge clk) $rose(rst_n) |=> ##[1:PROGRESS_WINDOW] valid_out[i]);
	end
  endgenerate

  // optional: print a quick summary at end (tool reports are still the primary artifact)
  final begin
	  real sum_out, sum_in;
	  sum_out = 0.0;
	  sum_in  = 0.0;

	  $display("\n[GLS_IO_CHECKS] Coverage summary (covergroups):");
	  for (int o = 0; o < NUM_PORTS; o++) begin
		$display("  out_cov[%0d]  = %0.2f%%", o, out_cov[o].get_coverage());
		sum_out += out_cov[o].get_coverage();
	  end

	  for (int s = 0; s < NUM_PORTS; s++) begin
		$display("  in_edge[%0d]  = %0.2f%%", s, in_edge_cov[s].get_coverage());
		sum_in += in_edge_cov[s].get_coverage();
	  end

	  $display("  out_cov avg   = %0.2f%%", sum_out / NUM_PORTS);
	  $display("  in_edge avg   = %0.2f%%", sum_in  / NUM_PORTS);
	end


endmodule


//------------------------------------------------------------
// bind


bind switch_4port_synth_top gls_io_checks #(
  .NUM_PORTS(4),
  .DATA_W(8),
  .PROGRESS_WINDOW(2000)
) gls_io_checks_i (
  .clk(clk),
  .rst_n(rst_n),

  .p0_valid_in(p0_valid_in),   .p0_source_in(p0_source_in),   .p0_target_in(p0_target_in),   .p0_data_in(p0_data_in),
  .p0_valid_out(p0_valid_out), .p0_source_out(p0_source_out), .p0_target_out(p0_target_out), .p0_data_out(p0_data_out),

  .p1_valid_in(p1_valid_in),   .p1_source_in(p1_source_in),   .p1_target_in(p1_target_in),   .p1_data_in(p1_data_in),
  .p1_valid_out(p1_valid_out), .p1_source_out(p1_source_out), .p1_target_out(p1_target_out), .p1_data_out(p1_data_out),

  .p2_valid_in(p2_valid_in),   .p2_source_in(p2_source_in),   .p2_target_in(p2_target_in),   .p2_data_in(p2_data_in),
  .p2_valid_out(p2_valid_out), .p2_source_out(p2_source_out), .p2_target_out(p2_target_out), .p2_data_out(p2_data_out),

  .p3_valid_in(p3_valid_in),   .p3_source_in(p3_source_in),   .p3_target_in(p3_target_in),   .p3_data_in(p3_data_in),
  .p3_valid_out(p3_valid_out), .p3_source_out(p3_source_out), .p3_target_out(p3_target_out), .p3_data_out(p3_data_out)
);

