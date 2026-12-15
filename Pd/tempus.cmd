#######################################################
#                                                     
#  Tempus Timing Signoff Solution Command Logging File                     
#  Created on Fri Oct 23 09:32:56 2026                
#                                                     
#######################################################

#@(#)CDS: Tempus Timing Signoff Solution v21.18-s100_1 (64bit) 07/24/2023 10:44 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.18-s100_1 NR230707-1955/21_18-UB (database version 18.20.605) {superthreading v2.17}
#@(#)CDS: AAE 21.18-s017 (64bit) 07/24/2023 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.18-s023_1 () Jul 22 2023 21:47:22 ( )
#@(#)CDS: SYNTECH 21.18-s011_1 () Jul 21 2023 10:04:21 ( )
#@(#)CDS: CPE v21.18-s054

read_design -physical_data mac_unit.enc.dat/ mac_unit
all_setup_analysis_views
all_hold_analysis_views
all_setup_analysis_views
all_hold_analysis_views
all_setup_analysis_views
all_hold_analysis_views
all_setup_analysis_views
all_hold_analysis_views
read_spef mac_unit.spef
read_sdf mac_unit.sdf
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -early > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
zoomSelected
zoomSelected
zoomSelected
fit
gui_select -next -point {30.159 117.4935}
gui_select -next -point {173.5865 123.6165}
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2XL
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2X1
redraw
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2XL
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g8011__9315 -cell NAND2X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g7879__7098 -cell OAI21X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g7879__7098 -cell OAI21XL
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g7879__7098 -cell OAI21X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g7708__5122 -cell ADDFX1
redraw
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst {} -cell ADDFX1
redraw
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst csa_tree_ADD_TC_OP_groupi_g7708__5122 -cell ADDFX1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst g1305__6783 -cell AO22X1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst g1305__6783 -cell AO22XL
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
zoomSelected
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst {acc_reg[1]} -cell DFFRHQX1
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst {acc_reg[1]} -cell DFFRHQX2
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
zoomSelected
zoomSelected
all_analysis_views
all_setup_analysis_views
all_hold_analysis_views
get_analysis_view $view -delay_corner
get_delay_corner $dc -rc_corner
change_cell -inst {acc_reg[1]} -cell DFFRHQX4
redraw
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -early > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
fit
deselectAll
selectWire 35.1650 36.6150 35.3050 38.4950 2 csa_tree_ADD_TC_OP_groupi_n_161
deselectAll
selectInst {acc_reg[0]}
deselectAll
selectInst FE_RC_514_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8032__8246
deselectAll
selectWire 61.2650 68.5150 61.4050 69.8150 2 {acc[12]}
deselectAll
selectWire 43.8650 43.8650 44.0050 46.0350 2 csa_tree_ADD_TC_OP_groupi_n_275
deselectAll
selectWire 86.2750 46.1950 86.9150 46.3150 1 FE_OFN2_n_17
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7936__5107
deselectAll
selectWire 40.0950 1.2350 40.2350 21.6750 4 {w[1]}
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7537__6783
deselectAll
selectWire 4.3100 55.8400 90.5200 57.6400 9 VDD
deselectAll
selectInst FE_RC_454_0
deselectAll
selectInst FE_DBTC2_csa_tree_ADD_TC_OP_groupi_n_439
deselectAll
selectInst FE_RC_605_0
deselectAll
selectInst {acc_reg[19]}
deselectAll
selectInst FE_RC_253_0
deselectAll
selectWire 36.9050 27.6250 43.4250 27.7650 3 FE_OCPN7_acc_4
deselectAll
selectInst {acc_reg[21]}
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7879__7098
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8206__2883
deselectAll
selectWire 18.3450 42.9950 26.8950 43.1350 3 {x[3]}
deselectAll
selectWire 25.3050 65.0350 41.3950 65.1750 3 csa_tree_ADD_TC_OP_groupi_n_607
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8032__8246
deselectAll
selectInst FE_RC_400_0
deselectAll
zoomBox -108.11850 -31.18500 187.21600 108.77800
zoomBox -59.80150 -3.03550 153.57850 98.08800
fit
selectInst g8284
deselectAll
selectInst FE_RC_609_0
deselectAll
selectWire 36.0350 51.0300 36.1750 51.4750 2 csa_tree_ADD_TC_OP_groupi_n_128
deselectAll
selectWire 51.1150 30.2350 53.2850 30.3750 3 csa_tree_ADD_TC_OP_groupi_n_152
gui_select -rect {104.56350 40.49150 102.15100 40.67700}
deselectAll
selectWire 62.4250 54.8850 68.3650 55.0250 3 rst_n
deselectAll
selectWire 30.5250 45.8950 30.6650 52.4150 4 {x[3]}
deselectAll
selectInst {acc_reg[20]}
deselectAll
selectInst FE_RC_105_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8029__2802
deselectAll
selectInst fopt8262
deselectAll
zoomBox 0.41300 23.96150 111.79900 76.74900
zoomBox 10.19000 28.63950 104.86900 73.50900
selectInst csa_tree_ADD_TC_OP_groupi_g7919__1881
deselectAll
selectInst FE_RC_404_0
deselectAll
selectInst g8282
deselectAll
selectInst FE_RC_387_0
deselectAll
selectVia 55.9850 63.5250 56.2450 63.7850 3 FE_RN_334_0
deselectAll
selectInst FE_OFC50_csa_tree_ADD_TC_OP_groupi_n_257
deselectAll
selectWire 40.3850 49.6650 40.5250 51.8350 2 csa_tree_ADD_TC_OP_groupi_n_137
deselectAll
selectWire 51.4050 55.4650 54.7350 55.6050 3 csa_tree_ADD_TC_OP_groupi_n_311
deselectAll
selectInst FE_RC_237_0
deselectAll
selectVia 42.0650 46.9950 42.3250 47.2550 3 csa_tree_ADD_TC_OP_groupi_n_105
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8023__8428
deselectAll
selectInst FE_RC_602_0
deselectAll
selectWire 40.3850 56.3350 40.5250 60.8250 2 csa_tree_ADD_TC_OP_groupi_n_47
deselectAll
selectWire 40.0950 57.4950 46.0350 57.6350 3 FE_RN_257_0
deselectAll
selectInst FE_RC_390_0
deselectAll
selectInst FE_RC_390_0
deselectAll
selectInst FE_RC_390_0
deselectAll
selectWire 40.0950 57.4950 46.0350 57.6350 3 FE_RN_257_0
deselectAll
selectInst FE_RC_390_0
deselectAll
selectInst FE_RC_387_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7936__5107_dup
deselectAll
selectWire 26.1750 50.5350 41.1050 50.6750 5 {x[6]}
deselectAll
selectVia 53.1400 64.1050 53.2900 64.3650 2 csa_tree_ADD_TC_OP_groupi_n_366
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8027__3680
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7904__6260
deselectAll
selectInst FE_RC_552_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g8057
zoomBox 26.59850 43.15150 62.30750 60.07450
zoomBox 32.78750 48.62500 46.25500 55.00750
deselectAll
selectWire 37.4850 51.1150 40.5250 51.2550 3 {w[5]}
zoomBox 35.77600 50.02500 40.85700 52.43300
deselectAll
selectWire 37.4950 51.1250 37.6150 51.4750 1 {w[5]}
deselectAll
selectObject Pin csa_tree_ADD_TC_OP_groupi_g8030__1705/B
zoomBox 29.44000 46.98100 48.08900 55.81900
zoomBox 10.98050 38.11300 69.15800 65.68400
zoomBox -61.55150 3.26500 151.95400 104.44800
zoomBox -327.73300 -125.11700 455.80550 246.21200
zoomBox -1532.48750 -715.06250 1850.42550 888.14400
zoomBox -7880.57950 -3895.10800 9302.53100 4248.19200
zoomBox -24632.60800 -12286.95600 28967.95400 13115.04950
zoomBox -90461.18000 -45263.46200 106244.97250 47958.14950
zoomBox -282232.42500 -141330.34200 331367.73650 149462.77800
zoomBox 526893.97200 -518833.63750 -546847.85200 548334.18450
fit
deselectAll
selectWire 85.0450 43.5750 94.3950 43.7150 3 {acc[21]}
deselectAll
selectInst FE_RC_284_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7959__2883
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7805__5122
zoomBox -78.75700 -14.35450 172.27700 104.61400
zoomBox 508663.90500 -421288.03000 -565077.91900 349281.11100
zoomBox -174428.99500 -59053.99050 145683.19300 92651.35100
zoomBox -13002.30250 29730.69150 -12960.29250 29750.60050
zoomBox -12982.69100 29741.47850 -12979.57000 29742.95750
zoomBox -12981.07300 29741.94950 -12980.96950 29741.99850
zoomBox -12981.19300 29741.91400 -12980.86700 29742.06850
zoomBox -12981.22450 29741.90500 -12980.84050 29742.08700
zoomBox -12995.14050 29737.84400 -12968.82150 29750.31700
zoomBox -12997.63250 29737.11700 -12966.66900 29751.79100
zoomBox -255499.82250 -41009.06700 196520.63000 173209.32150
zoomBox -255499.82300 -126696.42300 196520.63000 87521.96550
zoomBox -255499.82300 -148118.26200 196520.63000 66100.12650
zoomBox -255499.82300 -105274.58400 196520.63000 108943.80450
zoomBox -255499.82300 -83852.74500 196520.63000 130365.64350
zoomBox -255499.82300 -62430.90600 196520.63000 151787.48250
zoomBox -255499.82300 -19587.22800 196520.63000 194631.16050
zoomBox -255499.82300 23256.45000 196520.63000 237474.83850
zoomBox -255499.82300 1834.61100 196520.63000 216052.99950
zoomBox -255499.82300 -41009.06700 196520.63000 173209.32150
zoomBox -255499.82300 -62430.90600 196520.63000 151787.48250
zoomBox -255499.82300 -169540.10100 196520.63000 44678.28750
zoomBox -255499.82300 -190961.94000 196520.63000 23256.44850
zoomBox -156154.32700 -121647.60100 121442.73500 9909.26750
zoomBox 1717.77350 -11498.66950 2134.80900 -11301.03100
zoomBox 1930.89050 -11349.97600 1973.75000 -11329.66450
zoomBox 1940.31000 -11343.40400 1966.63150 -11330.93000
zoomBox 1946.09450 -11339.36850 1962.25950 -11331.70750
gui_select -rect {1955.30150 -11332.94450 1955.39950 -11337.55500}
deselectAll
fit
zoomBox -92.28000 -18.12000 158.75400 100.84850
zoomBox -3358.62950 -1356.41550 618.89350 528.58450
zoomBox -59.27700 -4.59750 154.10500 96.52700
selectInst FE_RC_409_0
deselectAll
selectInst csa_tree_ADD_TC_OP_groupi_g7904__6260
deselectAll
selectWire 15.7350 66.7750 52.9950 66.9150 5 FE_RN_83_0
deselectAll
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -early > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
get_time_unit
report_timing -machine_readable -max_paths 10000 -max_slack 0.75 -path_exceptions all -late > top.mtarpt
load_timing_debug_report -name default_report top.mtarpt -max_path_num 10000 -updateCategory 0
