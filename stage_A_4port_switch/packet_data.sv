

typedef enum { PKT_SINGLE, PKT_MULTI, PKT_BCAST } packet_type_e;

class packet;

  string        name;
  bit [3:0]     source;    // one-hot source port
  bit [3:0]     target;    // mask of destination ports
  bit [7:0]     data;      // data of the packet
  packet_type_e pkt_type;	//type of it

  function new(string name = "pkt", int src_idx = -1);
	this.name = name;

	// default values
	source   = 4'b0000;
	target   = 4'b0000;
	data     = 8'h00;
	pkt_type = PKT_SINGLE;

	// convert numeric source index to one-hot
	if (src_idx >= 0 && src_idx < 4)
	  source = 4'b0001 << src_idx;
  endfunction

endclass
