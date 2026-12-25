create_clock -name clk -period 420  [get_ports clk]
#set_clock_uncertainty 50  [get_clocks clk]
set_clock_transition 50 [get_clocks clk]
#set_input_delay 2.0 [get_ports A[0]]

