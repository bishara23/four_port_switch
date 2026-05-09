
// packet_parser.sv
//combinational packet classification + target mask sanitization
//drop if target mask is zero
//drop if unicast and (target == source)
//for multicast (2 or 3 dest bits): remove source bit if present
//broadcast (4 bits) unchanged (includes source)

module packet_parser #(
  parameter int NUM_PORTS   = 4,
  parameter int ADDR_WIDTH  = 4
)(
  input  wire [ADDR_WIDTH-1:0]         source_in,     // one-hot source
  input  wire [ADDR_WIDTH-1:0]         target_in,     // mask target
  output reg  [NUM_PORTS-1:0]          target_eff,    // sanitized target mask
  output reg                           drop           // 1 => drop packet
);

  // popcount helper
  function automatic int count_ones (input [NUM_PORTS-1:0] v);
	int c;
	c = 0;
	for (int b = 0; b < NUM_PORTS; b++) begin
	  if (v[b]) c++;
	end
	return c;
  endfunction

  // onehot to index helper
  function automatic int onehot_to_index(input [ADDR_WIDTH-1:0] v);
	  int idx;
	  idx = 0;
	  for (int b = 0; b < NUM_PORTS; b++) begin
		if (v[b])
		  idx = b;
	  end
	  return idx;
	endfunction


  always @* begin
	reg [NUM_PORTS-1:0] tgt_mask;
	int ones;
	int src_idx;

	tgt_mask = target_in[NUM_PORTS-1:0];
	ones     = count_ones(tgt_mask);

	// defaults
	target_eff = tgt_mask;
	drop       = 1'b0;

	if (ones == 0) begin
	  // no destinations
	  drop       = 1'b1;
	  target_eff = '0;

	end else if (ones == 1) begin
	  // unicast: must NOT include source bit
	  if ( (tgt_mask & source_in[NUM_PORTS-1:0]) != '0 ) begin
		drop       = 1'b1;
		target_eff = '0;
	  end else begin
		drop       = 1'b0;
		target_eff = tgt_mask;
	  end

	end else begin
	  // multicast (2 or 3): remove source bit if present
	  // broadcast (4): unchanged
	  if (ones >= 2 && ones <= (NUM_PORTS-1)) begin
		src_idx = onehot_to_index(source_in);
		target_eff = tgt_mask;
		target_eff[src_idx] = 1'b0;
	  end else begin
		// broadcast (NUM_PORTS bits set)
		target_eff = tgt_mask;
	  end

	  // NOTE: if multicast mask was only {source + one other} (ones==2),
	  // after removing source it becomes unicast to the other port, which is legal.
	  drop = (target_eff == '0); // safety, should not happen except degenerate cases
	end
  end

endmodule
