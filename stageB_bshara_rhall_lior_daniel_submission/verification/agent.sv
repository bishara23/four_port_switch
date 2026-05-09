
// agent.sv (Stage B)
// contains one sequencer, one driver, one monitor

class agent extends component_base;

  localparam int unsigned NUM_PORTS = 4;

  // sub-components
  sequencer seq;
  driver    drv;
  monitor   mon;

  // shared interface for this port (driver+monitor)
  virtual port_if vif;

  // monitor -> checker mailbox (one per OUTPUT port)
  mailbox #(packet) mon2chk;

  function new(string n, component_base p = null);
	super.new(n, p);

	// construct children
	seq = new("seq", this);
	drv = new("drv", this);
	mon = new("mon", this);

	vif     = null;
	mon2chk = new();

	// internal connectivity
	drv.set_sequencer(seq);
	mon.set_to_checker(mon2chk);
  endfunction

  // configure which DUT port interface this agent controls
  function void set_vif(virtual port_if vif_in);
	vif = vif_in;
	drv.set_vif(vif);
	mon.set_vif(vif);
  endfunction

  // configure which source-port index this agent represents (0..3)
  function void set_src_idx(int unsigned idx);
	if (idx >= NUM_PORTS)
	  $fatal(1, "%s: set_src_idx out of range idx=%0d", pathname(), idx);
	seq.set_src_idx(idx);
  endfunction

  function void set_num_packets(int unsigned n_pkts);
	seq.set_num_packets(n_pkts);
  endfunction

  // driver -> checker expected stream hookup
  function void set_expected_mbx(mailbox #(packet) mbx);
	drv.set_expected_mbx(mbx);
  endfunction

  // expose monitor mailbox so top test can wire it to checker.act_mbx[port]
  function mailbox #(packet) get_mon2chk();
	return mon2chk;
  endfunction

  function void set_verbose(bit en);
	drv.set_verbose(en);
	mon.set_verbose(en);
  endfunction

  // start internal activity
  task run();
	fork
	  seq.run();
	  drv.run();
	  mon.run();
	join_none
  endtask

endclass
