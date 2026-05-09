
// driver.sv (Stage B)


class driver extends component_base;

  virtual port_if vif;
  sequencer        seq;
  bit              verbose = 1;

  // optional expected stream to checker
  mailbox #(packet) exp_to_checker;

  function new(string n, component_base p = null);
	super.new(n, p);
	vif            = null;
	seq            = null;
	exp_to_checker = null;
  endfunction

  function void set_vif(virtual port_if vif_in);
	vif = vif_in;
  endfunction

  function void set_sequencer(sequencer seq_in);
	seq = seq_in;
  endfunction

  function void set_expected_mbx(mailbox #(packet) mbx);
	exp_to_checker = mbx;
  endfunction

  function void set_verbose(bit en);
	verbose = en;
  endfunction

  // Local helper: clone packet to avoid aliasing surprises
  function automatic packet clone_pkt(packet p_in, string nm);
	packet c;
	c = new(nm);
	c.source   = p_in.source;
	c.target   = p_in.target;
	c.data     = p_in.data;
	c.pkt_type = p_in.pkt_type;
	return c;
  endfunction

  task run();
	packet pkt;
	packet exp_pkt;

	if (vif == null) $fatal(1, "%s: driver has null vif", pathname());
	if (seq == null) $fatal(1, "%s: driver has null sequencer", pathname());

	// wait till reset deassertion at time 0
	@(posedge vif.clk);
	wait (vif.rst_n === 1'b1);

	forever begin
	  // if reset asserted at any time, pause starting new transactions
	  if (vif.rst_n !== 1'b1) begin
		@(posedge vif.clk);
		wait (vif.rst_n === 1'b1);
	  end

	  // fetch next transaction 
	  seq.get_next(pkt);

	  // if reset happened while we were blocked, wait until it’s released
	  while (vif.rst_n !== 1'b1) @(posedge vif.clk);

	  // ensure pkt_type is consistent
	  pkt.pkt_type = pkt.calc_type(pkt.target);

	  if (verbose) pkt.print({pathname(), ": DRV sending "}, "hex");

	  // drive into DUT 
	  vif.drive_packet(pkt);

	  // optional expected publish (guard: do not publish during reset)
	  if ((exp_to_checker != null) && (vif.rst_n === 1'b1)) begin
		exp_pkt = clone_pkt(pkt, {pkt.get_name(), "_expdrv"});
		exp_to_checker.put(exp_pkt);
	  end
	end
  endtask

endclass
