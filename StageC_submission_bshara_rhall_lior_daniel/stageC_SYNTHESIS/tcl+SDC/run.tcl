###########################################################
#####  Stage C Synthesis Script with clock gating
#####  Design: Four-Port Packet Switch (switch_4port) 
###########################################################

#------------------------
#user-configurable vars

set_host_options -max_cores 4

# Tech / libs
set TECH_FILE "/tech/synopsys/lib/SAED32_EDK/tech/milkyway/saed32nm_1p9m_mw.tf"
set TLU_CMAX      "/tech/synopsys/lib/SAED32_EDK/tech/star_rcxt/saed32nm_1p9m_Cmax.tluplus"
set TLU_CMIN      "/tech/synopsys/lib/SAED32_EDK/tech/star_rcxt/saed32nm_1p9m_Cmin.tluplus"

set REF_LIBS [list \
  "/tech/synopsys/lib/SAED32_EDK/lib/stdcell_hvt/ndm/saed32hvt_c.ndm" \
  "/tech/synopsys/lib/SAED32_EDK/lib/stdcell_lvt/ndm/saed32lvt_c.ndm" \
  "/tech/synopsys/lib/SAED32_EDK/lib/stdcell_rvt/ndm/saed32rvt_c.ndm" \
]

# Top
set TOP            "switch_4port_synth_top"

# constraints
set SDC_FILE       "./switch_4port.sdc"

# RTL files
set RTL_FILES [list \
  "./packet_parser.sv" \
  "./fifo_sync.sv" \
  "./switch_port.sv" \
  "./switch_4port.sv" \
  "./switch_4port_synth_top.sv" \
]

# output organization
set OUT_ROOT       "./stageC_out"
file mkdir $OUT_ROOT

# clock-gating mode:
# CG_MODE=1  -> clock gating ON
# CG_MODE=0  -> clock gating OFF
#in this file we set it on as seen below
set CG_MODE 1
if {[info exists ::env(CG_MODE)]} { set CG_MODE $::env(CG_MODE) }

set RUN_TAG [expr {$CG_MODE ? "cg_on" : "cg_off"}]
set OUT_DIR "$OUT_ROOT/$RUN_TAG"
file mkdir $OUT_DIR

# Reports dir (bitcoin-style)
set RPT_ROOT "$OUT_DIR/reports"
file mkdir $RPT_ROOT

puts "============================================================"
puts " Stage C run: TOP=$TOP   CG_MODE=$CG_MODE   OUT_DIR=$OUT_DIR"
puts "============================================================"

#------------------------
# helpers 


# we used 'redirect -file' that ensures report files are not empty.
proc snps_report_to_file {outfile script_body} {
  if {[catch {
    redirect -file $outfile $script_body
  } err]} {
    # If redirect fails for any reason, write the error so you see it in the report file.
    set fh [open $outfile "w"]
    puts $fh "ERROR generating report: $outfile"
    puts $fh $err
    close $fh
    return 0
  }
  return 1
}

proc collect_reports {stage_tag} {
  global RPT_ROOT

  set dir "$RPT_ROOT/$stage_tag"
  file mkdir $dir

  # non-scenario-specific summaries
  snps_report_to_file "$dir/report_design.rpt"       { report_design }
  snps_report_to_file "$dir/report_qor.rpt"          { report_qor }
  snps_report_to_file "$dir/report_area.rpt"         { report_area }
  snps_report_to_file "$dir/report_utilization.rpt"  { report_utilization }
  catch { snps_report_to_file "$dir/report_power.rpt" { report_power } } _

  # clock-gating reports (added)
  catch { snps_report_to_file "$dir/report_clock_gating.rpt" { report_clock_gating } } _
  catch { snps_report_to_file "$dir/report_clock_gating_efficiency.rpt" { report_clock_gating_efficiency } } _

  # per-scenario timing (setup/hold)
  # setup: -delay_type max (max paths)
  # hold : -delay_type min (min paths)
  if {![catch {set scs [get_scenarios *]}]} {
    foreach sc $scs {
      catch {current_scenario $sc} _
      set sc_name [get_object_name $sc]
      set sc_name [string map {" " "_" "/" "_" ":" "_"} $sc_name]

      snps_report_to_file "$dir/report_timing_setup_${sc_name}.rpt" \
        { report_timing -delay_type max -max_paths 10 }

      snps_report_to_file "$dir/report_timing_hold_${sc_name}.rpt" \
        { report_timing -delay_type min -max_paths 10 }
    }
  } else {
    # at least one timing report if get_scenarios isn't supported
    snps_report_to_file "$dir/report_timing.rpt" { report_timing -max_paths 10 }
  }
}

# -------------------------------
# Create/open design lib

set DLIB "$OUT_DIR/switch_${RUN_TAG}.dlib"

# overwrite cleanly (avoid create_lib LIB-009 "already exists")
if {[file exists $DLIB]} {
  puts "INFO: Removing existing library: $DLIB"
  file delete -force $DLIB
}

create_lib -technology $TECH_FILE -ref_libs $REF_LIBS $DLIB
open_lib $DLIB

# Save ref lib report
redirect -file "$OUT_DIR/report_ref_libs.rpt" { report_ref_libs }

read_parasitic_tech -tlu $TLU_CMAX -name Cmax
read_parasitic_tech -tlu $TLU_CMIN -name Cmin
save_lib

#--------------------------------------
# read + elaborate RTL

analyze -format sverilog $RTL_FILES
elaborate $TOP
set_top_module $TOP

# keep hierarchy stable (like FIFO script)
set_app_options -name compile.flow.autoungroup -value false

# save elaborated checkpoint
save_block -as "${TOP}/elaborate"

# ---------------------------------------------------
# MCMM setup (Fast/Slow)

remove_corners   -all
remove_modes     -all
remove_scenarios -all

create_corner Fast
create_corner Slow

# note: You intentionally mapped Cmin->Fast and Cmax->Slow (keep as-is to match your flow)
set_parasitics_parameters -early_spec Cmin -late_spec Cmin -corners {Fast}
set_parasitics_parameters -early_spec Cmax -late_spec Cmax -corners {Slow}

create_mode FUNC
current_mode FUNC

create_scenario -mode FUNC -corner Fast -name FUNC_Fast
create_scenario -mode FUNC -corner Slow -name FUNC_Slow

# -----------------------------
# Constraints (SDC)

current_scenario FUNC_Fast
source $SDC_FILE

current_scenario FUNC_Slow
source $SDC_FILE

# -----------------------
# Floorplan 

set_auto_floorplan_constraints -core_utilization 0.7 -side_ratio {1 1} -core_offset 2

# ---------------------------------------
# Clock gating control 

proc try_set_app_option {name value} {
  if {[catch {set_app_options -name $name -value $value} err]} {
    puts "INFO: option not supported or name differs: $name  ($err)"
    return 0
  }
  puts "INFO: set_app_options $name = $value"
  return 1
}

if {$CG_MODE} {
  puts "INFO: Tagging reset port for Clock Gating awareness"
  # ensure the port name 'rst_n' matches your SDC/RTL exactly
  catch { set_attribute [get_ports rst_n] clock_gating_control true } _

  # helps with enable propagation (tool/version dependent)
  catch { set_app_options -name time.clock_gating_propagate_enable -value true } _
}

if {$CG_MODE} {
  puts "INFO: Clock gating requested: ON"
  try_set_app_option "compile.clock_gating.enable" true
  try_set_app_option "compile.clock_gating.insert" true
  try_set_app_option "compile.power.clock_gating" true
} else {
  puts "INFO: Clock gating requested: OFF"
  try_set_app_option "compile.clock_gating.enable" false
  try_set_app_option "compile.clock_gating.insert" false
  try_set_app_option "compile.power.clock_gating" false
}

# ------------------------------------
# reports after elaborate 

collect_reports "00_elaborate"

# ------------------------------------------------------------------------
# Compile (logic -> final) 

set t_start [clock seconds]

# sanity check pass (doesn't change the design, but catches issues early)
catch {compile_fusion -check_only} _
save_block -as "${TOP}/check_only"
collect_reports "01_check_only"

compile_fusion -to logic_opto
save_block -as "${TOP}/logic_opto"
collect_reports "02_logic_opto"

compile_fusion -to final_opto
save_block -as "${TOP}/final_opto"
collect_reports "03_final_opto"

set t_end [clock seconds]
set runtime_sec [expr {$t_end - $t_start}]
set fh [open "$OUT_DIR/runtime_seconds.txt" "w"]
puts $fh $runtime_sec
close $fh

# -----------------------
# fix SDF/VCS name compatibility (remove brackets, dots...)


define_name_rules NO_BRACKETS \
  -allowed "A-Za-z0-9_" \
  -first_restricted "_" \
  -replacement_char "_"

change_names -rules NO_BRACKETS -hierarchy

# -----------------------
# write out netlist + SDF (for GLS)

write_verilog -hierarchy all "$OUT_DIR/${TOP}_${RUN_TAG}_gate.v"
write_sdf "$OUT_DIR/${TOP}_${RUN_TAG}.sdf"

# save design library
save_lib

puts "DONE. Outputs in: $OUT_DIR"
puts "Gate netlist: $OUT_DIR/${TOP}_${RUN_TAG}_gate.v"
puts "SDF:         $OUT_DIR/${TOP}_${RUN_TAG}.sdf"
puts "Reports:      $RPT_ROOT (per stage)"