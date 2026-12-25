read_db post_cts.odb
 read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
 read_sdc riscv_timing.sdc 
 set_placement_padding -global -left 1 -right 1
 
  set_propagated_clock [all_clocks]
 set_clock_uncertainty  -setup 20 [get_clocks clk]
 set_clock_uncertainty -hold 2 [get_clocks clk]
 set_wire_rc -signal -resistance 0.005 -capacitance 0.1 
 set_wire_rc -clock  -resistance 0.005 -capacitance 0.1
 
 set_routing_layers -signal MINT1-MINT5 -clock MINT1-MINT5 
 
 global_route -congestion_iterations 50 -verbose
 estimate_parasitics -global_routing
 repair_design
 
 repair_timing -setup -verbose
 repair_timing -hold -verbose
 
global_route –start_incremental
detailed_placement
global_route –end_incremental
check_placement -verbose
 
 write_db post_gRoute.odb
 #-bottom_routing_layer MINT1 -top_routing_layer MINT5 
 
 
 detailed_route -output_drc route_drc.rpt
 check_antennas
 estimate_parasitics -global_routing 
 report_checks -path_delay max
  report_checks -path_delay max > post_routing_setup_check.txt
 report_checks -path_delay min
 report_checks -path_delay min > post_routing_hold_check.txt
report_design_area
report_design_area > post_route_area_report.txt
report_clock_skew
report_clock_skew > post_routing_skew.txt
report_worst_slack -min -digits 3
report_worst_slack -min -digits 3 > post_routing_slack_min.txt
report_worst_slack -max -digits 3
report_worst_slack -max -digits 3 > post_routing_slacks_max.txt
write_db final.odb
write_def riscv_pdn/final_routing.def
 
 

