# mbff_try.tcl - OpenROAD's cluster_flops on a placed design with the 2/4-bit flop stubs:
#   openroad -exit mbff_try.tcl   with the environment
#   RUN       a LibreLane run directory (its resolved.sdc)
#   DEF       the placed design, odb2def.tcl's output from the run's global-placement ODB
#   STUB      the directory of sg13cmos5l7t_mbff_stub.lib / .lef (mbff_stub.py)
#   PDKLIB    .../libs.ref/sg13cmos5l7t
#   TRAY_WEIGHT (32), CLOCK_POWER_WEIGHT (0), TIMING_WEIGHT (0.1); CLUSTER 0 = the baseline (no clustering)
#   OUT       where the DEF and the reports go
set run $::env(RUN)
set stub $::env(STUB)
set pdklib $::env(PDKLIB)
set out $::env(OUT)
set tray_weight [expr {[info exists ::env(TRAY_WEIGHT)] ? $::env(TRAY_WEIGHT) : 32.0}]
set cpw [expr {[info exists ::env(CLOCK_POWER_WEIGHT)] ? $::env(CLOCK_POWER_WEIGHT) : 0.0}]
set tw [expr {[info exists ::env(TIMING_WEIGHT)] ? $::env(TIMING_WEIGHT) : 0.1}]
set cluster [expr {[info exists ::env(CLUSTER)] ? $::env(CLUSTER) : 1}]
file mkdir $out

# the placed design as a DEF (odb2def.tcl writes it from the run's global-placement ODB: the ODB
# carries the library, a DEF lets the stubs be read as a library beside it)
set def $::env(DEF)
set sdc [lindex [glob $run/*-openroad-detailedrouting/resolved.sdc] 0]

read_lef $pdklib/lef/sg13cmos5l_tech.lef
read_lef $pdklib/lef/sg13cmos5l7t.lef
read_lef $stub/sg13cmos5l7t_mbff_stub.lef
read_liberty $stub/sg13cmos5l7t_nom_typ_1p20V_25C_mbff.lib    ;# the library's typ liberty with leakage on the flops + the stubs
read_def $def
read_sdc $sdc

proc flop_census {} {
  set n [dict create]
  foreach inst [[ord::get_db_block] getInsts] {
    set m [[$inst getMaster] getName]
    if {[string match "*df*" $m]} { dict incr n $m }
  }
  dict for {m c} $n { puts "  $c x $m" }
}
puts "=== before"
report_design_area
flop_census
set_wire_rc -signal -layer Metal2
set_wire_rc -clock -layer Metal2
estimate_parasitics -placement
puts "setup slack [format %.3f [sta::worst_slack -max]] hold slack [format %.3f [sta::worst_slack -min]]"

if {$cluster} {
  puts "=== cluster_flops -tray_weight $tray_weight -timing_weight $tw -clock_power_weight $cpw"
  cluster_flops -tray_weight $tray_weight -timing_weight $tw -max_split_size -1 -clock_power_weight $cpw
  puts "=== after clustering"
  report_design_area
  flop_census
}
detailed_placement
check_placement -verbose
puts "=== after detailed placement"
report_design_area
estimate_parasitics -placement
puts "setup slack [format %.3f [sta::worst_slack -max]] hold slack [format %.3f [sta::worst_slack -min]]"
set_routing_layers -signal Metal1-Metal3 -clock Metal1-Metal3
global_route -congestion_iterations 30 -allow_congestion -verbose
write_def $out/result.def
puts "=== done"
