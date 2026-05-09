//  switch_port.sv

//Per-output 1-cycle pipeline register to collect output for each port

module switch_port #(
  parameter int ADDR_WIDTH = 4,
  parameter int DATA_WIDTH = 8
) (
  input  wire                    clk,
  input  wire                    rst_n,
  input  wire                    valid_in,
  input  wire [ADDR_WIDTH-1:0]   source_in,
  input  wire [ADDR_WIDTH-1:0]   target_in,
  input  wire [DATA_WIDTH-1:0]   data_in,


  output reg                     valid_out,
  output reg  [ADDR_WIDTH-1:0]   source_out,
  output reg  [ADDR_WIDTH-1:0]   target_out,
  output reg  [DATA_WIDTH-1:0]   data_out
);

  always @(posedge clk) begin
	if (!rst_n) begin
	  valid_out  <= 1'b0;
	  source_out <= '0;
	  target_out <= '0;
	  data_out   <= '0;
	end else begin
	  valid_out  <= valid_in;
	  source_out <= source_in;
	  target_out <= target_in;
	  data_out   <= data_in;
	end
  end

endmodule
