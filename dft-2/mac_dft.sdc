create_clock -name clk -period 10.0 [get_ports clk]
set_input_delay 2.0 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay 2.0 -clock clk [all_outputs]

# Hold asynchronous reset inactive during DFT test mode
set_case_analysis 1 [get_ports rst_n]
