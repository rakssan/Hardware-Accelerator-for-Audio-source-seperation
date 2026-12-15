set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib

set_db library  slow.lib
    
read_hdl {./mac_unit.v}

elaborate

read_sdc ./constraints.sdc

set_db use_scan_seqs_for_non_dft false


set_db syn_generic_effort medium
set_db syn_map_effort  medium
set_db syn_opt_effort  medium

syn_generic
syn_map
syn_opt

write_hdl > mac_unit_netlist.v
write_sdc  > mac_unit_tool.sdc
   
gui_show

report timing > mac_unit_timing.rpt
report power > mac_unit_power.rpt
report area > mac_unit_cell.rpt
report gates > mac_unit_gates.rpt
