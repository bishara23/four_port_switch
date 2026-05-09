
//  fifo_sync.sv

module fifo_sync #(
  parameter int WIDTH = 16,
  parameter int DEPTH = 16
) (
  input  wire              clk,
  input  wire              rst_n,
  // write side
  input  wire              wr_en,
  input  wire [WIDTH-1:0]  din,
  // read side
  input  wire              rd_en,
  output wire [WIDTH-1:0]  dout,
  output reg               full,
  output reg               empty
);

  localparam int ADDR_BITS = (DEPTH <= 1) ? 1 : $clog2(DEPTH);

  reg [WIDTH-1:0]     mem   [0:DEPTH-1];
  reg [ADDR_BITS-1:0] wr_ptr;
  reg [ADDR_BITS-1:0] rd_ptr;
  reg [ADDR_BITS:0]   count;       // can count up to DEPTH

  // Status flags from current count
  always @* begin
	empty = (count == 0);
	full  = (count == DEPTH);
  end

  // "show-ahead": front element always visible
  assign dout = mem[rd_ptr];

  // Sequential logic with proper wr+rd handling
  // Sequential logic with proper wr+rd handling
  always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
	  wr_ptr <= '0;
	  rd_ptr <= '0;
	  count  <= '0;
	end else begin
	  // local temp to accumulate count changes in this cycle
	  logic [ADDR_BITS:0] count_next;
	  count_next = count;

	  // Write side (X-safe on full)
	  if ((wr_en === 1'b1) && (full === 1'b0)) begin
		mem[wr_ptr] <= din;

		if (wr_ptr == DEPTH-1)
		  wr_ptr <= '0;
		else
		  wr_ptr <= wr_ptr + 1;

		count_next = count_next + 1;
	  end

	  // Read side (X-safe on empty)
	  if ((rd_en === 1'b1) && (empty === 1'b0)) begin
		if (rd_ptr == DEPTH-1)
		  rd_ptr <= '0;
		else
		  rd_ptr <= rd_ptr + 1;

		count_next = count_next - 1;
	  end

	  // Single assignment to count
	  count <= count_next;
	end
  end



endmodule
