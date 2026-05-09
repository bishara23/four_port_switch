// switch_4port_synth_top.sv
// Synthesis wrapper top with plain ports.
// Instantiates 4 port_if interfaces (synth view selected via `define SYNTHESIS)
// and connects them to the original switch_4port DUT.

module switch_4port_synth_top (
  input  wire        clk,
  input  wire        rst_n,

  // -------------------------
  // Port 0 inputs
  // -------------------------
  input  wire        p0_valid_in,
  input  wire [3:0]  p0_source_in,
  input  wire [3:0]  p0_target_in,
  input  wire [7:0]  p0_data_in,
  // Port 0 outputs
  output wire        p0_valid_out,
  output wire [3:0]  p0_source_out,
  output wire [3:0]  p0_target_out,
  output wire [7:0]  p0_data_out,

  // -------------------------
  // Port 1 inputs
  // -------------------------
  input  wire        p1_valid_in,
  input  wire [3:0]  p1_source_in,
  input  wire [3:0]  p1_target_in,
  input  wire [7:0]  p1_data_in,
  // Port 1 outputs
  output wire        p1_valid_out,
  output wire [3:0]  p1_source_out,
  output wire [3:0]  p1_target_out,
  output wire [7:0]  p1_data_out,

  // -------------------------
  // Port 2 inputs
  // -------------------------
  input  wire        p2_valid_in,
  input  wire [3:0]  p2_source_in,
  input  wire [3:0]  p2_target_in,
  input  wire [7:0]  p2_data_in,
  // Port 2 outputs
  output wire        p2_valid_out,
  output wire [3:0]  p2_source_out,
  output wire [3:0]  p2_target_out,
  output wire [7:0]  p2_data_out,

  // -------------------------
  // Port 3 inputs
  // -------------------------
  input  wire        p3_valid_in,
  input  wire [3:0]  p3_source_in,
  input  wire [3:0]  p3_target_in,
  input  wire [7:0]  p3_data_in,
  // Port 3 outputs
  output wire        p3_valid_out,
  output wire [3:0]  p3_source_out,
  output wire [3:0]  p3_target_out,
  output wire [7:0]  p3_data_out
);

  // Instantiate 4 interfaces (port_if definition comes from port_if.sv)
  port_if if0(.clk(clk), .rst_n(rst_n));
  port_if if1(.clk(clk), .rst_n(rst_n));
  port_if if2(.clk(clk), .rst_n(rst_n));
  port_if if3(.clk(clk), .rst_n(rst_n));

always_comb begin
  if0.valid_in  = p0_valid_in;
  if0.source_in = p0_source_in;
  if0.target_in = p0_target_in;
  if0.data_in   = p0_data_in;

  if1.valid_in  = p1_valid_in;
  if1.source_in = p1_source_in;
  if1.target_in = p1_target_in;
  if1.data_in   = p1_data_in;

  if2.valid_in  = p2_valid_in;
  if2.source_in = p2_source_in;
  if2.target_in = p2_target_in;
  if2.data_in   = p2_data_in;

  if3.valid_in  = p3_valid_in;
  if3.source_in = p3_source_in;
  if3.target_in = p3_target_in;
  if3.data_in   = p3_data_in;
end


  // Drive wrapper outputs from DUT outputs via interfaces
  assign p0_valid_out  = if0.valid_out;
  assign p0_source_out = if0.source_out;
  assign p0_target_out = if0.target_out;
  assign p0_data_out   = if0.data_out;

  assign p1_valid_out  = if1.valid_out;
  assign p1_source_out = if1.source_out;
  assign p1_target_out = if1.target_out;
  assign p1_data_out   = if1.data_out;

  assign p2_valid_out  = if2.valid_out;
  assign p2_source_out = if2.source_out;
  assign p2_target_out = if2.target_out;
  assign p2_data_out   = if2.data_out;

  assign p3_valid_out  = if3.valid_out;
  assign p3_source_out = if3.source_out;
  assign p3_target_out = if3.target_out;
  assign p3_data_out   = if3.data_out;

  // Instantiate the original DUT (unchanged RTL)
  switch_4port dut (
	.clk   (clk),
	.rst_n (rst_n),
	.port0 (if0),
	.port1 (if1),
	.port2 (if2),
	.port3 (if3)
  );

endmodule
