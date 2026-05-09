//  switch_4port.sv

`define NUM_PORTS  4
`define ADDR_WIDTH 4
`define DATA_WIDTH 8
`define FIFO_DEPTH 16

module switch_4port (
  input  wire clk,
  input  wire rst_n,
  port_if      port0,
  port_if      port1,
  port_if      port2,
  port_if      port3
);

  localparam int NUM_PORTS    = `NUM_PORTS;
  localparam int ADDR_WIDTH   = `ADDR_WIDTH;
  localparam int DATA_WIDTH   = `DATA_WIDTH;
  localparam int PACKET_WIDTH = 2*ADDR_WIDTH + DATA_WIDTH;
  localparam int FIFO_DEPTH    = `FIFO_DEPTH;
  

  //width of round-robin pointer/grant index
  localparam int RR_W = (NUM_PORTS <= 1) ? 1 : $clog2(NUM_PORTS);

  //arrays to collect external input signals
  reg                   ext_valid_in  [NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] ext_source_in [NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] ext_target_in [NUM_PORTS];
  reg  [DATA_WIDTH-1:0] ext_data_in   [NUM_PORTS];

  always @* begin
	//port 0
	ext_valid_in[0]  = port0.valid_in;
	ext_source_in[0] = port0.source_in;
	ext_target_in[0] = port0.target_in;
	ext_data_in[0]   = port0.data_in;

	//port 1
	ext_valid_in[1]  = port1.valid_in;
	ext_source_in[1] = port1.source_in;
	ext_target_in[1] = port1.target_in;
	ext_data_in[1]   = port1.data_in;

	//port 2
	ext_valid_in[2]  = port2.valid_in;
	ext_source_in[2] = port2.source_in;
	ext_target_in[2] = port2.target_in;
	ext_data_in[2]   = port2.data_in;

	//port 3
	ext_valid_in[3]  = port3.valid_in;
	ext_source_in[3] = port3.source_in;
	ext_target_in[3] = port3.target_in;
	ext_data_in[3]   = port3.data_in;
  end

  //fifo per input port (fifo_sync) signals
  wire                   in_fifo_full   [NUM_PORTS];
  wire                   in_fifo_empty  [NUM_PORTS];
  reg                    in_fifo_wr_en  [NUM_PORTS];
  reg                    in_fifo_rd_en  [NUM_PORTS];
  reg  [PACKET_WIDTH-1:0] in_fifo_din    [NUM_PORTS];
  wire [PACKET_WIDTH-1:0] in_fifo_dout   [NUM_PORTS];

  //fifo inputs wiring
  always @* begin
	for (int i = 0; i < NUM_PORTS; i++) begin
	  in_fifo_din[i]   = {ext_source_in[i], ext_target_in[i], ext_data_in[i]};
	  in_fifo_wr_en[i] = (ext_valid_in[i] === 1'b1) && (in_fifo_full[i] === 1'b0);
	end
  end

  //fifo for every input
  genvar gi;
  generate
	for (gi = 0; gi < NUM_PORTS; gi++) begin : GEN_IN_FIFO
	  fifo_sync #(
		.WIDTH (PACKET_WIDTH),
		.DEPTH (FIFO_DEPTH)
	  ) u_in_fifo (
		.clk   (clk),
		.rst_n (rst_n),
		.wr_en (in_fifo_wr_en[gi]),
		.din   (in_fifo_din[gi]),
		.rd_en (in_fifo_rd_en[gi]),
		.dout  (in_fifo_dout[gi]),
		.full  (in_fifo_full[gi]),
		.empty (in_fifo_empty[gi])
	  );
	end
  endgenerate
  

  //unpack fifo outputs into arrays entering the core logic of the switch
  reg                   in_valid [NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] in_source[NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] in_target[NUM_PORTS];
  reg  [DATA_WIDTH-1:0] in_data  [NUM_PORTS];

  always @* begin
	  for (int i = 0; i < NUM_PORTS; i++) begin
		// Defaults: never let X from dout leak into core logic
		in_valid[i]  = 1'b0;
		in_source[i] = '0;
		in_target[i] = '0;
		in_data[i]   = '0;

		// Only consume FIFO output when empty is known FALSE
		if (in_fifo_empty[i] === 1'b0) begin
		  in_valid[i] = 1'b1;
		  {in_source[i], in_target[i], in_data[i]} = in_fifo_dout[i];
		end
	  end
	end



  //packet parser outputs

  wire [NUM_PORTS-1:0] parsed_tgt  [NUM_PORTS];
  wire                 parsed_drop [NUM_PORTS];


  //packet parser instantiation

  genvar gp;
  generate
	for (gp = 0; gp < NUM_PORTS; gp++) begin : GEN_PARSER
	  packet_parser #(
		.NUM_PORTS  (NUM_PORTS),
		.ADDR_WIDTH (ADDR_WIDTH)
	  ) u_parser (
		.source_in  (in_source[gp]),
		.target_in  (in_target[gp]),
		.target_eff (parsed_tgt[gp]),
		.drop       (parsed_drop[gp])
	  );
	end
  endgenerate

  //pending target mask per input so we can now in case of multicas/broadcast which outputs port still waiting
  reg [NUM_PORTS-1:0] pending_mask     [NUM_PORTS];
  reg [NUM_PORTS-1:0] pending_mask_next[NUM_PORTS];

  //Round-Robin pointer per output
  reg [RR_W-1:0] rr_ptr     [NUM_PORTS];
  reg [RR_W-1:0] rr_ptr_next[NUM_PORTS];

  //grants latched by FSM: which input is selected for each OUTPUT
  reg            grant_valid_q   [NUM_PORTS];
  reg            grant_valid_next[NUM_PORTS];
  reg [RR_W-1:0]  grant_idx_q     [NUM_PORTS];
  reg [RR_W-1:0]  grant_idx_next  [NUM_PORTS];

  //outputs towards switch_port instances
  reg                   sp_valid_in  [NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] sp_source_in [NUM_PORTS];
  reg  [ADDR_WIDTH-1:0] sp_target_in [NUM_PORTS];
  reg  [DATA_WIDTH-1:0] sp_data_in   [NUM_PORTS];

  //FSM declaration
  typedef enum bit [1:0] {
	ST_IDLE,
	ST_RECV,
	ST_ROUTE,
	ST_SEND
  } state_t;

  state_t state, state_next;

  //helper variables used in always_comb
  reg any_data;
  reg any_grant;
  int sel;
  int idx;

  // explicit int temporaries for RR arithmetic (avoid width mismatches)
  int unsigned rr_base_u;
  reg [RR_W-1:0] rr_tmp;

  //helper function: count number of 1s in a mask
  function automatic int count_ones (input [NUM_PORTS-1:0] v);
	int c;
	c = 0;
	for (int b = 0; b < NUM_PORTS; b++) begin
	  if (v[b] === 1'b1) c++;
	end
	return c;
  endfunction

  //onehot to index helper function
  function automatic int onehot_to_index(input [ADDR_WIDTH-1:0] v);
	for (int b = 0; b < NUM_PORTS; b++)
	  if (v[b]) return b;
	return 0;
  endfunction

  //next state and combinational control logic
  always @* begin
	//default assignments
	state_next = state;

	for (int i = 0; i < NUM_PORTS; i++) begin
	  pending_mask_next[i] = pending_mask[i];
	  in_fifo_rd_en[i]     = 1'b0;
	end

	for (int j = 0; j < NUM_PORTS; j++) begin
	  rr_ptr_next[j]      = rr_ptr[j];
	  grant_valid_next[j] = grant_valid_q[j];
	  grant_idx_next[j]   = grant_idx_q[j];

	  sp_valid_in[j]  = 1'b0;
	  sp_source_in[j] = '0;
	  sp_target_in[j] = '0;
	  sp_data_in[j]   = '0;
	end

	case (state)

	  // IDLE
	  ST_IDLE: begin
		any_data = 1'b0;
		for (int i = 0; i < NUM_PORTS; i++) begin
			if (in_fifo_empty[i] === 1'b0) any_data = 1'b1;
		end

		if (any_data) begin
		  state_next = ST_RECV;
		end
	  end

	  // RECV
	  // RECV
	  ST_RECV: begin
		for (int i = 0; i < NUM_PORTS; i++) begin
		  if ((in_valid[i] === 1'b1) && (pending_mask[i] === '0)) begin
			if (parsed_drop[i]) begin
			  // drop packet immediately
			  pending_mask_next[i] = '0;
			  in_fifo_rd_en[i]     = 1'b1;
			end else begin
			  // accept packet: pending destinations are the sanitized mask
			  pending_mask_next[i] = parsed_tgt[i];
			end
		  end
		end
		state_next = ST_ROUTE;
	  end

	  // ROUTE
	  ST_ROUTE: begin
		any_grant = 1'b0;

		for (int j = 0; j < NUM_PORTS; j++) begin
		  grant_valid_next[j] = 1'b0;
		  grant_idx_next[j]   = '0;

		  sel = -1;

		  // we added this to avoid warning of the operation (2-bit rr_ptr + 32-bit int k) by doing RR math in int unsigned
		  sel = -1;
		  rr_base_u = int'($unsigned(rr_ptr[j]));

		  for (int k = 0; k < NUM_PORTS; k++) begin
			idx = (rr_base_u + k) % NUM_PORTS;

			// only take the first match, but keep iterating (no break)
			if ((sel == -1) && (in_valid[idx] === 1'b1) && (pending_mask[idx][j] === 1'b1)) begin
			  sel = idx;
			end
		  end


		  if (sel != -1) begin
			grant_valid_next[j] = 1'b1;
			grant_idx_next[j]   = sel[RR_W-1:0];

			rr_tmp = (sel + 1) % NUM_PORTS;
			rr_ptr_next[j] = rr_tmp;



			any_grant = 1'b1;
		  end
		end

		if (any_grant) begin
		  state_next = ST_SEND;
		end else begin
		  any_data = 1'b0;
		  for (int i = 0; i < NUM_PORTS; i++) begin
			  if (in_fifo_empty[i] === 1'b0) any_data = 1'b1;
		  end
		  if (any_data) state_next = ST_RECV;
		  else          state_next = ST_IDLE;
		end
	  end

	  // SEND 
	  ST_SEND: begin
		for (int j = 0; j < NUM_PORTS; j++) begin
		  if (grant_valid_q[j] === 1'b1) begin
			sel = int'($unsigned(grant_idx_q[j]));

			sp_valid_in[j]  = 1'b1;
			sp_source_in[j] = in_source[sel];
			sp_target_in[j] = in_target[sel];
			sp_data_in[j]   = in_data[sel];

			pending_mask_next[sel][j] = 1'b0;
		  end
		end

		for (int i = 0; i < NUM_PORTS; i++) begin
			if ((in_valid[i] === 1'b1) &&
					(pending_mask[i] !== '0) &&
					(pending_mask_next[i] === '0)) begin
				  in_fifo_rd_en[i] = 1'b1;
				end

		end

		state_next = ST_ROUTE;
	  end

	  default: begin
		state_next = ST_IDLE;
	  end
	endcase
  end

  //sequential
  always @(posedge clk) begin
	if (!rst_n) begin
	  state <= ST_IDLE;

	  for (int i = 0; i < NUM_PORTS; i++) begin
		pending_mask[i] <= '0;
	  end

	  for (int j = 0; j < NUM_PORTS; j++) begin
		rr_ptr[j]        <= '0;
		grant_valid_q[j] <= 1'b0;
		grant_idx_q[j]   <= '0;
	  end
	end else begin
	  state <= state_next;

	  for (int i = 0; i < NUM_PORTS; i++) begin
		pending_mask[i] <= pending_mask_next[i];
	  end

	  for (int j = 0; j < NUM_PORTS; j++) begin
		rr_ptr[j]        <= rr_ptr_next[j];
		grant_valid_q[j] <= grant_valid_next[j];
		grant_idx_q[j]   <= grant_idx_next[j];
	  end
	end
  end

  //OUTPUT ports via switch_port
  switch_port #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) u_port0 (
	.clk(clk), .rst_n(rst_n),
	.valid_in(sp_valid_in[0]), .source_in(sp_source_in[0]), .target_in(sp_target_in[0]), .data_in(sp_data_in[0]),
	.valid_out(port0.valid_out), .source_out(port0.source_out), .target_out(port0.target_out), .data_out(port0.data_out)
  );

  switch_port #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) u_port1 (
	.clk(clk), .rst_n(rst_n),
	.valid_in(sp_valid_in[1]), .source_in(sp_source_in[1]), .target_in(sp_target_in[1]), .data_in(sp_data_in[1]),
	.valid_out(port1.valid_out), .source_out(port1.source_out), .target_out(port1.target_out), .data_out(port1.data_out)
  );

  switch_port #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) u_port2 (
	.clk(clk), .rst_n(rst_n),
	.valid_in(sp_valid_in[2]), .source_in(sp_source_in[2]), .target_in(sp_target_in[2]), .data_in(sp_data_in[2]),
	.valid_out(port2.valid_out), .source_out(port2.source_out), .target_out(port2.target_out), .data_out(port2.data_out)
  );

  switch_port #(.ADDR_WIDTH(ADDR_WIDTH), .DATA_WIDTH(DATA_WIDTH)) u_port3 (
	.clk(clk), .rst_n(rst_n),
	.valid_in(sp_valid_in[3]), .source_in(sp_source_in[3]), .target_in(sp_target_in[3]), .data_in(sp_data_in[3]),
	.valid_out(port3.valid_out), .source_out(port3.source_out), .target_out(port3.target_out), .data_out(port3.data_out)
  );

endmodule
