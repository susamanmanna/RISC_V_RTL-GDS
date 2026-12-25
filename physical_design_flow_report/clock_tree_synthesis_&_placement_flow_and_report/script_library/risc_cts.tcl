read_db post_place.odb
read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
read_sdc riscv_timing.sdc
set_placement_padding -global -left 1 -right 1
set_wire_rc -signal -resistance 0.005 -capacitance 0.1
 set_wire_rc -clock  -resistance 0.005 -capacitance 0.1
 
 estimate_parasitics -placement
 repair_design
 
 report_checks -path_delay max
 
 clock_tree_synthesis -root_buf BUF_X4 -buf_list {BUF_X4 BUF_X8} -sink_clustering_enable  -balance_levels -dont_use_dummy_load
 set_propagated_clock [all_clocks]
 set_clock_uncertainty  -setup 20 [get_clocks clk]
  set_clock_uncertainty  -hold 2 [get_clocks clk]
 estimate_parasitics -placement
 repair_timing -setup  -verbose
  repair_timing -setup  -verbose
 repair_timing -hold   -verbose
 detailed_placement 
 check_placement -verbose
  estimate_parasitics -placement
 report_checks -path_delay max
  report_checks -path_delay max > post_cts_setup_check.txt
 report_checks -path_delay min
 report_checks -path_delay min > post_CTS_hold_check.txt
 report_cell_usage
# report_cell_usage > post_cts_cell_usage.txt
report_design_area
report_design_area > post_cts_area_report.txt
 
report_clock_skew
report_clock_skew > post_cts_skew.txt
report_worst_slack -min -digits 3
report_worst_slack -min -digits 3 > post_cts_min_slack.txt
report_worst_slack -max -digits 3
report_worst_slack -max -digits 3 > post_cts_max_slack.txt
report_tns -digits 3
report_tns -digits 3 > post_cts_tns_report.txt
# Check slew repair
report_check_types -max_slew -max_capacitance -max_fanout -violators
report_check_types -max_slew -max_capacitance -max_fanout -violators > post_cts_slew_capacitance_fanout.txt
 write_db post_cts.odb
