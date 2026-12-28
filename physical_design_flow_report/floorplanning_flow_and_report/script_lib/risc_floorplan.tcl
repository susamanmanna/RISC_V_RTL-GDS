 read_lef NanGate_15nm_OCL.tech.lef
 read_lef NanGate_15nm_OCL.macro.lef
 read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
  read_verilog risc_synthesis_opt.v
  link_design risc_processor
  read_sdc riscv_timing.sdc
  
 initialize_floorplan -site NanGate_15nm_OCL -die_area {0 0 576 576} -core_area {10.112 11.52 565.952 566.784 } 
  make_tracks
 
 #rc 
 set_wire_rc -signal -resistance 0.005 -capacitance 0.1
 set_wire_rc -clock  -resistance 0.005 -capacitance 0.1
 
 write_def riscv_pdn/post_floorplanRv.def
 
 source risc_pdn.tcl
 write_def riscv_pdn/post_pdn_report.def
 global_placement -skip_io -density 0.42
  repair_tie_fanout TIEH/Z 
  repair_tie_fanout TIEL/ZN   
 place_pins -hor_layers  {MINT2 MINT4} -ver_layers {MINT1 MINT3}
#{M1 MINT2 MINT4}  {MINT1 MINT3 MINT5} 

global_placement -density 0.42
set_placement_padding -global -left 1 -right 1
 detailed_placement 
 
 check_placement -verbose
 
 report_design_area  
  report_design_area_metrics  > risc_post_placement_area.txt
report_checks -path_delay max > risc_post_placement_setup_check.txt
 write_def riscv_pdn/post_placementRv.def
 write_db post_place.odb
 pin_access -verbose 2








