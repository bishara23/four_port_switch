
// switch_4port_sva_bind.sv  


module switch_4port_sva #(
  parameter int NUM_PORTS = 4,
  parameter int RR_W      = 2
)(
  input logic                   clk,
  input logic                   rst_n,

  input logic [RR_W-1:0]         rr_ptr        [NUM_PORTS],
  input logic                   grant_valid_q [NUM_PORTS],
  input logic [RR_W-1:0]         grant_idx_q   [NUM_PORTS],
  input logic [NUM_PORTS-1:0]    pending_mask  [NUM_PORTS],
  input logic                   in_valid      [NUM_PORTS],
  input logic [1:0]             state
);

  genvar j;
  generate
	for (j = 0; j < NUM_PORTS; j++) begin : GEN_SVA

	  // --------------------------------------
	  // A_GRANT_INDEX_IN_RANGE
	  // grant index must always be legal

	  property p_grant_idx_in_range;
		@(posedge clk) disable iff (!rst_n)
		  grant_valid_q[j] |-> (grant_idx_q[j] < NUM_PORTS);
	  endproperty

	  A_GRANT_INDEX_IN_RANGE:
	  assert property (p_grant_idx_in_range)
		else $error("%m: out%0d illegal grant_idx=%0d",
					j, grant_idx_q[j]);

	  //------------------------------------------------
	  // A_RR_PTR_IN_RANGE
	  // RR pointer must always stay within bounds

	  property p_rr_ptr_in_range;
		@(posedge clk) disable iff (!rst_n)
		  rr_ptr[j] < NUM_PORTS;
	  endproperty

	  A_RR_PTR_IN_RANGE:
	  assert property (p_rr_ptr_in_range)
		else $error("%m: out%0d rr_ptr out of range (%0d)",
					j, rr_ptr[j]);

	  // --------------------------------------------------
	  // A_PENDING_EVENTUALLY_CLEARS
	  //after SEND with grant, pending must eventually clear
	  // (liveness, not cycle-accurate)

	  property p_pending_eventually_clears;
		@(posedge clk) disable iff (!rst_n)
			(state == 2'b11 && grant_valid_q[j])		//2'b11 is ST_SEND

		  |-> ##[1:$] (!pending_mask[grant_idx_q[j]][j]);
	  endproperty

	  A_PENDING_EVENTUALLY_CLEARS:
	  assert property (p_pending_eventually_clears)
		else $error("%m: out%0d pending did not clear eventually",
					j);

	end
  endgenerate

endmodule


bind switch_4port switch_4port_sva #(
  .NUM_PORTS (NUM_PORTS),
  .RR_W      (RR_W)
) switch_4port_sva_i (
  .clk           (clk),
  .rst_n         (rst_n),
  .rr_ptr        (rr_ptr),
  .grant_valid_q (grant_valid_q),
  .grant_idx_q   (grant_idx_q),
  .pending_mask  (pending_mask),
  .in_valid      (in_valid),
  .state         (state)
);
