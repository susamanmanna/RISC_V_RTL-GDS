#read_def riscv_pdn/post_placementRv.def

add_global_connection -net VDD -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net VSS -inst_pattern {.*} -pin_pattern {^VSS$} -ground
global_connect
 
set_voltage_domain -name CORE -power VDD -ground VSS
define_pdn_grid -name core_grid -voltage_domains CORE -pins {MINT5}
 #-pins {MINT5}

#

add_pdn_stripe -grid core_grid -layer M1 -followpins 
#upper layer
 
#add_pdn_stripe -grid core_grid -layer MINT1 -width 0.20 -pitch 10.0 -offset 5.0#
#add_pdn_stripe -grid core_grid -layer MINT2 -width 0.20 -pitch 10.0 -offset 5.0 #
add_pdn_stripe -grid core_grid -layer MINT3 -width 0.40 -pitch 20.0 -offset 5.0
add_pdn_stripe -grid core_grid -layer MINT4 -width 0.40 -pitch 20.0 -offset 5.0
add_pdn_stripe -grid core_grid -layer MINT5 -width 0.80 -pitch 40.0 -offset 10.0

###################################
#add_pdn_connect -grid core_grid -layers {M1 MINT1} -fixed_vias {V1_0}#
#add_pdn_connect -grid core_grid -layers {MINT1 MINT2} -fixed_vias {VINT1_0}#
add_pdn_connect -grid core_grid -layers {M1 MINT3}
#add_pdn_connect -grid core_grid -layers {MINT2 MINT3} -fixed_vias {VINT2_0}
add_pdn_connect -grid core_grid -layers {MINT3 MINT4} -fixed_vias {VINT3_0}
add_pdn_connect -grid core_grid -layers {MINT4 MINT5} -fixed_vias {VINT4_0}

 
#add_pdn_connect -grid core_grid -layers {MINT3 MINT4} -fixed_vias {VINT3_0}
#add_pdn_connect -grid core_grid -layers {MINT4 MINT5} -fixed_vias {VINT4_0}

pdngen -failed_via_report fail.rpt

check_power_grid -net VDD
check_power_grid -net VSS
