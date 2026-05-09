set_fml_appmode FPV

set top formal_top

analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/port_if_formal.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/fifo_sync.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/packet_parser.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_port.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_4port.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/formal_top_illegal.sv"

#½ illegal-handling formal only
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_4port_formal_illegal_sva.sv"

elaborate $top -sva

create_clock clk -period 100
create_reset rst_n -sense low

set assert_props [get_props -type assert]
check_fv -block
report_fv $assert_props -list

