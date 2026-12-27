# RISC_V_RTL-GDS
Design a optimize pipelined RISC-V processor.
The stages it have : Instruction Fetch(IF),Operand Decode(OD), Execution Stage(EX), Memory Access(MA), Register Write-Back(RW).
⚪The design clock period - 420 ps, and frequency - 2.38 GHZ.
⚪The Design area 308683 um².
⚪The power - 0.509 Watts.
Here at the each folder contains :
1️⃣ Architecture Diagram -Top to down risc v module design specifications and the instances.
2️⃣ Front End - The RTL design at verilog and the test benches.Here, the result for factorial, summation and prime checking .
3️⃣ synthesis Flow - How synthesis have done to turn from RTL level to gate level design.
4️⃣ Risc synthesis Design Report - It have the report of gate level design like area, error,number of gates etc. It report by Yosys tool.
5️⃣ Timing Analysis Read - Here, it have report like Set-up,hold check, capacitance, skew ,slew etc for complete gate level design.It report using OPENSTA tool.
6️⃣ Physical Design Flow Report - It contains the full flow turning gate level design to final layout.The process follows area specification, floorplan, placement, CTs, Routing,filler cell insertion. It report and process by OpenRoad tool.
7️⃣ final netlist - It having the script, report for final layout properties Area, Set up report, Hold check,DRC report,Power etc.It report using OpenRoad Tool.

