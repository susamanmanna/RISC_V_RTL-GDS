 read_lef NanGate_15nm_OCL.tech.lef
 read_lef NanGate_15nm_OCL.macro.lef


read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
 
  
read_db final_filled.odb
read_sdc riscv_timing.sdc

#filler_placement "FILL_X16 FILL_X8 FILL_X4 FILL_X2 FILL_X1"
#read_db final_filled.odb

#write_db riscv_pdn/final_filled.def
#check_placement -verbose
 set_propagated_clock [all_clocks]
 set_clock_uncertainty  -setup 20 [get_clocks clk]
 set_clock_uncertainty -hold 2 [get_clocks clk]
 set_wire_rc -signal -resistance 0.005 -capacitance 0.1 
 set_wire_rc -clock  -resistance 0.005 -capacitance 0.1
 report_checks -path_delay max -format full_clock_expanded -fields {slew cap fanout input_pin net} 
 
 report_checks -path_delay max
  report_checks -path_delay max > final_setup_check.txt
 report_checks -path_delay min
 report_checks -path_delay min > final_hold_check.txt
report_design_area
report_design_area > final_area_report.txt
report_clock_skew
report_clock_skew > final_skew.txt
report_worst_slack -min -digits 3
report_worst_slack -min -digits 3 > final_slack_min.txt
report_worst_slack -max -digits 3
report_worst_slack -max -digits 3 > final_slacks_max.txt
#report_checks -unconstrained
#report_checks -through [get_cells MA] 
#report_checks -path_delay max
report_check_types -max_slew -max_capacitance -max_fanout -violators -digits 3
report_check_types -max_slew -max_capacitance -max_fanout -violators -digits 3 > final_slew_capacitance.txt
report_power 
report_power > final_power.txt

write_verilog final_netlist.v
