
//switch_basic_tb.sv
//sport0=0001, port1=0010, port2=0100, port3=1000


module switch_basic_tb;


  //clock & reset

  logic clk;
  logic rst_n;

  //4 interfaces, one per port
  port_if port0_if (clk, rst_n);
  port_if port1_if (clk, rst_n);
  port_if port2_if (clk, rst_n);
  port_if port3_if (clk, rst_n);

  // DUT
  switch_4port dut (
	.clk   (clk),
	.rst_n (rst_n),
	.port0 (port0_if),
	.port1 (port1_if),
	.port2 (port2_if),
	.port3 (port3_if)
  );

  //clock generation - 100 MHz
  initial clk = 0;
  always #5 clk = ~clk;

  //global error counter
  int error_count = 0;

  //control whether Test 10 runs
  localparam bit ENABLE_TEST_8 = 1;


  // Simple packet type + observed queues (scoreboard storage)

  typedef struct packed {
	logic [3:0] src;   //one hot source
	logic [3:0] tgt;   //mask
	logic [7:0] data;
  } packet_t;

  // observed_pkts[port][idx]  -- queue of packets per port
  packet_t observed_pkts [4][$];


  //helper: one-hot source to index 0..3 

  function automatic int src_to_idx(input logic [3:0] s);
	case (s)
	  4'b0001: src_to_idx = 0;
	  4'b0010: src_to_idx = 1;
	  4'b0100: src_to_idx = 2;
	  4'b1000: src_to_idx = 3;
	  default: src_to_idx = -1;
	endcase
  endfunction


  // Monitor: always watching all outputs

  always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
	  //clear queues on reset
	  for (int p = 0; p < 4; p++) begin
		observed_pkts[p].delete();
	  end
	end else begin
	  packet_t pkt;

	  //PORT 0
	  if (port0_if.valid_out) begin
		pkt.src  = port0_if.source_out;
		pkt.tgt  = port0_if.target_out;
		pkt.data = port0_if.data_out;
		observed_pkts[0].push_back(pkt);
		$display("MONITOR T=%0t PORT0 src=%b tgt=%b data=%0h",$time, pkt.src, pkt.tgt, pkt.data);
	  end

	  //PORT 1
	  if (port1_if.valid_out) begin
		pkt.src  = port1_if.source_out;
		pkt.tgt  = port1_if.target_out;
		pkt.data = port1_if.data_out;
		observed_pkts[1].push_back(pkt);
		$display("MONITOR T=%0t PORT1 src=%b tgt=%b data=%0h",$time, pkt.src, pkt.tgt, pkt.data);
	  end

	  //PORT 2
	  if (port2_if.valid_out) begin
		pkt.src  = port2_if.source_out;
		pkt.tgt  = port2_if.target_out;
		pkt.data = port2_if.data_out;
		observed_pkts[2].push_back(pkt);
		$display("MONITOR T=%0t PORT2 src=%b tgt=%b data=%0h",$time, pkt.src, pkt.tgt, pkt.data);
	  end

	  //PORT 3
	  if (port3_if.valid_out) begin
		pkt.src  = port3_if.source_out;
		pkt.tgt  = port3_if.target_out;
		pkt.data = port3_if.data_out;
		observed_pkts[3].push_back(pkt);
		$display("MONITOR T=%0t PORT3 src=%b tgt=%b data=%0h",$time, pkt.src, pkt.tgt, pkt.data);
	  end
	end
  end


  //now we define tasks we used


  //clear all DUT inputs
  task automatic clear_inputs();
	port0_if.valid_in = 0;
	port1_if.valid_in = 0;
	port2_if.valid_in = 0;
	port3_if.valid_in = 0;

	port0_if.source_in = '0;
	port1_if.source_in = '0;
	port2_if.source_in = '0;
	port3_if.source_in = '0;

	port0_if.target_in = '0;
	port1_if.target_in = '0;
	port2_if.target_in = '0;
	port3_if.target_in = '0;

	port0_if.data_in   = '0;
	port1_if.data_in   = '0;
	port2_if.data_in   = '0;
	port3_if.data_in   = '0;
  endtask

  //clear observed packets 
  task automatic clear_observed();
	for (int p = 0; p < 4; p++) begin
	  observed_pkts[p].delete();
	end
  endtask

  //check how many packets arrived on a port
  task automatic check_packet_count(
	input string testname,
	input int    port,
	input int    exp_count
  );
	int got = observed_pkts[port].size();
	if (got != exp_count) begin
	  $error("%s: expected %0d packet/s on port%0d, got %0d",testname, exp_count, port, got);
	  error_count++;
	end else begin
	  $display("%s: PASS packet count on port%0d (count=%0d)",testname, port, got);
	end
  endtask

  // Check that a specific packet (by index) matches expected values
  task automatic check_packet_on_port(
	input string      testname,
	input int         port,
	input int         idx,          //which packet on that port (0-based)
	input logic [3:0] exp_src,      //one hot expected src
	input logic [3:0] exp_tgt,
	input logic [7:0] exp_data
  );
	packet_t pkt; 

	if (observed_pkts[port].size() <= idx) begin
	  $error("%s: expected packet #%0d on port%0d, but only %0d packet/s seen",testname, idx, port, observed_pkts[port].size());
	  error_count++;
	  return;
	end

	pkt = observed_pkts[port][idx];

	if (pkt.src  !== exp_src || pkt.tgt  !== exp_tgt || pkt.data !== exp_data) begin
	  $error("%s: mismatch on port%0d pkt[%0d]. Expected src=%b tgt=%b data=%0h, got src=%b tgt=%b data=%0h",testname, port, idx, exp_src, exp_tgt, exp_data, pkt.src, pkt.tgt, pkt.data);
	  error_count++;
	end else begin
	  $display("%s: PASS on port%0d pkt[%0d] (src=%b tgt=%b data=%0h)", testname, port, idx, pkt.src, pkt.tgt, pkt.data);
	end
  endtask

  //expect no packets on a port
  task automatic check_no_packets_on_port(
	input string testname,
	input int    port
  );
	if (observed_pkts[port].size() != 0) begin
	  $error("%s: expected no packets on port%0d, but saw %0d", testname, port, observed_pkts[port].size());
	  error_count++;
	end else begin
	  $display("%s: PASS (no packets on port%0d)", testname, port);
	end
  endtask

  // Main stimulus
  
  initial begin
	string   tname;

	//temp variables used by some tests
	int      i;
	packet_t pkt_iter;

	//for test 10 pattern checking
	int cnt_src0_10, cnt_src0_20;
	int cnt_src1_11, cnt_src1_21;
	int cnt_src2_12, cnt_src2_22;
	int other_err_10;

	//for test 12
	int src_seen_4way[4];

	//for test 13
	int src_cnt_overlap[4];

	int src_idx;


	//reset sequence

	rst_n = 0;
	clear_inputs();
	clear_observed();
	repeat (4) @(posedge clk);
	rst_n = 1;
	@(posedge clk);


	//test 1: single-destination packet  port0 -> port1

	tname = "test 1";
	$display("\n--- %s: single-dest 0 -> 1 ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port0_if.source_in = 4'b0001 << 0; //src=0 one-hot
	port0_if.target_in = 4'b0010; //mask for port1
	port0_if.data_in   = 8'hA5; //data
	port0_if.valid_in  = 1;
	@(posedge clk);
	port0_if.valid_in  = 0;

	//let DUT flush it out
	repeat (10) @(posedge clk);

	//expect exactly 1 packet on port1 none on others
	check_packet_count(tname, 1, 1);
	check_packet_on_port(tname, 1, 0, 4'b0001, 4'b0010, 8'hA5);

	check_packet_count(tname, 0, 0);
	check_packet_count(tname, 2, 0);
	check_packet_count(tname, 3, 0);

	//test 2: Contention - 0 then 1 -> 2 (sequential)

	tname = "Test 2";
	$display("\n--- %s: contention 0,1 -> 2 (sequential) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	//first packet from port0 to port2
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0100;  //mask for port2
	port0_if.data_in   = 8'h11;
	port0_if.valid_in  = 1;
	@(posedge clk);

	//second packet from port1 to port2 (next cycle)
	port0_if.valid_in  = 0;
	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b0100;  //mask for port2
	port1_if.data_in   = 8'h22;
	port1_if.valid_in  = 1;
	@(posedge clk);
	port1_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	//expect 2 packets on port2 none on others
	check_packet_count(tname, 2, 2);
	check_packet_on_port(tname, 2, 0, 4'b0001, 4'b0100, 8'h11);
	check_packet_on_port(tname, 2, 1, 4'b0010, 4'b0100, 8'h22);

	check_packet_count(tname, 0, 0);
	check_packet_count(tname, 1, 0);
	check_packet_count(tname, 3, 0);

	// Test 3: Same-cycle arrival 0 & 1 -> 2

	tname = "test 3";
	$display("\n--- %s: same-cycle arrival 0 & 1 -> 2 ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	//both packets in same cycle
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0100; //mask for port2
	port0_if.data_in   = 8'h55;
	port0_if.valid_in  = 1;

	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b0100; //mask for port2
	port1_if.data_in   = 8'h77;
	port1_if.valid_in  = 1;

	@(posedge clk);
	port0_if.valid_in = 0;
	port1_if.valid_in = 0;

	repeat (20) @(posedge clk);

	//expect 2 packets on port2, none on others
	check_packet_count(tname, 2, 2);
	check_packet_on_port(tname, 2, 0, 4'b0001, 4'b0100, 8'h55);
	check_packet_on_port(tname, 2, 1, 4'b0010, 4'b0100, 8'h77);

	check_packet_count(tname, 0, 0);
	check_packet_count(tname, 1, 0);
	check_packet_count(tname, 3, 0);



	//test 4: multicast 1 -> {0,2,3}

	tname = "test 4";
	$display("\n--- %s: multicast 1 -> {0,2,3} ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b1101; // ports 0,2,3
	port1_if.data_in   = 8'hC3;
	port1_if.valid_in  = 1;
	@(posedge clk);
	port1_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	//expect 1 packet each on ports 0,2,3 none on 1
	check_packet_count(tname, 0, 1);
	check_packet_count(tname, 2, 1);
	check_packet_count(tname, 3, 1);
	check_packet_count(tname, 1, 0);

	check_packet_on_port(tname, 0, 0, 4'b0010, 4'b1101, 8'hC3);
	check_packet_on_port(tname, 2, 0, 4'b0010, 4'b1101, 8'hC3);
	check_packet_on_port(tname, 3, 0, 4'b0010, 4'b1101, 8'hC3);


	//test 5: multicast with self in mask: 1 -> {0,1,2}
	//expect: packets only to 0 and 2 and no output on 1
	
	tname = "test 5";
	$display("\n--- %s: multicast 1 -> {0,1,2} (no loopback) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b0111; //ports 0,1,2 in mask
	port1_if.data_in   = 8'hD6;
	port1_if.valid_in  = 1;
	@(posedge clk);
	port1_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	//expect packets on 0 and 2, none on 1 or 3
	check_packet_count(tname, 0, 1);
	check_packet_count(tname, 2, 1);
	check_no_packets_on_port(tname, 1);
	check_packet_count(tname, 3, 0);

	check_packet_on_port(tname, 0, 0, 4'b0010, 4'b0111, 8'hD6);
	check_packet_on_port(tname, 2, 0, 4'b0010, 4'b0111, 8'hD6);


	// Test 6: Broadcast 0 -> ALL (including source port0)
	//expect: one packet on each port 0,1,2,3

	tname = "test 6";
	$display("\n--- %s: broadcast 0 -> all (0,1,2,3) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b1111; //broadcast mask
	port0_if.data_in   = 8'hBB;
	port0_if.valid_in  = 1;
	@(posedge clk);
	port0_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	//expect 1 packet on every port: 0,1,2,3
	check_packet_count(tname, 0, 1);
	check_packet_count(tname, 1, 1);
	check_packet_count(tname, 2, 1);
	check_packet_count(tname, 3, 1);

	check_packet_on_port(tname, 0, 0, 4'b0001, 4'b1111, 8'hBB);
	check_packet_on_port(tname, 1, 0, 4'b0001, 4'b1111, 8'hBB);
	check_packet_on_port(tname, 2, 0, 4'b0001, 4'b1111, 8'hBB);
	check_packet_on_port(tname, 3, 0, 4'b0001, 4'b1111, 8'hBB);


	// Test 7: Parallel non-conflicting traffic
	// 0 -> 1 and 2 -> 3 in the same cycle

	tname = "test 7";
	$display("\n--- %s: parallel 0->1 and 2->3 ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0010; //mask for port1
	port0_if.data_in   = 8'hE0;
	port0_if.valid_in  = 1;

	port2_if.source_in = 4'b0001 << 2;
	port2_if.target_in = 4'b1000; //mask for port3
	port2_if.data_in   = 8'hE2;
	port2_if.valid_in  = 1;

	@(posedge clk);
	port0_if.valid_in = 0;
	port2_if.valid_in = 0;

	repeat (20) @(posedge clk);

	//expect 1 packet on port1 and 1 on port3 none on 0,2
	check_packet_count(tname, 1, 1);
	check_packet_count(tname, 3, 1);
	check_packet_count(tname, 0, 0);
	check_packet_count(tname, 2, 0);

	check_packet_on_port(tname, 1, 0, 4'b0001, 4'b0010, 8'hE0);
	check_packet_on_port(tname, 3, 0, 4'b0100, 4'b1000, 8'hE2);

	//test 8: 0,1,3 -> 2 (two packets each)
	// stress test with PASS/FAIL checks

	if (ENABLE_TEST_8) begin
	  tname = "test 8";
	  $display("\n--- %s: 0,1,3 -> 2 (two packets each) ---", tname);

	  clear_inputs();
	  clear_observed();
	  @(posedge clk);

	  //first batch: ports 0,1,3 send to port2 (different data)
	  port0_if.source_in = 4'b0001 << 0;
	  port0_if.target_in = 4'b0100; //port2
	  port0_if.data_in   = 8'h10;
	  port0_if.valid_in  = 1;

	  port1_if.source_in = 4'b0001 << 1;
	  port1_if.target_in = 4'b0100; //port2
	  port1_if.data_in   = 8'h11;
	  port1_if.valid_in  = 1;

	  port3_if.source_in = 4'b0001 << 3;
	  port3_if.target_in = 4'b0100; //port2
	  port3_if.data_in   = 8'h13;   // was 12 when using port2
	  port3_if.valid_in  = 1;

	  @(posedge clk);
	  port0_if.valid_in = 0;
	  port1_if.valid_in = 0;
	  port3_if.valid_in = 0;

	  @(posedge clk); //small gap

	  // Second batch
	  port0_if.source_in = 4'b0001 << 0;
	  port0_if.target_in = 4'b0100; //port2
	  port0_if.data_in   = 8'h20;
	  port0_if.valid_in  = 1;

	  port1_if.source_in = 4'b0001 << 1;
	  port1_if.target_in = 4'b0100; //port2
	  port1_if.data_in   = 8'h21;
	  port1_if.valid_in  = 1;

	  port3_if.source_in = 4'b0001 << 3;
	  port3_if.target_in = 4'b0100; //port2
	  port3_if.data_in   = 8'h23;   // was 22 when using port2
	  port3_if.valid_in  = 1;

	  @(posedge clk);
	  port0_if.valid_in = 0;
	  port1_if.valid_in = 0;
	  port3_if.valid_in = 0;

	  // Let it drain; monitor will print all 6 packets
	  repeat (40) @(posedge clk);

	  //basic count check: port2 must see 6 packets total
	  check_packet_count(tname, 2, 6);

	  //detailed pattern check on port2, order-independent
	  cnt_src0_10 = 0; cnt_src0_20 = 0;
	  cnt_src1_11 = 0; cnt_src1_21 = 0;
	  // reuse cnt_src2_* variables for src3 in this test (to avoid adding new ints)
	  cnt_src2_12 = 0; cnt_src2_22 = 0;   // here means: src3_13 and src3_23
	  other_err_10 = 0;

	  for (i = 0; i < observed_pkts[2].size(); i++) begin
		pkt_iter = observed_pkts[2][i];

		if (pkt_iter.tgt !== 4'b0100)
		  other_err_10++;

		case (pkt_iter.src)
		  4'b0001: begin  // src 0
			if      (pkt_iter.data == 8'h10) cnt_src0_10++;
			else if (pkt_iter.data == 8'h20) cnt_src0_20++;
			else                             other_err_10++;
		  end
		  4'b0010: begin  // src 1
			if      (pkt_iter.data == 8'h11) cnt_src1_11++;
			else if (pkt_iter.data == 8'h21) cnt_src1_21++;
			else                             other_err_10++;
		  end
		  4'b1000: begin  // src 3
			if      (pkt_iter.data == 8'h13) cnt_src2_12++;  
			else if (pkt_iter.data == 8'h23) cnt_src2_22++;  
			else                             other_err_10++;
		  end
		  default: other_err_10++;
		endcase
	  end

	  if (cnt_src0_10 != 1 || cnt_src0_20 != 1 ||
		  cnt_src1_11 != 1 || cnt_src1_21 != 1 ||
		  cnt_src2_12 != 1 || cnt_src2_22 != 1 ||
		  other_err_10   != 0) begin
		$error("%s: unexpected packet pattern on port2 in stress test", tname);
		error_count++;
	  end else begin
		$display("%s: PASS packet pattern on port2 (6 packets from src 0,1,3)", tname);
	  end

	  //no packets on other ports in this test
	  check_packet_count(tname, 0, 0);
	  check_packet_count(tname, 1, 0);
	  check_packet_count(tname, 3, 0);
	end


	//test 9: mask = 0 => no destination (drop packet)

	tname = "test 9";
	$display("\n--- %s: source 0, target mask 0000 (drop) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0000;  //no destination bits set
	port0_if.data_in   = 8'h5A;
	port0_if.valid_in  = 1;
	@(posedge clk);
	port0_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	check_no_packets_on_port(tname, 0);
	check_no_packets_on_port(tname, 1);
	check_no_packets_on_port(tname, 2);
	check_no_packets_on_port(tname, 3);


	//test 10: 4-way contention including port2
	//all ports send traffic that includes output port2.
	//port2 uses broadcast mask so sending to itself is legal.
	//we require that port2 sees exactly one packet from each src 0..3.
	// --------------------------------------------------
	tname = "test 10";
	$display("\n--- %s: 0,1,2(bcast),3 -> include port2 ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	//port0: single-dest to port2
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0100;
	port0_if.data_in   = 8'h10;
	port0_if.valid_in  = 1;

	//port1: single-dest to port2
	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b0100;
	port1_if.data_in   = 8'h11;
	port1_if.valid_in  = 1;

	//port2: broadcast (includes port2 as destination)
	port2_if.source_in = 4'b0001 << 2;
	port2_if.target_in = 4'b1111;   // broadcast includes port2
	port2_if.data_in   = 8'h12;
	port2_if.valid_in  = 1;

	//port3: single-dest to port2
	port3_if.source_in = 4'b0001 << 3;
	port3_if.target_in = 4'b0100;
	port3_if.data_in   = 8'h13;
	port3_if.valid_in  = 1;

	@(posedge clk);
	port0_if.valid_in = 0;
	port1_if.valid_in = 0;
	port2_if.valid_in = 0;
	port3_if.valid_in = 0;

	repeat (40) @(posedge clk);

	//check: port2 should see one packet from each src 0..3 (order independent)
	check_packet_count(tname, 2, 4);

	for (i = 0; i < 4; i++) begin
	  src_seen_4way[i] = 0;
	end

	for (i = 0; i < observed_pkts[2].size(); i++) begin
	  pkt_iter = observed_pkts[2][i];
	  src_idx  = src_to_idx(pkt_iter.src);
	  if (src_idx >= 0 && src_idx < 4)
		src_seen_4way[src_idx]++;
	end

	if (src_seen_4way[0] != 1 ||
		src_seen_4way[1] != 1 ||
		src_seen_4way[2] != 1 ||
		src_seen_4way[3] != 1) begin
	  $error("%s: expected exactly one packet from each src 0..3 on port2", tname);
	  error_count++;
	end else begin
	  $display("%s: PASS (port2 saw one packet from each src 0..3)", tname);
	end


	// test 11: overlapping multicasts 0 -> {1,2} and 1 -> {2,3} in same cycle
	// (no self-bits in masks, consistent with multicast rule)
	// we should get:
	//port1: 1 pkt from src=0
	//port3: 1 pkt from src=1
	//port2: 2 pkts (from 0 and 1), order independent

	tname = "test 11";
	$display("\n--- %s: 0->{1,2}, 1->{2,3} (same cycle) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	//port0 multicast to {1,2}
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0110;  // 1,2
	port0_if.data_in   = 8'hA0;
	port0_if.valid_in  = 1;

	//port1 multicast to {2,3}
	port1_if.source_in = 4'b0001 << 1;
	port1_if.target_in = 4'b1100;  // 2,3
	port1_if.data_in   = 8'hA1;
	port1_if.valid_in  = 1;

	@(posedge clk);
	port0_if.valid_in = 0;
	port1_if.valid_in = 0;

	repeat (40) @(posedge clk);

	//port1: only from source 0
	check_packet_count(tname, 1, 1);
	check_packet_on_port(tname, 1, 0, 4'b0001, 4'b0110, 8'hA0);

	//port3: only from source 1
	check_packet_count(tname, 3, 1);
	check_packet_on_port(tname, 3, 0, 4'b0010, 4'b1100, 8'hA1);

	//port2: 2 packets (from 0 and 1) order independent
	check_packet_count(tname, 2, 2);

	for (i = 0; i < 4; i++) begin
	  src_cnt_overlap[i] = 0;
	end

	for (i = 0; i < observed_pkts[2].size(); i++) begin
	  pkt_iter = observed_pkts[2][i];
	  src_idx  = src_to_idx(pkt_iter.src);
	  if (src_idx >= 0 && src_idx < 4)
		src_cnt_overlap[src_idx]++;
	end

	if (src_cnt_overlap[0] != 1 ||
		src_cnt_overlap[1] != 1 ||
		src_cnt_overlap[2] != 0 ||
		src_cnt_overlap[3] != 0) begin
	  $error("%s: expected 1 pkt from src0 and 1 from src1 on port2", tname);
	  error_count++;
	end else begin
	  $display("%s: PASS (port2 saw exactly one from src0 and one from src1)", tname);
	end

	//test 12: reset during traffic we drive some traffic and then assert reset while valid is high,
	// then verify that new traffic after reset behaves cleanly.

	tname = "test 12";
	$display("\n--- %s: reset during traffic ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	// Start a small burst 0 -> 2
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0100;
	port0_if.data_in   = 8'h01;
	port0_if.valid_in  = 1;
	@(posedge clk);

	//second packet still "in flight"
	port0_if.data_in   = 8'h02;
	port0_if.valid_in  = 1;

	// Assert reset while traffic active
	rst_n = 0;
	clear_inputs();   //stop driving while in reset
	@(posedge clk);
	@(posedge clk);
	rst_n = 1;
	@(posedge clk);

	// Clear scoreboard after reset - we only care about post-reset behavior
	clear_observed();
	clear_inputs();
	@(posedge clk);

	//now send a known packet 0 -> 2 and verify it is delivered once
	port0_if.source_in = 4'b0001 << 0;
	port0_if.target_in = 4'b0100;
	port0_if.data_in   = 8'hAA;
	port0_if.valid_in  = 1;
	@(posedge clk);
	port0_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	check_packet_count(tname, 2, 1);
	check_packet_on_port(tname, 2, 0, 4'b0001, 4'b0100, 8'hAA);

	check_packet_count(tname, 0, 0);
	check_packet_count(tname, 1, 0);
	check_packet_count(tname, 3, 0);
	
	
	//test 13: illegal unicast where source == target (self-loopback)

	//expectation: drop -> no packet appears on any output.
	tname = "test 13";
	$display("\n--- %s: illegal unicast src==dst (drop) ---", tname);
	clear_inputs();
	clear_observed();
	@(posedge clk);

	// source port0, target also port0 (illegal single-dest loopback)
	port0_if.source_in = 4'b0001;   // src = port0
	port0_if.target_in = 4'b0001;   // dst = port0 (illegal for unicast)
	port0_if.data_in   = 8'hDE;
	port0_if.valid_in  = 1;
	@(posedge clk);
	port0_if.valid_in  = 0;

	repeat (20) @(posedge clk);

	// Expect drop: nothing on any port
	check_no_packets_on_port(tname, 0);
	check_no_packets_on_port(tname, 1);
	check_no_packets_on_port(tname, 2);
	check_no_packets_on_port(tname, 3);



	// Finish

	if (error_count == 0)
	  $display("\n@@@ BASIC QA: ALL TESTS PASSED @@@");
	else
	  $display("\n@@@ BASIC QA: %0d TEST(S) FAILED @@@", error_count);

	$finish;
  end

endmodule
