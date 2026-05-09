
//packet_data.sv
//stage B: packet model + constrained-random stimulus support


class packet;

  // local parameters (project is 4-ports
  localparam int unsigned NUM_PORTS = 4;
  localparam int unsigned DATA_W    = 8;


  //types / enums

  typedef enum int { PKT_SINGLE = 0, PKT_MULTICAST = 1, PKT_BROADCAST = 2 } pkt_type_e;

  //identity / debug

  string inst_name;

  int  tag_id;
  bit  tag_to_data_en = 0; // if 1, copy tag_id[DATA_W-1:0] into data after randomize/update


  //packet fields

  logic [NUM_PORTS-1:0] source;       // one-hot encoded source
  rand logic [NUM_PORTS-1:0] target;  // destination mask
  rand logic [DATA_W-1:0]     data;   // payload

  // Classification (derived)
  pkt_type_e pkt_type;

  // Static counter
  static int unsigned created_count = 0;

  //constructor

  function new(string inst_name = "pkt", int unsigned src_port_idx = 0);
	this.inst_name = inst_name;

	this.source   = '0;
	this.target   = '0;
	this.data     = '0;
	this.pkt_type = PKT_SINGLE;

	// one-hot encode source safely (avoids shift-width warnings)
	if (src_port_idx < NUM_PORTS) begin
	  this.source[src_port_idx] = 1'b1;
	end else begin
	  this.source[0] = 1'b1;
	  $warning("%s: src_port_idx=%0d out of range, defaulting source to port0",
			   inst_name, src_port_idx);
	end

	this.tag_id = created_count;
	created_count++;
  endfunction


  //helper: classify packet type from target
  //NOTE: target==0000 is illegal for stimulus by constraints.

  function automatic pkt_type_e calc_type(input logic [NUM_PORTS-1:0] tgt);
	int unsigned ones;
	ones = $countones(tgt);

	if (ones == NUM_PORTS)      return PKT_BROADCAST;
	else if (ones >= 2)         return PKT_MULTICAST;
	else                        return PKT_SINGLE; // ones==1; ones==0 shouldnt be generated
  endfunction

  function automatic int unsigned dest_count();
	return $countones(target);
  endfunction

  function void update_derived_fields();
	pkt_type = calc_type(target);
	if (tag_to_data_en) begin
	  data = tag_id[DATA_W-1:0];
	end
  endfunction


  // copy / clone helpers (reduce repetition in checker/scoreboard)

  function void copy_from(packet p);
	this.source        = p.source;
	this.target        = p.target;
	this.data          = p.data;
	this.pkt_type      = p.pkt_type;
	this.tag_id        = p.tag_id;
	this.tag_to_data_en= p.tag_to_data_en;
  endfunction

  function packet clone(string new_name = "");
	packet c;
	c = new((new_name == "") ? {this.inst_name, "_cl"} : new_name);
	c.copy_from(this);
	return c;
  endfunction


  // base legality constraints

  constraint c_legal {
	target != '0;
	$countones(target) inside {[1:NUM_PORTS]};

	//single: exactly 1 dest, must not be equal to source (covered by overlap rule)
	//multicast: 2..NUM_PORTS-1 dest, source must not be in destination set
	//broadcast: all ones, allow including source by definition
	if (target != {NUM_PORTS{1'b1}})
	  (source & target) == '0;
  }

  //ensure source is one-hot 
  constraint c_source_onehot {
	$countones(source) == 1;
  }

  function void post_randomize();
	update_derived_fields();
  endfunction

  //getters

  function string get_name();
	return inst_name;
  endfunction

  function pkt_type_e get_type();
	return calc_type(target); // compute-on-demand to avoid stale pkt_type
  endfunction


  //print helper
  //fmt: "bin" / "hex" / "dec"

  function void print(string prefix = "", string fmt = "hex");
	string tstr;
	pkt_type_e t;

	t = get_type();
	case (t)
	  PKT_SINGLE:    tstr = "SINGLE";
	  PKT_MULTICAST: tstr = "MULTICAST";
	  PKT_BROADCAST: tstr = "BROADCAST";
	  default:       tstr = "UNKNOWN";
	endcase

	if (fmt == "bin") begin
	  $display("%s%s tag=%0d type=%s src=%b tgt=%b data=%b",
			   prefix, inst_name, tag_id, tstr, source, target, data);
	end
	else if (fmt == "dec") begin
	  $display("%s%s tag=%0d type=%s src=%0d tgt=%0d data=%0d",
			   prefix, inst_name, tag_id, tstr, source, target, data);
	end
	else begin
	  $display("%s%s tag=%0d type=%s src=0x%0h tgt=0x%0h data=0x%0h",
			   prefix, inst_name, tag_id, tstr, source, target, data);
	end
  endfunction

endclass

//derived packet classes (spec-style)


class packet_single extends packet;
  constraint c_single { $countones(target) == 1; }
  function new(string inst_name = "pkt_single", int unsigned src_port_idx = 0);
	super.new(inst_name, src_port_idx);
  endfunction
endclass

class packet_multicast extends packet;
  constraint c_multi { $countones(target) inside {[2:NUM_PORTS-1]}; }
  function new(string inst_name = "pkt_multicast", int unsigned src_port_idx = 0);
	super.new(inst_name, src_port_idx);
  endfunction
endclass

class packet_broadcast extends packet;
  constraint c_bcast { target == {NUM_PORTS{1'b1}}; }
  function new(string inst_name = "pkt_broadcast", int unsigned src_port_idx = 0);
	super.new(inst_name, src_port_idx);
  endfunction
endclass
