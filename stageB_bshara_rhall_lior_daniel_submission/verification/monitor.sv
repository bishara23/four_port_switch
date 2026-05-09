
// monitor.sv (Stage B)

class monitor extends component_base;

  virtual port_if vif;

  mailbox #(packet) to_checker;	//mail to checker

  bit verbose = 1;		//for prints

  function new(string n, component_base p = null);
	super.new(n, p);
	vif        = null;
	to_checker = null;
  endfunction

  function void set_vif(virtual port_if vif_in);
	vif = vif_in;
  endfunction

  function void set_to_checker(mailbox #(packet) mbx);
	to_checker = mbx;
  endfunction

  function void set_verbose(bit en);
	verbose = en;
  endfunction

  function automatic packet clone_pkt(packet p, string nm);
	packet c;
	c = new(nm);
	c.source   = p.source;
	c.target   = p.target;
	c.data     = p.data;
	c.pkt_type = p.pkt_type;
	return c;
  endfunction

  task run();
	packet pkt;

	if (vif == null)
	  $fatal(1, "%s: monitor has null vif (did you call set_vif?)", pathname());

	forever begin
	  // wait for reset deasserted (handles reset at time 0 and later re-assertions)
	  @(posedge vif.clk);
	  wait (vif.rst_n === 1'b1);

	  // monitor until reset asserts again
	  while (vif.rst_n === 1'b1) begin
		pkt = null;

		fork
		  begin : COLLECT_T
			vif.collect_packet(pkt); // blocks until valid_out
		  end
		  begin : RESET_ABORT_T
			@(negedge vif.rst_n);
		  end
		join_any
		disable fork;

		if (vif.rst_n !== 1'b1)
		  break;

		if (pkt == null)
		  continue;

		pkt.pkt_type = pkt.calc_type(pkt.target);

		// sanity checks --------------------------------------
		if ($isunknown(pkt.source) || $isunknown(pkt.target) || $isunknown(pkt.data)) begin
		  $error("%s: MON saw X/unknown fields src=%b tgt=%b data=%b",
				 pathname(), pkt.source, pkt.target, pkt.data);
		end

		// source must be one-hot 
		if (!$onehot(pkt.source)) begin
		  $error("%s: MON saw non-onehot source=%b", pathname(), pkt.source);
		end

		// output packets should not have target==0
		if (pkt.target == '0) begin
		  $error("%s: MON saw target==0 on output (unexpected drop/leak)", pathname());
		end

		if (verbose)
		  pkt.print({pathname(), ": MON observed "}, "hex");

		if (to_checker != null)
		  to_checker.put(clone_pkt(pkt, {pkt.get_name(), "_mon"}));
	  end
	end
  endtask

endclass
