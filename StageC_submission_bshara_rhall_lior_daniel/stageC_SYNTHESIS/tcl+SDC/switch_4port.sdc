################################################################################
# Four-Port Switch - SDC
################################################################################

# SDC VERSION (optional)
set sdc_version 2.0

# -----------------------
# CLOCKS
# -----------------------
# Example: 1000MHz => period 1ns, 100MHz => period 10ns
# Set the period to match your synthesis target.
set CLK_PERIOD 10.0
create_clock -name clk -period $CLK_PERIOD [get_ports clk]

# (Optional) add some clock uncertainty (if your flow expects it)
# set_clock_uncertainty -setup 0.20 [get_clocks clk]
# set_clock_uncertainty -hold  0.10 [get_clocks clk]

# -----------------------
# INPUT / OUTPUT DELAYS
# -----------------------
# These model external timing relative to clk:
# - set_input_delay: when inputs become valid after a clock edge
# - set_output_delay: when outputs must be valid at the receiver relative to a clock edge
set IO_DELAY 0.1

# All inputs except clk/rst_n (covers interface signals too, even if they are flattened)
set IN_PORTS  [remove_from_collection [all_inputs]  [get_ports {clk rst_n}]]
set OUT_PORTS [all_outputs]

set_input_delay  $IO_DELAY -clock clk $IN_PORTS
set_output_delay $IO_DELAY -clock clk $OUT_PORTS

# -----------------------
# FALSE PATHS / EXCEPTIONS
# -----------------------
# Typically we do not time reset.
set_false_path -from [get_ports rst_n]

################################################################################
# End of SDC
################################################################################

