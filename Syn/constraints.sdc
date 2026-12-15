# ==============================================================================
# SDC Constraints for 1 GHz Clock Frequency
# Target Clock Period = 1.0 ns
# ==============================================================================

# 1. Define Primary Clock (1.0 ns period = 1 GHz)
create_clock -name sys_clk -period 1.0 [get_ports clk]

# 2. Clock Uncertainty / Jitter & Margin
# Typical setup uncertainty for 1 GHz (~5-10% of period)
set_clock_uncertainty -setup 0.080 [get_clocks sys_clk]
set_clock_uncertainty -hold  0.030 [get_clocks sys_clk]

# 3. Clock Transition / Slew Limits
set_clock_transition 0.050 [get_clocks sys_clk]

# 4. Input Constraints (Assuming 20% budget for external IO path)
set_input_delay -max 0.200 -clock sys_clk [remove_from_collection [all_inputs] [get_ports clk]]
set_input_delay -min 0.050 -clock sys_clk [remove_from_collection [all_inputs] [get_ports clk]]

# 5. Output Constraints (Assuming 20% budget for external IO path)
set_output_delay -max 0.200 -clock sys_clk [all_outputs]
set_output_delay -min 0.020 -clock sys_clk [all_outputs]

# 6. Environmental Constraints (Adjust based on your technology library)
set_driving_cell -lib_cell BUFX4 -pin Y [remove_from_collection [all_inputs] [get_ports clk]]
set_load 0.010 [all_outputs]
