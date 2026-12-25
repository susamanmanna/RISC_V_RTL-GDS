read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
read_verilog risc_synthesis_opt.v
link_design risc_processor 
read_sdc prac.sdc
report_checks -path_delay max > setup_check.txt
report_checks -path_delay min > hold_check.txt
report_check_types -max_slew  -max_capacitance -max_fanout  > slew_capacitance_fanout_check.txt

