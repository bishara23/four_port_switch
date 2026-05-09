//=========================================
// switch_4port_formal_sva.sv
//formal checks for switch_4port


module switch_4port_formal_sva;

  // ----------------------------
  // clock/reset
  wire clk   = formal_top.clk;
  wire rst_n = formal_top.rst_n;

  default clocking cb @(posedge clk); endclocking
  default disable iff (!rst_n);

  localparam int NUM_PORTS = 4;
  localparam int MAX_LAT   = 32;

  // RR pointer width for NUM_PORTS=4
  localparam int RR_W = $clog2(NUM_PORTS);

  // A conservative bookkeeping bound for credits.
  
  localparam int CREDIT_MAX = 64;

  // ----------------------------
  // Helper functions
  //check if its one hot coded
  function automatic bit is_onehot4(input logic [3:0] v);
    return (v == 4'b0001) || (v == 4'b0010) || (v == 4'b0100) || (v == 4'b1000);
  endfunction
  // count ones function
  function automatic int count_ones4(input logic [3:0] v);
    int c; c = 0;
    for (int k = 0; k < 4; k++) if (v[k]) c++;
    return c;
  endfunction

  // RR increment: (x + 1) mod NUM_PORTS, returned in RR_W bits
  function automatic logic [RR_W-1:0] rr_inc(input logic [RR_W-1:0] v);
    int unsigned tmp;
    tmp = int'($unsigned(v));
    tmp = (tmp + 1) % NUM_PORTS;
    rr_inc = tmp[RR_W-1:0];
  endfunction

  // ----------------------------
  // pull useful DUT internals (signals from switch_4port.sv)
  
  wire [1:0] state = formal_top.dut.state;

  wire in_fifo_full    [NUM_PORTS] = formal_top.dut.in_fifo_full;
  wire in_fifo_empty   [NUM_PORTS] = formal_top.dut.in_fifo_empty;
  wire in_fifo_wr_en   [NUM_PORTS] = formal_top.dut.in_fifo_wr_en;
  wire in_fifo_rd_en   [NUM_PORTS] = formal_top.dut.in_fifo_rd_en;

  wire in_valid          [NUM_PORTS] = formal_top.dut.in_valid;
  wire [NUM_PORTS-1:0] pending_mask  [NUM_PORTS] = formal_top.dut.pending_mask;

  wire grant_valid_q     [NUM_PORTS] = formal_top.dut.grant_valid_q;
  wire [RR_W-1:0] grant_idx_q [NUM_PORTS] = formal_top.dut.grant_idx_q;

  // combinational "next" (computed in ST_ROUTE)
  wire grant_valid_next  [NUM_PORTS] = formal_top.dut.grant_valid_next;
  wire [RR_W-1:0] grant_idx_next [NUM_PORTS] = formal_top.dut.grant_idx_next;
  wire [RR_W-1:0] rr_ptr_next     [NUM_PORTS] = formal_top.dut.rr_ptr_next;

  // inputs captured in DUT
  wire ext_valid_in        [NUM_PORTS] = formal_top.dut.ext_valid_in;
  wire [3:0] ext_source_in [NUM_PORTS] = formal_top.dut.ext_source_in;
  wire [3:0] ext_target_in [NUM_PORTS] = formal_top.dut.ext_target_in;
  wire [7:0] ext_data_in   [NUM_PORTS] = formal_top.dut.ext_data_in;

  // ----------------------------
  // ENV assumptions (legal packet format + no overflow + non-vacuous traffic)
  
    genvar p;
  generate
    for (p = 0; p < NUM_PORTS; p++) begin : GEN_ENV

      // legal format
      assume property ( ext_valid_in[p] |-> is_onehot4(ext_source_in[p]) );
      assume property ( ext_valid_in[p] |-> (ext_target_in[p] != 4'b0000) );

      // unicast: target cannot include source bit
      assume property (
        ext_valid_in[p] && (count_ones4(ext_target_in[p]) == 1)
        |-> ((ext_target_in[p] & ext_source_in[p]) == 4'b0000)
      );

      // no overflow: don't inject when FIFO full
      assume property ( !(ext_valid_in[p] && in_fifo_full[p]) );

      // stability while valid
      assume property ( ext_valid_in[p] |->
                        $stable(ext_source_in[p]) &&
                        $stable(ext_target_in[p]) &&
                        $stable(ext_data_in[p]) );

    end
  endgenerate

  // ensure there is some traffic eventually (avoids "no packets forever")
  assume property ( ##[1:$] (ext_valid_in[0] || ext_valid_in[1] || ext_valid_in[2] || ext_valid_in[3]) );

  // ----------------------------
  // (1) FSM legality
  
  A_FSM_STATE_LEGAL:
  assert property ( state inside {2'd0, 2'd1, 2'd2, 2'd3} );

  // ----------------------------
  // (2) FIFO safety (uses DUT flags)
  
  genvar i;
  generate
    for (i = 0; i < NUM_PORTS; i++) begin : GEN_FIFO

      A_NO_WRITE_WHEN_FULL:
      assert property ( in_fifo_wr_en[i] |-> !in_fifo_full[i] );

      A_NO_READ_WHEN_EMPTY:
      assert property ( in_fifo_rd_en[i] |-> !in_fifo_empty[i] );

    end
  endgenerate

  // ----------------------------
  // (2b) independent "credit" bookkeeping (no phantom read / duplication-style consume)
  
  int unsigned credit [NUM_PORTS];

  // update credits with the same enables the DUT uses
  always_ff @(posedge clk) begin
    if (!rst_n) begin
      for (int k = 0; k < NUM_PORTS; k++) credit[k] <= 0;
    end else begin
      for (int k = 0; k < NUM_PORTS; k++) begin
        // treat simultaneous wr+rd as net 0
        unique case ({in_fifo_wr_en[k], in_fifo_rd_en[k]})
          2'b10: credit[k] <= credit[k] + 1;
          2'b01: credit[k] <= credit[k] - 1;
          default: credit[k] <= credit[k];
        endcase
      end
    end
  end

  generate
    for (i = 0; i < NUM_PORTS; i++) begin : GEN_CREDIT

      // "consume implies previously accepted": cannot read when credit==0
      A_READ_AFTER_ACCEPT:
      assert property ( in_fifo_rd_en[i] |-> (credit[i] > 0) );

      // sanity bounds (helps catch runaway behavior)
      A_CREDIT_WITHIN_BOUND:
      assert property ( credit[i] <= CREDIT_MAX );

    end
  endgenerate

  // --------------------------------------------------------------------------
  // (3) Grant correctness + RR pointer update correctness
  
  genvar o;
  generate
    for (o = 0; o < NUM_PORTS; o++) begin : GEN_GRANT

      // eligibility: if ST_ROUTE chooses a grant for output o,it must point to an input that is valid and has pending for that output.
      A_GRANTED_INPUT_IS_ELIGIBLE:
      assert property (
        (state == formal_top.dut.ST_ROUTE) && grant_valid_next[o]
        |->
        ( in_valid[grant_idx_next[o]] &&
          pending_mask[grant_idx_next[o]][o] )
      );

      // RR mechanism correctness: if output o grants input idx, then rr_ptr_next[o] must become idx+1 mod N.
      A_RR_PTR_FOLLOWS_GRANT:
      assert property (
        (state == formal_top.dut.ST_ROUTE) && grant_valid_next[o]
        |->
        ( rr_ptr_next[o] == rr_inc(grant_idx_next[o]) )
      );

    end
  endgenerate

  // ---------------------------------------------
  // (4) "no packet loss" for accepted packets
  
    generate
    for (i = 0; i < NUM_PORTS; i++) begin : GEN_NOLOSS

      // Any accepted enqueue will be eventually dequeued within MAX_LAT cycles
      // (bounded liveness; assumes forward progress in the modeled design).
      A_ACCEPTED_EVENTUALLY_CONSUMED:
      assert property ( in_fifo_wr_en[i] |-> ##[1:MAX_LAT] in_fifo_rd_en[i] );

    end
  endgenerate

  // ----------------------------
  // Covers (reachability)
  

  // saw at least one accept
  C_SAW_ACCEPT:
  cover property ( in_fifo_wr_en[0] );

  // saw accept then consume within bound
  C_SAW_CONSUME:
  cover property ( in_fifo_wr_en[0] ##[1:MAX_LAT] in_fifo_rd_en[0] );

  // saw FIFO full at least once (stress/backpressure reachability)
  C_SAW_FIFO_FULL:
  cover property ( in_fifo_full[0] );

  // saw contention on some output (at least two inputs request same output)
  C_SAW_CONTENTION_OUT0:
  cover property (
    (in_valid[0] && pending_mask[0][0]) &&
    (in_valid[1] && pending_mask[1][0])
  );

endmodule
