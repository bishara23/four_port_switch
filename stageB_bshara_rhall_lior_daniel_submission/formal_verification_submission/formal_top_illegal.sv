//======================================================
// formal_top.sv  used to connect ports to the dut

module formal_top;

  logic clk;
  logic rst_n;

  // Interfaces
  port_if port0(clk, rst_n);
  port_if port1(clk, rst_n);
  port_if port2(clk, rst_n);
  port_if port3(clk, rst_n);

  // --------------------------------------------------
  //free stimulus signals
  logic        v_in [4];
  logic [3:0]  s_in [4];
  logic [3:0]  t_in [4];
  logic [7:0]  d_in [4];

  //drive the interface inputs from the free signals
  assign port0.valid_in  = v_in[0];
  assign port0.source_in = s_in[0];
  assign port0.target_in = t_in[0];
  assign port0.data_in   = d_in[0];

  assign port1.valid_in  = v_in[1];
  assign port1.source_in = s_in[1];
  assign port1.target_in = t_in[1];
  assign port1.data_in   = d_in[1];

  assign port2.valid_in  = v_in[2];
  assign port2.source_in = s_in[2];
  assign port2.target_in = t_in[2];
  assign port2.data_in   = d_in[2];

  assign port3.valid_in  = v_in[3];
  assign port3.source_in = s_in[3];
  assign port3.target_in = t_in[3];
  assign port3.data_in   = d_in[3];

  // DUT
  switch_4port dut (
    .clk   (clk),
    .rst_n (rst_n),
    .port0 (port0),
    .port1 (port1),
    .port2 (port2),
    .port3 (port3)
  );

  //assertions module
  switch_4port_formal_illegal_sva sva_inst();

endmodule

