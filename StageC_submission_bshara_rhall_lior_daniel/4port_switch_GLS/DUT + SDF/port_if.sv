// port_if.sv
// Dual-view interface:
// - SYNTHESIS defined  -> signal-only stub (no classes/tasks)
// - SYNTHESIS not set  -> full BFM for verification (imports + tasks)

`ifdef SYNTHESIS

interface port_if (input bit clk, input bit rst_n);
  logic        valid_in;
  logic [3:0]  source_in;
  logic [3:0]  target_in;
  logic [7:0]  data_in;

  logic        valid_out;
  logic [3:0]  source_out;
  logic [3:0]  target_out;
  logic [7:0]  data_out;
endinterface

`else

interface port_if (input bit clk, input bit rst_n);

  import packet_pkg::*;

  logic        valid_in;
  logic [3:0]  source_in;
  logic [3:0]  target_in;
  logic [7:0]  data_in;

  logic        valid_out;
  logic [3:0]  source_out;
  logic [3:0]  target_out;
  logic [7:0]  data_out;

  task drive_packet(input packet p);
	  `ifdef GLS
		  // GLS-safe: drive on negedge so DUT samples cleanly at posedge
		  @(negedge clk);
		  valid_in   <= 1;
		  source_in  <= p.source;
		  target_in  <= p.target;
		  data_in    <= p.data;

		  // keep valid asserted through the next posedge decision
		  @(negedge clk);
		  valid_in   <= 0;
	  `else
		  // Stage-B RTL style
		  @(posedge clk);
		  valid_in   <= 1;
		  source_in  <= p.source;
		  target_in  <= p.target;
		  data_in    <= p.data;
		  @(posedge clk);
		  valid_in   <= 0;
	  `endif
		endtask


		task collect_packet(output packet p);
			`ifdef GLS
			  forever begin
				@(negedge clk);
				if (rst_n !== 1'b1) continue;
				if (valid_out === 1'b1) begin
				  p = new("monitored");
				  p.source = source_out;
				  p.target = target_out;
				  p.data   = data_out;
				  return;
				end
			  end
			`else
			  @(posedge clk iff valid_out);
			  p = new("monitored");
			  p.source = source_out;
			  p.target = target_out;
			  p.data   = data_out;
			`endif
			endtask


endinterface

`endif
