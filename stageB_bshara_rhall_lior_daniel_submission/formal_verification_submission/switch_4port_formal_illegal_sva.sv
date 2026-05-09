// switch_4port_formal_illegal_sva.sv
module switch_4port_formal_illegal_sva;

  // ----------------------------------
  // clock/reset (from formal_top)

  wire clk   = formal_top.clk;
  wire rst_n = formal_top.rst_n;

  default clocking cb @(posedge clk); endclocking
  default disable iff (!rst_n);

  localparam int NUM_PORTS = 4;
  localparam int RR_W      = $clog2(NUM_PORTS);

  // ----------------------------
  // helper functions

  function automatic int count_ones4(input logic [3:0] v);
    int c; c = 0;
    for (int k = 0; k < 4; k++) if (v[k]) c++;
    return c;
  endfunction

  function automatic int onehot_to_index4(input logic [3:0] v);
    int idx; idx = 0;
    for (int k = 0; k < 4; k++) if (v[k]) idx = k;
    return idx;
  endfunction

  // ---------------------------------------------
  // pull DUT internals
  wire [1:0] state = formal_top.dut.state;

  // state encodings from DUT typedef enum (ST_IDLE, ST_RECV, ST_ROUTE, ST_SEND)
  localparam logic [1:0] ST_IDLE  = 2'd0;
  localparam logic [1:0] ST_RECV  = 2'd1;

  wire in_valid          [NUM_PORTS] = formal_top.dut.in_valid;
  wire [3:0] in_source   [NUM_PORTS] = formal_top.dut.in_source;
  wire [3:0] in_target   [NUM_PORTS] = formal_top.dut.in_target;

  wire [NUM_PORTS-1:0] parsed_tgt  [NUM_PORTS] = formal_top.dut.parsed_tgt;
  wire                 parsed_drop [NUM_PORTS] = formal_top.dut.parsed_drop;

  wire [NUM_PORTS-1:0] pending_mask      [NUM_PORTS] = formal_top.dut.pending_mask;
  wire [NUM_PORTS-1:0] pending_mask_next [NUM_PORTS] = formal_top.dut.pending_mask_next;

  wire in_fifo_rd_en [NUM_PORTS] = formal_top.dut.in_fifo_rd_en;

  // -------------------------------
  // (A) packet_parser correctness vs in_source/in_target
  genvar p;
  generate
    for (p = 0; p < NUM_PORTS; p++) begin : GEN_PARSER_CHECKS

      // 1) target==0 => drop, tgt_eff==0
      A_PP_ZERO_TGT_DROP:
      assert property (
        in_valid[p] && (count_ones4(in_target[p]) == 0)
        |->
        (parsed_drop[p] && (parsed_tgt[p] == 4'b0000))
      );

      // 2) unicast (ones==1) and includes source bit => drop, tgt_eff==0
      A_PP_UNICAST_LOOPBACK_DROP:
      assert property (
        in_valid[p] &&
        (count_ones4(in_target[p]) == 1) &&
        ((in_target[p] & in_source[p]) != 4'b0000)
        |->
        (parsed_drop[p] && (parsed_tgt[p] == 4'b0000))
      );

      // 3) unicast (ones==1) and NOT includes source => keep as-is, drop=0
      A_PP_UNICAST_KEEP:
      assert property (
        in_valid[p] &&
        (count_ones4(in_target[p]) == 1) &&
        ((in_target[p] & in_source[p]) == 4'b0000)
        |->
        (!parsed_drop[p] && (parsed_tgt[p] == in_target[p]))
      );

      // 4) multicast (2..3 bits): clear the source bit (by index), drop only if becomes 0
      A_PP_MULTICAST_SANITIZE:
      assert property (
        in_valid[p] &&
        (count_ones4(in_target[p]) >= 2) &&
        (count_ones4(in_target[p]) <= (NUM_PORTS-1))
        |->
        (
          parsed_tgt[p] ==
            (in_target[p] & ~(4'b0001 << onehot_to_index4(in_source[p])))
        )
      );

      // 5) broadcast (4 bits): unchanged, drop=0
      A_PP_BROADCAST_KEEP:
      assert property (
        in_valid[p] && (count_ones4(in_target[p]) == NUM_PORTS)
        |->
        (!parsed_drop[p] && (parsed_tgt[p] == in_target[p]))
      );

      // 6) drop flag must match "target_eff==0" cases from parser

      A_PP_DROP_IFF_TGT_EFF_ZERO_OR_BAD_UNICAST:
      assert property (
        in_valid[p]
        |->
        (
          parsed_drop[p] ==
            (
              (count_ones4(in_target[p]) == 0) ||
              ((count_ones4(in_target[p]) == 1) && ((in_target[p] & in_source[p]) != 4'b0000)) ||
              // multicast/bcast safety: drop iff sanitized tgt is zero
              ((count_ones4(in_target[p]) >= 2) && (parsed_tgt[p] == 4'b0000))
            )
        )
      );

    end
  endgenerate

  // ----------------------------
  // (B) ST_RECV behavior: dropped packets are consumed immediately
   genvar i;
  generate
    for (i = 0; i < NUM_PORTS; i++) begin : GEN_RECV_DROP
      // When a fresh packet is present (in_valid && pending_mask==0)ST_RECV   must either drop: rd_en=1, pending_mask_next stays 0 or accept: pending_mask_next loads parsed_tgt
      A_RECV_DROP_CONSUMES:
      assert property (
        (state == ST_RECV) && in_valid[i] && (pending_mask[i] == '0) && parsed_drop[i]
        |->
        (in_fifo_rd_en[i] && (pending_mask_next[i] == '0))
      );

      A_RECV_ACCEPT_LOADS_PENDING:
      assert property (
        (state == ST_RECV) && in_valid[i] && (pending_mask[i] == '0) && !parsed_drop[i]
        |->
        (!in_fifo_rd_en[i] && (pending_mask_next[i] == parsed_tgt[i]))
      );
    end
  endgenerate

  // ----------------------------
  // Covers (sanity reachability)

  C_SEE_DROP_CASE:
  cover property ( (state == ST_RECV) && in_valid[0] && (pending_mask[0] == '0) && parsed_drop[0] );

  C_SEE_MULTICAST_SANITIZE:
  cover property ( in_valid[0] && (count_ones4(in_target[0]) == 2) &&
                   (parsed_tgt[0] != in_target[0]) );

endmodule

