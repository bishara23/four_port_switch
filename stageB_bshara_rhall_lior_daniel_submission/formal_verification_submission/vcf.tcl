set_fml_appmode FPV 
   
## Application Variable & Formal Variable  
   
## Design Import  
set top formal_top
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/port_if_formal.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/fifo_sync.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/packet_parser.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_port.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_4port.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/formal_top.sv"
analyze -format sverilog -vcs "/project/verif/users/bshararhall/ws/4port_switch/switch_4port_formal_sva.sv"

elaborate $top  -sva 
   
## Create Clock/Reset/Constant  
create_clock clk -period 100 
create_reset rst_n -sense low 
   
## Proof Setup  
## Proof Setup / Run (FPV)
set assert_props [get_props -type assert]
check_fv -block
report_fv $assert_props -list
   
