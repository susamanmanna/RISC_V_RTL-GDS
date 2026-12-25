#read_lef NanGate_15nm_OCL.tech.lef
# read_lef NanGate_15nm_OCL.macro.lef
read_db final.odb
read_lef filler_cell.lef

#read_liberty NanGate_15nm_OCL_typical_conditional_ecsm.lib
 
  

#read_sdc riscv_timing.sdc

filler_placement "FILL_X16 FILL_X8 FILL_X4 FILL_X2 FILL_X1 FILL_X0"

check_placement -verbose
write_db final_netlist.odb
write_def riscv_pdn/final_filled.def


