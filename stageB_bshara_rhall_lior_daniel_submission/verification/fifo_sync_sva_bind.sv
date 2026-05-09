
// fifo_sync_sva_bind.sv


module fifo_sync_sva #(
  parameter int DEPTH = 16,
  parameter int ADDR_BITS = (DEPTH <= 1) ? 1 : $clog2(DEPTH)
) (
  input logic                 clk,
  input logic                 rst_n,

  // fifo_sync external controls/flags
  input logic                 wr_en,
  input logic                 rd_en,
  input logic                 full,
  input logic                 empty,

  // fifo_sync internal bookkeeping
  input logic [ADDR_BITS:0]   count,
  input logic [ADDR_BITS-1:0] wr_ptr,
  input logic [ADDR_BITS-1:0] rd_ptr
);

  function automatic logic [ADDR_BITS-1:0] ptr_inc(input logic [ADDR_BITS-1:0] p);
	if (p == (DEPTH-1))
	  ptr_inc = '0;
	else
	  ptr_inc = p + 1'b1;
  endfunction

  default clocking cb @(posedge clk); endclocking
  default disable iff (!rst_n);

 
  // $past can be X in the first sampled cycle(s), so we only
  // "trust" $past once we've seen at least one active cycle.

  logic past_valid;
  always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) past_valid <= 1'b0;
	else        past_valid <= 1'b1; // becomes 1 on first cycle after reset release
  end

  // --------------------------------
  // Accepted operations based on pre-edge status 
  // treat unknowns as "no transaction"

  let w_fire = past_valid &&
			   ($past(wr_en) === 1'b1) &&
			   ($past(full)  === 1'b0);

  let r_fire = past_valid &&
			   ($past(rd_en) === 1'b1) &&
			   ($past(empty) === 1'b0);

  // ---------------------------------------------
  // 1) basic invariants (safe to check whenever not in reset)

  A_COUNT_IN_RANGE: assert property (count <= DEPTH)
	else $error("fifo_sync: count out of range (count=%0d DEPTH=%0d)", count, DEPTH);

  A_EMPTY_MATCH: assert property (empty == (count == 0))
	else $error("fifo_sync: empty mismatch (empty=%0b count=%0d)", empty, count);

  A_FULL_MATCH:  assert property (full == (count == DEPTH))
	else $error("fifo_sync: full mismatch (full=%0b count=%0d DEPTH=%0d)", full, count, DEPTH);


  // 2) Exact update rules


  A_COUNT_UPDATE: assert property (
	  (!past_valid) ||
	  (count == ($past(count)
				+ (w_fire ? 1 : 0)
				- (r_fire ? 1 : 0)))
	)
	else $error("fifo_sync: bad count update (prev=%0d now=%0d w=%0b r=%0b)",
				$past(count), count, w_fire, r_fire);

  A_WRPTR_UPDATE: assert property (
	  (!past_valid) ||
	  (wr_ptr == (w_fire ? ptr_inc($past(wr_ptr)) : $past(wr_ptr)))
	)
	else $error("fifo_sync: bad wr_ptr update (prev=%0d now=%0d w=%0b)",
				$past(wr_ptr), wr_ptr, w_fire);

  A_RDPTR_UPDATE: assert property (
	  (!past_valid) ||
	  (rd_ptr == (r_fire ? ptr_inc($past(rd_ptr)) : $past(rd_ptr)))
	)
	else $error("fifo_sync: bad rd_ptr update (prev=%0d now=%0d r=%0b)",
				$past(rd_ptr), rd_ptr, r_fire);

endmodule



// bind into all fifo_sync instances (no RTL edits)

bind fifo_sync fifo_sync_sva #(
  .DEPTH(DEPTH),
  .ADDR_BITS((DEPTH <= 1) ? 1 : $clog2(DEPTH))
) i_fifo_sync_sva (
  .clk   (clk),
  .rst_n (rst_n),
  .wr_en (wr_en),
  .rd_en (rd_en),
  .full  (full),
  .empty (empty),
  .count (count),
  .wr_ptr(wr_ptr),
  .rd_ptr(rd_ptr)
);
