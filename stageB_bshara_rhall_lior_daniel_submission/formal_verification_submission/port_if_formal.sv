//======================================================
// port_if_formal.sv
//used only for VC Formal (no packet classes, no tasks)
//======================================================

interface port_if (input bit clk, input bit rst_n);

  // ----------------------------
  // Input side (into DUT)
  logic        valid_in;
  logic [3:0]  source_in;
  logic [3:0]  target_in;
  logic [7:0]  data_in;

  // ----------------------------
  // Output side (from DUT)
  logic        valid_out;
  logic [3:0]  source_out;
  logic [3:0]  target_out;
  logic [7:0]  data_out;

endinterface
