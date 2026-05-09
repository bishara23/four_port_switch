
// packet_vc.sv (Stage B)

//launches parallel activity (agent starts seq/driver/monitor)

class packet_vc extends component_base;

  localparam int unsigned NUM_PORTS = 4;

  agent           ag;
  virtual port_if  vif;
  int unsigned     src_idx;

  function new(string n, component_base p = null);
	super.new(n, p);
	ag      = new("agent", this);
	vif     = null;
	src_idx = 0;
  endfunction

  function void configure(virtual port_if vif_in, int unsigned src_idx_in);
	if (src_idx_in >= NUM_PORTS)
	  $fatal(1, "%s: configure invalid src_idx=%0d", pathname(), src_idx_in);

	vif     = vif_in;
	src_idx = src_idx_in;

	ag.set_vif(vif);
	ag.set_src_idx(src_idx);
  endfunction

  function void set_num_packets(int unsigned n_pkts);
	ag.set_num_packets(n_pkts);
  endfunction

  // expected mailbox hookup (shared across all VCs in full switch_test)
  function void set_expected_mbx(mailbox #(packet) mbx);
	ag.set_expected_mbx(mbx);
  endfunction

  // actual mailbox for this output port (to be wired into checker.act_mbx[port])
  function mailbox #(packet) get_mon2chk();
	return ag.get_mon2chk();
  endfunction

  function void set_verbose(bit en);
	ag.set_verbose(en);
  endfunction

  task run(int unsigned n_pkts = 0);
	if (vif == null) $fatal(1, "%s: Packet_VC has null vif", pathname());
	if (n_pkts != 0) set_num_packets(n_pkts);
	ag.run();
  endtask

endclass
