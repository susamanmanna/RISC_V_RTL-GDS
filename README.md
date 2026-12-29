# 32-bit Pipelined Processor: RTL to Layout

A solo project: a 32-bit processor with a custom Simple-RISC ISA and dynamic branch prediction, taken from architecture to final layout with open-source tools.

## Features
- Pipeline with fetch, decode, execute, memory access and write-back stages
- Data forwarding from the execute stage
- 4-state dynamic branch predictor (ST, WT, WNT, SNT)
- Caches with LRU replacement and write-back
- Carry look-ahead adder, Booth multiplier and divider

## Results
| Metric | Value |
|---|---|
| Clock frequency | 2.38 GHz |
| Setup slack | +2.42 (as reported by OpenROAD) |
| Power | 0.509 W |
| Area | 308K µm² (as reported by OpenROAD) |
| Instances | 155,014 |
| DRC violations | 0 |

PDK: Silvaco Open Cell 15 nm

## Verification (Icarus Verilog)
| Program | Expected result |
|---|---|
| Sum of 1 to 10 | 55 |
| 10! | 3,628,800 |
| Prime check: 5, 4, 10 | 1, 0, 0 |

## Tools
Verilog, TCL, Icarus Verilog, Yosys, OpenSTA, OpenROAD

## Repository guide
Only selected files are shared, not the full processor.

| Folder | Contents |
|---|---|
| `Architecture_Diagram` | Architecture diagrams |
| `Front-End` | RTL and test files |
| `synthesis_flow` | Synthesis scripts |
| `risc_synthesis_design_reports` | Synthesis reports |
| `final_netlist` | Final netlist |
| `physical_design_flow_report` | Layout flow and reports |
| `timing_analysis_report` | Timing reports |

## Future work
Floating point, more tests, better area and timing
