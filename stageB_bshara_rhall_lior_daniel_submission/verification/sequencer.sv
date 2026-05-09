
// sequencer.sv
// Stage B: Sequencer (packet producer)
//select packet types pseudo-randomly
// construct and randomize appropriately-typed packet objects
//supply packets to the driver upon request


class sequencer extends component_base;

  
  localparam int unsigned NUM_PORTS = 4;
  localparam int unsigned DATA_MAX  = 255;

  int unsigned src_idx;
  int unsigned num_packets = 100;
  
  // ---------------------------------
  // Negative testing knob (default OFF)
  // If illegal_pct > 0, create_packet() will occasionally generate illegal targets.
  // ---------------------------------
  int unsigned illegal_pct = 0; // 0..100

  // driver pulls packets through this mailbox (blocking get)
  mailbox #(packet) to_driver;

  int unsigned seq_count = 0;

  function new(string n, component_base p = null);
	super.new(n, p);
	src_idx   = 0;
	to_driver = new();
  endfunction

  function void set_src_idx(int unsigned idx);
	src_idx = idx;
  endfunction

  function void set_num_packets(int unsigned n_pkts);
	num_packets = n_pkts;
  endfunction

  // called by the driver (or agent/VC) to fetch the next packet
  task get_next(output packet pkt);
	to_driver.get(pkt);
  endtask

  // main generation loop: produce N packets and enqueue them for the driver
  task run();
	packet pkt;
	packet::pkt_type_e tsel;
	int d1;
	int d2;
	// ---------------------------------------------------
	//directed "illegal / edge" mini-suite (per VC/source)


	// (1) target = 0  => expect DROP (no outputs)
	pkt = new($sformatf("ILLEGAL_TGT0_s%0d", src_idx), src_idx);
	pkt.target = '0;
	pkt.data   = 8'hE0 + src_idx[7:0];
	pkt.update_derived_fields();
	to_driver.put(pkt);

	// (2) unicast to self => expect DROP (no outputs)
	pkt = new($sformatf("ILLEGAL_UC_SELF_s%0d", src_idx), src_idx);
	pkt.target = (4'b0001 << src_idx);
	pkt.data   = 8'hF0 + src_idx[7:0];
	pkt.update_derived_fields();
	to_driver.put(pkt);

	// (3) multicast that includes self => expect delivery to "others only"
	// choose two other ports deterministically
	d1 = (src_idx + 1) % NUM_PORTS;
	d2 = (src_idx + 2) % NUM_PORTS;
	pkt = new($sformatf("ILLEGAL_MC_SELF_s%0d", src_idx), src_idx);
	pkt.target = (4'b0001 << src_idx) | (4'b0001 << d1) | (4'b0001 << d2);
	pkt.data   = 8'hA0 + src_idx[7:0];
	pkt.update_derived_fields();
	to_driver.put(pkt);

	repeat (num_packets) begin
	  tsel = choose_type();
	  pkt  = create_packet(tsel);

	  pkt.print({pathname(), ": "});
	  to_driver.put(pkt);
	end
  endtask

  // choose packet type (pseudo-random distribution)
  function packet::pkt_type_e choose_type();
	int r;
	r = $urandom_range(0, 99);

	if (r < 50)        return packet::PKT_SINGLE;
	else if (r < 85)   return packet::PKT_MULTICAST;
	else               return packet::PKT_BROADCAST;
  endfunction

  // create + randomize packet matching chosen type
  // this satisfies the spec’s “construct and randomize” requirement.
  function packet create_packet(packet::pkt_type_e tsel);
	packet pkt;
	bit ok;

	pkt = new($sformatf("pkt_%0d", seq_count), src_idx);
	seq_count++;

	// randomize data + target according to selected type.
	// NOTE: constraints use declarative syntax; randomize() returns 1 on success, 0 on failure. 
	unique case (tsel)

	  packet::PKT_SINGLE: begin
		ok = pkt.randomize() with {
		  // exactly 1 destination bit set
		  $countones(target) == 1;
		  // destination must not equal source (no self-send)
		  (target & source) == '0;
		  data inside {[0:DATA_MAX]};
		};
	  end

	  packet::PKT_MULTICAST: begin
		ok = pkt.randomize() with {
		  // 2..3 destinations
		  $countones(target) inside {[2:NUM_PORTS-1]};
		  // source must not appear in destination set
		  (target & source) == '0;
		  data inside {[0:DATA_MAX]};
		};
	  end

	  packet::PKT_BROADCAST: begin
		ok = pkt.randomize() with {
		  // all ports
		  target == {NUM_PORTS{1'b1}};
		  data inside {[0:DATA_MAX]};
		};
	  end

	  default: begin
		ok = pkt.randomize() with {
		  $countones(target) == 1;
		  (target & source) == '0;
		  data inside {[0:DATA_MAX]};
		};
	  end

	endcase

	if (!ok) begin
	  $fatal(1, "%s: packet randomize FAILED (type=%0d src=0x%0h)", pathname(), tsel, pkt.source);
	end

	// post_randomize() runs automatically and should set pkt_type / tag propagation (if enabled)
	return pkt;
  endfunction

endclass
