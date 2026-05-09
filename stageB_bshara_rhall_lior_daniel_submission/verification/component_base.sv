
//component_base.sv
//stage B: base class for the verification component hierarchy

//provide component naming + hierarchy management (parent pointer) ,provide a fully-qualified hierarchical path (top.vc0.agent.drv),provide a minimal print method

class component_base;

  //component instance name and parent pointer
  string         name;
  component_base parent;

  //constructor: store name and parent
  function new(string name, component_base parent = null);
	//allow empty names but keep something printable
	if (name.len() == 0) this.name = "<unnamed>";
	else                 this.name = name;

	this.parent = parent;
  endfunction

  //return a fully-qualified hierarchical pathname: root.child.grandchild...
  virtual function string pathname();
	if (parent == null) return name;
	else                return {parent.pathname(), ".", name};
  endfunction

  //minimal print method (can be overridden by derived classes if needed)
  virtual function void print();
	$display("Component: %s", pathname());
  endfunction

endclass
