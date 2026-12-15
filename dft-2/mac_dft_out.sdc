# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Tue Nov 24 11:30:49 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design mac_unit

set_case_analysis 1 [get_ports rst_n]
create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports rst_n]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports clear]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports en]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {x[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {w[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[31]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[30]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[29]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[28]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[27]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[26]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[25]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[24]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[23]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[22]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[21]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[20]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[19]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[18]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[17]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[16]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[15]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[14]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[13]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[12]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[11]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[10]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[9]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[8]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {acc[0]}]
set_wire_load_mode "enclosed"
