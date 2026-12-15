//***************************************************************************//
//                           VERILOG MAINSIM FILE                            //
//Cadence(R) Modus(TM) DFT Software Solution, Version 20.12-s002_1, built Feb//
//***************************************************************************//
//                                                                           //
//  FILE CREATED..............November 24, 2026 at 11:36:03                  //
//                                                                           //
//  PROJECT NAME..............test_scripts                                   //
//                                                                           //
//  TESTMODE..................FULLSCAN                                       //
//                                                                           //
//  INEXPERIMENT..............mac_unit_atpg                                  //
//                                                                           //
//  TDR.......................dummy.tdr                                      //
//                                                                           //
//  TEST PERIOD...............80.000   TEST TIME UNITS...........ns          //
//  TEST PULSE WIDTH..........8.000                                          //
//  TEST STROBE OFFSET........72.000   TEST STROBE TYPE..........edge        //
//  TEST BIDI OFFSET..........0.000                                          //
//  TEST PI OFFSET............0.000    X VALUE...................X           //
//                                                                           //
//  SCAN FORMAT...............parallel SCAN OVERLAP..............yes         //
//  SCAN PERIOD...............80.000   SCAN TIME UNITS...........ns          //
//  SCAN PULSE WIDTH..........8.000                                          //
//  SCAN STROBE OFFSET........8.000    SCAN STROBE TYPE..........edge        //
//  SCAN BIDI OFFSET..........0.000                                          //
//  SCAN PI OFFSET............0.000    X VALUE...................X           //
//                                                                           //
//                                                                           //
//   Individually set PIs                                                    //
//  "clk" (PI # 3)                                                           //
//  TEST OFFSET...............8.000    PULSE WIDTH...............8.000       //
//  SCAN OFFSET...............16.000   PULSE WIDTH...............8.000       //
//                                                                           //
//  "rst_n" (PI # 5)                                                         //
//  TEST OFFSET...............8.000    PULSE WIDTH...............8.000       //
//  SCAN OFFSET...............0.000                                          //
//                                                                           //
//  Active TESTMODEs TM = 1 ..FULLSCAN                                       //
//                                                                           //
//***************************************************************************//

  `timescale 1 ns / 1 ps

  module test_scripts_FULLSCAN_mac_unit_atpg ;

//***************************************************************************//
//                DEFINE VARIABLES FOR ALL PRIMARY I/O PORTS                 //
//***************************************************************************//

  reg [1:22] stim_PIs;   
  reg [1:22] part_PIs;   

  reg [1:22] stim_CIs;   

  reg [1:33] meas_POs;   

  reg [1:33] scan_POs;   
  wire [1:33] part_POs;   

//***************************************************************************//
//                   DEFINE VARIABLES FOR ALL SHIFT CHAINS                   //
//***************************************************************************//

  reg [1:32] stim_CR_1;   

  reg [1:32] meas_OR_1;   

  reg [1:32] part_S_CR_1_TM_1;   

  wire [1:32] part_M_OR_1_TM_1;   


//***************************************************************************//
//                             OTHER DEFINITIONS                             //
//***************************************************************************//

  integer  CYCLE, SCANCYCLE, SERIALCYCLE, PInum, POnum, ORnum, MODENUM, EXPNUM, SCANOPNUM, SEQNUM, TASKNUM, START, NUM_SHIFTS, MultiShift, maxMultiShifts, MultiShiftsLeft, forcePointStart, forcePoint, SCANNUM ; 
  integer  CMD, DATAID, SAVEID, TID, num_files, rc_read, repeat_depth, repeat_heart, repeat_num, MAX, FAILSETID, DIAG_DATAID; 
  integer  test_num, test_num_prev, failed_test_num, num_tests, num_failed_tests, total_num_tests, total_num_failed_tests, total_cycles, scan_num, overlap; 
  integer  num_repeats [1:15]; 
  reg      [1:8185] name_POs [1:33]; 
  reg      [130:0] good_compares, miscompares, miscompare_limit, total_good_compares, total_miscompares, measure_current; 
  reg      [63:0] start_of_repeat [1:15]; 
  reg      [63:0] start_of_current_line, fseek_offset; 
  reg      [130:0] line_number, save_line_number; 
  reg      sim_trace, sim_heart, sim_range, failset, global_term, sim_debug, sim_more_debug, diag_debug; 
  reg      [1:800] PATTERN, pattern, TESTFILE, INITFILE, SOD, EOD, eventID, DIAG_DEBUG_FILE; 
  reg      [1:8184] DATAFILE, SAVEFILE, COMMENT, FAILSET; 
  reg      [1:4096] PROCESSNAME; 

//***************************************************************************//
//        INSTANTIATE THE STRUCTURE AND CONNECT TO VERILOG VARIABLES         //
//***************************************************************************//

  mac_unit
    mac_unit_inst (
      .clk      ( part_PIs[03] ),      // pinName = clk;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
      .rst_n    ( part_PIs[05] ),      // pinName = rst_n;  tf = +SC  ; testOffset = 8.000000;  scanOffset = 0.000000;  
      .clear    ( part_PIs[02] ),      // pinName = clear; testOffset = 0.000000;  scanOffset = 0.000000;  
      .en       ( part_PIs[04] ),      // pinName = en; testOffset = 0.000000;  scanOffset = 0.000000;  
      .x        ({part_PIs[22]  ,      // pinName = x[7]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[21]  ,      // pinName = x[6]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[20]  ,      // pinName = x[5]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[19]  ,      // pinName = x[4]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[18]  ,      // pinName = x[3]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[17]  ,      // pinName = x[2]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[16]  ,      // pinName = x[1]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[15]}),      // pinName = x[0]; testOffset = 0.000000;  scanOffset = 0.000000;  
      .w        ({part_PIs[14]  ,      // pinName = w[7]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[13]  ,      // pinName = w[6]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[12]  ,      // pinName = w[5]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[11]  ,      // pinName = w[4]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[10]  ,      // pinName = w[3]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[09]  ,      // pinName = w[2]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[08]  ,      // pinName = w[1]; testOffset = 0.000000;  scanOffset = 0.000000;  
                  part_PIs[07]}),      // pinName = w[0]; testOffset = 0.000000;  scanOffset = 0.000000;  
      .acc      ({part_POs[25]  ,      // pinName = acc[31]; 
                  part_POs[24]  ,      // pinName = acc[30]; 
                  part_POs[22]  ,      // pinName = acc[29]; 
                  part_POs[21]  ,      // pinName = acc[28]; 
                  part_POs[20]  ,      // pinName = acc[27]; 
                  part_POs[19]  ,      // pinName = acc[26]; 
                  part_POs[18]  ,      // pinName = acc[25]; 
                  part_POs[17]  ,      // pinName = acc[24]; 
                  part_POs[16]  ,      // pinName = acc[23]; 
                  part_POs[15]  ,      // pinName = acc[22]; 
                  part_POs[14]  ,      // pinName = acc[21]; 
                  part_POs[13]  ,      // pinName = acc[20]; 
                  part_POs[11]  ,      // pinName = acc[19]; 
                  part_POs[10]  ,      // pinName = acc[18]; 
                  part_POs[09]  ,      // pinName = acc[17]; 
                  part_POs[08]  ,      // pinName = acc[16]; 
                  part_POs[07]  ,      // pinName = acc[15]; 
                  part_POs[06]  ,      // pinName = acc[14]; 
                  part_POs[05]  ,      // pinName = acc[13]; 
                  part_POs[04]  ,      // pinName = acc[12]; 
                  part_POs[03]  ,      // pinName = acc[11]; 
                  part_POs[02]  ,      // pinName = acc[10]; 
                  part_POs[32]  ,      // pinName = acc[9]; 
                  part_POs[31]  ,      // pinName = acc[8]; 
                  part_POs[30]  ,      // pinName = acc[7]; 
                  part_POs[29]  ,      // pinName = acc[6]; 
                  part_POs[28]  ,      // pinName = acc[5]; 
                  part_POs[27]  ,      // pinName = acc[4]; 
                  part_POs[26]  ,      // pinName = acc[3]; 
                  part_POs[23]  ,      // pinName = acc[2]; 
                  part_POs[12]  ,      // pinName = acc[1]; 
                  part_POs[01]}),      // pinName = acc[0]; 
      .SE       ( part_PIs[01] ),      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .scan_in  ( part_PIs[06] ),      // pinName = scan_in;  tf =  SI  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      .scan_out ( part_POs[33] )     // pinName = scan_out;  tf =  SO  ; 
      );

//***************************************************************************//
//                        MAKE SOME OTHER CONNECTIONS                        //
//***************************************************************************//

  assign ( weak0, weak1 ) // Termination 
    part_POs [1] = global_term,     // pinName = acc[0]; 
    part_POs [2] = global_term,     // pinName = acc[10]; 
    part_POs [3] = global_term,     // pinName = acc[11]; 
    part_POs [4] = global_term,     // pinName = acc[12]; 
    part_POs [5] = global_term,     // pinName = acc[13]; 
    part_POs [6] = global_term,     // pinName = acc[14]; 
    part_POs [7] = global_term,     // pinName = acc[15]; 
    part_POs [8] = global_term,     // pinName = acc[16]; 
    part_POs [9] = global_term,     // pinName = acc[17]; 
    part_POs [10] = global_term,     // pinName = acc[18]; 
    part_POs [11] = global_term,     // pinName = acc[19]; 
    part_POs [12] = global_term,     // pinName = acc[1]; 
    part_POs [13] = global_term,     // pinName = acc[20]; 
    part_POs [14] = global_term,     // pinName = acc[21]; 
    part_POs [15] = global_term,     // pinName = acc[22]; 
    part_POs [16] = global_term,     // pinName = acc[23]; 
    part_POs [17] = global_term,     // pinName = acc[24]; 
    part_POs [18] = global_term,     // pinName = acc[25]; 
    part_POs [19] = global_term,     // pinName = acc[26]; 
    part_POs [20] = global_term,     // pinName = acc[27]; 
    part_POs [21] = global_term,     // pinName = acc[28]; 
    part_POs [22] = global_term,     // pinName = acc[29]; 
    part_POs [23] = global_term,     // pinName = acc[2]; 
    part_POs [24] = global_term,     // pinName = acc[30]; 
    part_POs [25] = global_term,     // pinName = acc[31]; 
    part_POs [26] = global_term,     // pinName = acc[3]; 
    part_POs [27] = global_term,     // pinName = acc[4]; 
    part_POs [28] = global_term,     // pinName = acc[5]; 
    part_POs [29] = global_term,     // pinName = acc[6]; 
    part_POs [30] = global_term,     // pinName = acc[7]; 
    part_POs [31] = global_term,     // pinName = acc[8]; 
    part_POs [32] = global_term,     // pinName = acc[9]; 
    part_POs [33] = global_term;      // pinName = scan_out;  tf =  SO  ; 


  assign ( supply0, supply1 ) // CR = 1 
    mac_unit_inst.scan_in = part_S_CR_1_TM_1 [32] ,   // CR = 1;  pos = 1;  Pin Index = 5;  Pin Name = scan_in;  pinInvFromLatch = no;  Latch Index = 17;  Latch Name = \acc_reg[0].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[1] .SI = part_S_CR_1_TM_1 [31] ,   // CR = 1;  pos = 2;  Pin Index = 928;  Pin Name = \acc_reg[1].SI;  pinInvFromLatch = no;  Latch Index = 292;  Latch Name = \acc_reg[1].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[2] .SI = part_S_CR_1_TM_1 [30] ,   // CR = 1;  pos = 3;  Pin Index = 1797;  Pin Name = \acc_reg[2].SI;  pinInvFromLatch = no;  Latch Index = 567;  Latch Name = \acc_reg[2].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[3] .SI = part_S_CR_1_TM_1 [29] ,   // CR = 1;  pos = 4;  Pin Index = 2034;  Pin Name = \acc_reg[3].SI;  pinInvFromLatch = no;  Latch Index = 642;  Latch Name = \acc_reg[3].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[4] .SI = part_S_CR_1_TM_1 [28] ,   // CR = 1;  pos = 5;  Pin Index = 2113;  Pin Name = \acc_reg[4].SI;  pinInvFromLatch = no;  Latch Index = 667;  Latch Name = \acc_reg[4].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[5] .SI = part_S_CR_1_TM_1 [27] ,   // CR = 1;  pos = 6;  Pin Index = 2192;  Pin Name = \acc_reg[5].SI;  pinInvFromLatch = no;  Latch Index = 692;  Latch Name = \acc_reg[5].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[6] .SI = part_S_CR_1_TM_1 [26] ,   // CR = 1;  pos = 7;  Pin Index = 2271;  Pin Name = \acc_reg[6].SI;  pinInvFromLatch = no;  Latch Index = 717;  Latch Name = \acc_reg[6].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[7] .SI = part_S_CR_1_TM_1 [25] ,   // CR = 1;  pos = 8;  Pin Index = 2350;  Pin Name = \acc_reg[7].SI;  pinInvFromLatch = no;  Latch Index = 742;  Latch Name = \acc_reg[7].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[8] .SI = part_S_CR_1_TM_1 [24] ,   // CR = 1;  pos = 9;  Pin Index = 2429;  Pin Name = \acc_reg[8].SI;  pinInvFromLatch = no;  Latch Index = 767;  Latch Name = \acc_reg[8].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[9] .SI = part_S_CR_1_TM_1 [23] ,   // CR = 1;  pos = 10;  Pin Index = 2508;  Pin Name = \acc_reg[9].SI;  pinInvFromLatch = no;  Latch Index = 792;  Latch Name = \acc_reg[9].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[10] .SI = part_S_CR_1_TM_1 [22] ,   // CR = 1;  pos = 11;  Pin Index = 138;  Pin Name = \acc_reg[10].SI;  pinInvFromLatch = no;  Latch Index = 42;  Latch Name = \acc_reg[10].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[11] .SI = part_S_CR_1_TM_1 [21] ,   // CR = 1;  pos = 12;  Pin Index = 217;  Pin Name = \acc_reg[11].SI;  pinInvFromLatch = no;  Latch Index = 67;  Latch Name = \acc_reg[11].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[12] .SI = part_S_CR_1_TM_1 [20] ,   // CR = 1;  pos = 13;  Pin Index = 296;  Pin Name = \acc_reg[12].SI;  pinInvFromLatch = no;  Latch Index = 92;  Latch Name = \acc_reg[12].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[13] .SI = part_S_CR_1_TM_1 [19] ,   // CR = 1;  pos = 14;  Pin Index = 375;  Pin Name = \acc_reg[13].SI;  pinInvFromLatch = no;  Latch Index = 117;  Latch Name = \acc_reg[13].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[14] .SI = part_S_CR_1_TM_1 [18] ,   // CR = 1;  pos = 15;  Pin Index = 454;  Pin Name = \acc_reg[14].SI;  pinInvFromLatch = no;  Latch Index = 142;  Latch Name = \acc_reg[14].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[15] .SI = part_S_CR_1_TM_1 [17] ,   // CR = 1;  pos = 16;  Pin Index = 533;  Pin Name = \acc_reg[15].SI;  pinInvFromLatch = no;  Latch Index = 167;  Latch Name = \acc_reg[15].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[16] .SI = part_S_CR_1_TM_1 [16] ,   // CR = 1;  pos = 17;  Pin Index = 612;  Pin Name = \acc_reg[16].SI;  pinInvFromLatch = no;  Latch Index = 192;  Latch Name = \acc_reg[16].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[17] .SI = part_S_CR_1_TM_1 [15] ,   // CR = 1;  pos = 18;  Pin Index = 691;  Pin Name = \acc_reg[17].SI;  pinInvFromLatch = no;  Latch Index = 217;  Latch Name = \acc_reg[17].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[18] .SI = part_S_CR_1_TM_1 [14] ,   // CR = 1;  pos = 19;  Pin Index = 770;  Pin Name = \acc_reg[18].SI;  pinInvFromLatch = no;  Latch Index = 242;  Latch Name = \acc_reg[18].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[19] .SI = part_S_CR_1_TM_1 [13] ,   // CR = 1;  pos = 20;  Pin Index = 849;  Pin Name = \acc_reg[19].SI;  pinInvFromLatch = no;  Latch Index = 267;  Latch Name = \acc_reg[19].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[20] .SI = part_S_CR_1_TM_1 [12] ,   // CR = 1;  pos = 21;  Pin Index = 1007;  Pin Name = \acc_reg[20].SI;  pinInvFromLatch = no;  Latch Index = 317;  Latch Name = \acc_reg[20].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[21] .SI = part_S_CR_1_TM_1 [11] ,   // CR = 1;  pos = 22;  Pin Index = 1086;  Pin Name = \acc_reg[21].SI;  pinInvFromLatch = no;  Latch Index = 342;  Latch Name = \acc_reg[21].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[22] .SI = part_S_CR_1_TM_1 [10] ,   // CR = 1;  pos = 23;  Pin Index = 1165;  Pin Name = \acc_reg[22].SI;  pinInvFromLatch = no;  Latch Index = 367;  Latch Name = \acc_reg[22].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[23] .SI = part_S_CR_1_TM_1 [9] ,   // CR = 1;  pos = 24;  Pin Index = 1244;  Pin Name = \acc_reg[23].SI;  pinInvFromLatch = no;  Latch Index = 392;  Latch Name = \acc_reg[23].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[24] .SI = part_S_CR_1_TM_1 [8] ,   // CR = 1;  pos = 25;  Pin Index = 1323;  Pin Name = \acc_reg[24].SI;  pinInvFromLatch = no;  Latch Index = 417;  Latch Name = \acc_reg[24].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[25] .SI = part_S_CR_1_TM_1 [7] ,   // CR = 1;  pos = 26;  Pin Index = 1402;  Pin Name = \acc_reg[25].SI;  pinInvFromLatch = no;  Latch Index = 442;  Latch Name = \acc_reg[25].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[26] .SI = part_S_CR_1_TM_1 [6] ,   // CR = 1;  pos = 27;  Pin Index = 1481;  Pin Name = \acc_reg[26].SI;  pinInvFromLatch = no;  Latch Index = 467;  Latch Name = \acc_reg[26].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[27] .SI = part_S_CR_1_TM_1 [5] ,   // CR = 1;  pos = 28;  Pin Index = 1560;  Pin Name = \acc_reg[27].SI;  pinInvFromLatch = no;  Latch Index = 492;  Latch Name = \acc_reg[27].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[28] .SI = part_S_CR_1_TM_1 [4] ,   // CR = 1;  pos = 29;  Pin Index = 1639;  Pin Name = \acc_reg[28].SI;  pinInvFromLatch = no;  Latch Index = 517;  Latch Name = \acc_reg[28].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[29] .SI = part_S_CR_1_TM_1 [3] ,   // CR = 1;  pos = 30;  Pin Index = 1718;  Pin Name = \acc_reg[29].SI;  pinInvFromLatch = no;  Latch Index = 542;  Latch Name = \acc_reg[29].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[30] .SI = part_S_CR_1_TM_1 [2] ,   // CR = 1;  pos = 31;  Pin Index = 1876;  Pin Name = \acc_reg[30].SI;  pinInvFromLatch = no;  Latch Index = 592;  Latch Name = \acc_reg[30].__iNsT2.dff_primitive;   
    mac_unit_inst.\acc_reg[31] .SI = part_S_CR_1_TM_1 [1] ;   // CR = 1;  pos = 32;  Pin Index = 1955;  Pin Name = \acc_reg[31].SI;  pinInvFromLatch = no;  Latch Index = 617;  Latch Name = \acc_reg[31].__iNsT2.dff_primitive;   

  assign // OR = 1 
    part_M_OR_1_TM_1 [1] =  mac_unit_inst.scan_out ,   // OR = 1;  pos = 1;  Pin Index = 54;  Pin Name = scan_out;  pinInvFromLatch = no;  Latch Index = 617;  Latch Name = \acc_reg[31].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [2] =  mac_unit_inst.\acc_reg[30] .Q ,   // OR = 1;  pos = 2;  Pin Index = 1877;  Pin Name = \acc_reg[30].Q;  pinInvFromLatch = no;  Latch Index = 592;  Latch Name = \acc_reg[30].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [3] =  mac_unit_inst.\acc_reg[29] .Q ,   // OR = 1;  pos = 3;  Pin Index = 1719;  Pin Name = \acc_reg[29].Q;  pinInvFromLatch = no;  Latch Index = 542;  Latch Name = \acc_reg[29].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [4] =  mac_unit_inst.\acc_reg[28] .Q ,   // OR = 1;  pos = 4;  Pin Index = 1640;  Pin Name = \acc_reg[28].Q;  pinInvFromLatch = no;  Latch Index = 517;  Latch Name = \acc_reg[28].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [5] =  mac_unit_inst.\acc_reg[27] .Q ,   // OR = 1;  pos = 5;  Pin Index = 1561;  Pin Name = \acc_reg[27].Q;  pinInvFromLatch = no;  Latch Index = 492;  Latch Name = \acc_reg[27].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [6] =  mac_unit_inst.\acc_reg[26] .Q ,   // OR = 1;  pos = 6;  Pin Index = 1482;  Pin Name = \acc_reg[26].Q;  pinInvFromLatch = no;  Latch Index = 467;  Latch Name = \acc_reg[26].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [7] =  mac_unit_inst.\acc_reg[25] .Q ,   // OR = 1;  pos = 7;  Pin Index = 1403;  Pin Name = \acc_reg[25].Q;  pinInvFromLatch = no;  Latch Index = 442;  Latch Name = \acc_reg[25].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [8] =  mac_unit_inst.\acc_reg[24] .Q ,   // OR = 1;  pos = 8;  Pin Index = 1324;  Pin Name = \acc_reg[24].Q;  pinInvFromLatch = no;  Latch Index = 417;  Latch Name = \acc_reg[24].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [9] =  mac_unit_inst.\acc_reg[23] .Q ,   // OR = 1;  pos = 9;  Pin Index = 1245;  Pin Name = \acc_reg[23].Q;  pinInvFromLatch = no;  Latch Index = 392;  Latch Name = \acc_reg[23].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [10] =  mac_unit_inst.\acc_reg[22] .Q ,   // OR = 1;  pos = 10;  Pin Index = 1166;  Pin Name = \acc_reg[22].Q;  pinInvFromLatch = no;  Latch Index = 367;  Latch Name = \acc_reg[22].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [11] =  mac_unit_inst.\acc_reg[21] .Q ,   // OR = 1;  pos = 11;  Pin Index = 1087;  Pin Name = \acc_reg[21].Q;  pinInvFromLatch = no;  Latch Index = 342;  Latch Name = \acc_reg[21].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [12] =  mac_unit_inst.\acc_reg[20] .Q ,   // OR = 1;  pos = 12;  Pin Index = 1008;  Pin Name = \acc_reg[20].Q;  pinInvFromLatch = no;  Latch Index = 317;  Latch Name = \acc_reg[20].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [13] =  mac_unit_inst.\acc_reg[19] .Q ,   // OR = 1;  pos = 13;  Pin Index = 850;  Pin Name = \acc_reg[19].Q;  pinInvFromLatch = no;  Latch Index = 267;  Latch Name = \acc_reg[19].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [14] =  mac_unit_inst.\acc_reg[18] .Q ,   // OR = 1;  pos = 14;  Pin Index = 771;  Pin Name = \acc_reg[18].Q;  pinInvFromLatch = no;  Latch Index = 242;  Latch Name = \acc_reg[18].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [15] =  mac_unit_inst.\acc_reg[17] .Q ,   // OR = 1;  pos = 15;  Pin Index = 692;  Pin Name = \acc_reg[17].Q;  pinInvFromLatch = no;  Latch Index = 217;  Latch Name = \acc_reg[17].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [16] =  mac_unit_inst.\acc_reg[16] .Q ,   // OR = 1;  pos = 16;  Pin Index = 613;  Pin Name = \acc_reg[16].Q;  pinInvFromLatch = no;  Latch Index = 192;  Latch Name = \acc_reg[16].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [17] =  mac_unit_inst.\acc_reg[15] .Q ,   // OR = 1;  pos = 17;  Pin Index = 534;  Pin Name = \acc_reg[15].Q;  pinInvFromLatch = no;  Latch Index = 167;  Latch Name = \acc_reg[15].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [18] =  mac_unit_inst.\acc_reg[14] .Q ,   // OR = 1;  pos = 18;  Pin Index = 455;  Pin Name = \acc_reg[14].Q;  pinInvFromLatch = no;  Latch Index = 142;  Latch Name = \acc_reg[14].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [19] =  mac_unit_inst.\acc_reg[13] .Q ,   // OR = 1;  pos = 19;  Pin Index = 376;  Pin Name = \acc_reg[13].Q;  pinInvFromLatch = no;  Latch Index = 117;  Latch Name = \acc_reg[13].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [20] =  mac_unit_inst.\acc_reg[12] .Q ,   // OR = 1;  pos = 20;  Pin Index = 297;  Pin Name = \acc_reg[12].Q;  pinInvFromLatch = no;  Latch Index = 92;  Latch Name = \acc_reg[12].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [21] =  mac_unit_inst.\acc_reg[11] .Q ,   // OR = 1;  pos = 21;  Pin Index = 218;  Pin Name = \acc_reg[11].Q;  pinInvFromLatch = no;  Latch Index = 67;  Latch Name = \acc_reg[11].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [22] =  mac_unit_inst.\acc_reg[10] .Q ,   // OR = 1;  pos = 22;  Pin Index = 139;  Pin Name = \acc_reg[10].Q;  pinInvFromLatch = no;  Latch Index = 42;  Latch Name = \acc_reg[10].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [23] =  mac_unit_inst.\acc_reg[9] .Q ,   // OR = 1;  pos = 23;  Pin Index = 2509;  Pin Name = \acc_reg[9].Q;  pinInvFromLatch = no;  Latch Index = 792;  Latch Name = \acc_reg[9].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [24] =  mac_unit_inst.\acc_reg[8] .Q ,   // OR = 1;  pos = 24;  Pin Index = 2430;  Pin Name = \acc_reg[8].Q;  pinInvFromLatch = no;  Latch Index = 767;  Latch Name = \acc_reg[8].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [25] =  mac_unit_inst.\acc_reg[7] .Q ,   // OR = 1;  pos = 25;  Pin Index = 2351;  Pin Name = \acc_reg[7].Q;  pinInvFromLatch = no;  Latch Index = 742;  Latch Name = \acc_reg[7].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [26] =  mac_unit_inst.\acc_reg[6] .Q ,   // OR = 1;  pos = 26;  Pin Index = 2272;  Pin Name = \acc_reg[6].Q;  pinInvFromLatch = no;  Latch Index = 717;  Latch Name = \acc_reg[6].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [27] =  mac_unit_inst.\acc_reg[5] .Q ,   // OR = 1;  pos = 27;  Pin Index = 2193;  Pin Name = \acc_reg[5].Q;  pinInvFromLatch = no;  Latch Index = 692;  Latch Name = \acc_reg[5].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [28] =  mac_unit_inst.\acc_reg[4] .Q ,   // OR = 1;  pos = 28;  Pin Index = 2114;  Pin Name = \acc_reg[4].Q;  pinInvFromLatch = no;  Latch Index = 667;  Latch Name = \acc_reg[4].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [29] =  mac_unit_inst.\acc_reg[3] .Q ,   // OR = 1;  pos = 29;  Pin Index = 2035;  Pin Name = \acc_reg[3].Q;  pinInvFromLatch = no;  Latch Index = 642;  Latch Name = \acc_reg[3].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [30] =  mac_unit_inst.\acc_reg[2] .Q ,   // OR = 1;  pos = 30;  Pin Index = 1798;  Pin Name = \acc_reg[2].Q;  pinInvFromLatch = no;  Latch Index = 567;  Latch Name = \acc_reg[2].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [31] =  mac_unit_inst.\acc_reg[1] .Q ,   // OR = 1;  pos = 31;  Pin Index = 929;  Pin Name = \acc_reg[1].Q;  pinInvFromLatch = no;  Latch Index = 292;  Latch Name = \acc_reg[1].__iNsT2.dff_primitive;   
    part_M_OR_1_TM_1 [32] =  mac_unit_inst.\acc_reg[0] .Q ;   // OR = 1;  pos = 32;  Pin Index = 60;  Pin Name = \acc_reg[0].Q;  pinInvFromLatch = no;  Latch Index = 17;  Latch Name = \acc_reg[0].__iNsT2.dff_primitive;   

//***************************************************************************//
//                     OPEN THE FILE AND RUN SIMULATION                      //
//***************************************************************************//

  initial 
    begin 

      $timeformat ( -12, 2, " ps", 10 ); 

      `ifdef sdf_annotate 
        `ifdef SDF_Minimum 
          $sdf_annotate ("default.sdf",mac_unit_inst,,"sdf_Min.log","MINIMUM");
        `endif 
        `ifdef SDF_Maximum 
          $sdf_annotate ("default.sdf",mac_unit_inst,,"sdf_Max.log","MAXIMUM");
        `endif 
        `ifdef SDF_Typical
          $sdf_annotate ("default.sdf",mac_unit_inst,,"sdf_Typ.log","TYPICAL");
        `endif 
      `endif 

      `ifndef NOT_NC 
        if ( $test$plusargs ( "simvision" ) )  begin 
          $shm_open("simvision.shm"); 
          $shm_probe("AC"); 
        end  
      `endif 

      if ( $test$plusargs ( "vcd" ) )  begin 
        $dumpfile("out.vcd"); 
        $dumpvars(0,test_scripts_FULLSCAN_mac_unit_atpg ); 
      end  

      DATAFILE = 0; 
      sim_setup; 

      `ifdef MISCOMPAREDEBUG 
        diag_debug = 1'b0; 
        if ( $value$plusargs ( "MISCOMPAREDEBUGFILE=%s", DIAG_DEBUG_FILE )) begin 
          DIAG_DATAID = $fopen ( DIAG_DEBUG_FILE, "r" ); 
          if ( DIAG_DATAID ) begin 
            diag_debug = 1'b1; 
            $fclose ( DIAG_DATAID ); 
          end  
          else $display ( "\nERROR (TVE-951): Failed to open the file: Diagnostic 'MISCOMPAREDEBUGFILE' %0s. \n", DIAG_DEBUG_FILE ); 
        end  
      `endif  

      num_files = 0; 
      for ( TID = 1; TID <= 99; TID = TID + 1 ) begin 
        $sformat ( TESTFILE, "TESTFILE%0d=%s", TID, "%s" ); 
        if ( $value$plusargs ( TESTFILE, DATAFILE )) begin 
          DATAID = $fopen ( DATAFILE, "r" ); 
          if ( DATAID )  begin 
            sim_vector_file; 
            num_files = num_files + 1; 
          end  
          else $display ( "\nERROR (TVE-951): Failed to open the file: %0s. \n", DATAFILE ); 
        end  
      end  

      if ( FAILSETID )  $fclose ( FAILSETID ); 

      if ( DATAFILE )  begin
        $display ( "\nINFO (TVE-209): Cumulative Results: " ); 
        $display ( "                      Number of Files Simulated:  %0d ", num_files ); 
        $display ( "                      Total Number of Cycles:     %0d ", total_cycles ); 
        $display ( "                      Total Number of Tests:      %0d ", total_num_tests ); 
        $display ( "                        - Total Passed Tests:     %0d ", total_num_tests - total_num_failed_tests ); 
        $display ( "                        - Total Failed Tests:     %0d ", total_num_failed_tests ); 
        $display ( "                      Total Number of Compares:   %0.0f ", total_good_compares + total_miscompares ); 
        $display ( "                        - Total Good Compares:    %0.0f ", total_good_compares ); 
        $display ( "                        - Total Miscompares:      %0.0f \n", total_miscompares ); 
      end  
      else $display ( "\nWARNING (TVE-661): No input data files found. The data file must be specified using +TESTFILE1=<string>, +TESTFILE2=<string>, ... The +TESTFILEn=<string> keyword is an NC-Sim command. \n" ); 

      $finish; 

    end  

//***************************************************************************//
//                     DEFINE SIMULATION SETUP PROCEDURE                     //
//***************************************************************************//

  task sim_setup; 
    begin 

      total_good_compares = 0; 
      total_miscompares = 0; 
      miscompare_limit = 0; 
      total_num_tests = 0; 
      total_num_failed_tests = 0; 
      total_cycles = 0; 
      SOD = ""; 
      EOD = ""; 
      START = 0; 
      NUM_SHIFTS = 0; 
      MAX = 1; 

      sim_heart = 1'b0; 
      sim_range = 1'b1; 
      sim_trace = 1'b0; 
      sim_debug = 1'b0; 
      sim_more_debug = 1'b0; 

      global_term = 1'bZ; 

      failset = 1'b0; 
      FAILSETID = 0; 

      CYCLE = 0; 
      SCANCYCLE = 0; 
      SERIALCYCLE = 0; 
      SEQNUM = 0; 
      name_POs [1] = "acc[0]";      // pinName = acc[0]; 
      name_POs [2] = "acc[10]";      // pinName = acc[10]; 
      name_POs [3] = "acc[11]";      // pinName = acc[11]; 
      name_POs [4] = "acc[12]";      // pinName = acc[12]; 
      name_POs [5] = "acc[13]";      // pinName = acc[13]; 
      name_POs [6] = "acc[14]";      // pinName = acc[14]; 
      name_POs [7] = "acc[15]";      // pinName = acc[15]; 
      name_POs [8] = "acc[16]";      // pinName = acc[16]; 
      name_POs [9] = "acc[17]";      // pinName = acc[17]; 
      name_POs [10] = "acc[18]";      // pinName = acc[18]; 
      name_POs [11] = "acc[19]";      // pinName = acc[19]; 
      name_POs [12] = "acc[1]";      // pinName = acc[1]; 
      name_POs [13] = "acc[20]";      // pinName = acc[20]; 
      name_POs [14] = "acc[21]";      // pinName = acc[21]; 
      name_POs [15] = "acc[22]";      // pinName = acc[22]; 
      name_POs [16] = "acc[23]";      // pinName = acc[23]; 
      name_POs [17] = "acc[24]";      // pinName = acc[24]; 
      name_POs [18] = "acc[25]";      // pinName = acc[25]; 
      name_POs [19] = "acc[26]";      // pinName = acc[26]; 
      name_POs [20] = "acc[27]";      // pinName = acc[27]; 
      name_POs [21] = "acc[28]";      // pinName = acc[28]; 
      name_POs [22] = "acc[29]";      // pinName = acc[29]; 
      name_POs [23] = "acc[2]";      // pinName = acc[2]; 
      name_POs [24] = "acc[30]";      // pinName = acc[30]; 
      name_POs [25] = "acc[31]";      // pinName = acc[31]; 
      name_POs [26] = "acc[3]";      // pinName = acc[3]; 
      name_POs [27] = "acc[4]";      // pinName = acc[4]; 
      name_POs [28] = "acc[5]";      // pinName = acc[5]; 
      name_POs [29] = "acc[6]";      // pinName = acc[6]; 
      name_POs [30] = "acc[7]";      // pinName = acc[7]; 
      name_POs [31] = "acc[8]";      // pinName = acc[8]; 
      name_POs [32] = "acc[9]";      // pinName = acc[9]; 
      name_POs [33] = "scan_out";      // pinName = scan_out;  tf =  SO  ; 



      if ( $test$plusargs ( "MODUS_DEBUG" ) )  sim_trace = 1'b1; 

      if ( $test$plusargs ( "HEARTBEAT" ) )  sim_heart = 1'b1; 

      if ( $value$plusargs ( "START_RANGE=%s", SOD ) )  sim_range = 1'b0; 

      if ( $value$plusargs ( "END_RANGE=%s", EOD ) ); 

      if ( $value$plusargs ( "miscompare_limit=%0f", miscompare_limit ) ); 

      if ( $test$plusargs ( "FAILSET" ) )  failset = 1'b1; 

      stim_PIs = {22{1'bX}};   
      stim_CIs = 22'bXX0X1XXXXXXXXXXXXXXXXX; 
      meas_POs = {33{1'bX}};   
      stim_CR_1 = {32{1'b0}};   
      part_S_CR_1_TM_1 = {32{1'bZ}};   
      meas_OR_1 = {32{1'bX}};   

    end  
  endtask  

//***************************************************************************//
//                          FAILSET SETUP PROCEDURE                          //
//***************************************************************************//

  task failset_setup; 
    begin 

      $sformat ( FAILSET, "%0s_FAILSET", DATAFILE ); 
      FAILSETID = $fopen ( FAILSET, "w" ); 
      if ( ! FAILSETID ) 
        $display ( "\nERROR (TVE-951): Failed to open the file: %0s. \n", FAILSET ); 

    end  
  endtask 

//***************************************************************************//
//                           SET UP FOR SIMULATION                           //
//***************************************************************************//

  task sim_vector_file; 
    begin 

      CYCLE = 0; 
      SCANCYCLE = 0; 
      SERIALCYCLE = 0; 
      good_compares = 0; 
      miscompares = 0; 
      measure_current = 0; 
      test_num = 0; 
      test_num_prev = 0; 
      failed_test_num = 0; 
      num_tests = 0; 
      num_failed_tests = 0; 
      scan_num = 0; 
      overlap = 0; 
      repeat_depth = 0; 
      repeat_heart = 1000; 


      $display ( "\nINFO (TVE-200): Simulating vector file: %0s ", DATAFILE ); 

      $display ( "\nINFO (TVE-189): Design:  mac_unit   Test Mode:  FULLSCAN   InExperiment:  mac_unit_atpg " ); 
      start_of_current_line = $ftell ( DATAID ); 
      line_number = 1; 
      rc_read = $fscanf ( DATAID, "%d", CMD ); 
      while ( rc_read > 0 ) begin 

        cmd_code; 

        if ( rc_read > 0 )  begin 
          if ( sim_range )  begin 
            if (( miscompare_limit > 0 ) & ( miscompares > miscompare_limit ))  begin 
              sim_range = 1'b0; 
              if ( overlap )  num_tests = num_tests - 1; 
              $display ( "\nINFO (TVE-207): The miscompare limit (+miscompare_limit) of %0.0f has been reached. ", miscompare_limit ); 
            end  
            if ( EOD == pattern )  begin 
              sim_range = 1'b0; 
            end  
          end  
          start_of_current_line = $ftell ( DATAID ); 
          rc_read = $fscanf ( DATAID, "%d", CMD ); 
          if ( rc_read <= 0 )  begin 
            rc_read = $fgets ( COMMENT, DATAID ); 
            if ( rc_read > 0 )  bad_cmd_code; 
            else  line_number = 0; 
          end  
        end  
      end  

      if ( line_number == 0 )  begin
        $display ( "\nINFO (TVE-201): Simulation complete on vector file: %0s ", DATAFILE ); 
        $display ( "\nINFO (TVE-210): Results for vector file: %0s ", DATAFILE ); 
        $display ( "                      Number of Cycles:           %0d ", CYCLE ); 
        $display ( "                      Number of Tests:            %0d ", num_tests ); 
        $display ( "                        - Passed Tests:           %0d ", num_tests - num_failed_tests ); 
        $display ( "                        - Failed Tests:           %0d ", num_failed_tests ); 
        $display ( "                      Number of Compares:         %0.0f ", good_compares + miscompares ); 
        $display ( "                        - Good Compares:          %0.0f ", good_compares ); 
        $display ( "                        - Miscompares:            %0.0f ", miscompares ); 
        $display ( "                      Time:                       %t \n", $time ); 
      end  

      $fclose ( DATAID ); 

      total_good_compares = total_good_compares + good_compares; 

      total_miscompares = total_miscompares + miscompares; 

      total_num_tests = total_num_tests + num_tests; 

      total_num_failed_tests = total_num_failed_tests + num_failed_tests; 

      total_cycles = total_cycles + CYCLE; 

    end  
  endtask  

//***************************************************************************//
//                           DEFINE TEST PROCEDURE                           //
//***************************************************************************//

  task test_cycle; 
    begin 

      CYCLE = CYCLE + 1; 
      SERIALCYCLE = SERIALCYCLE + 1; 
     #0.000000;        // 0.000000 ns;  From the start of the cycle.
      part_PIs [1] = stim_PIs [1];      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [2] = stim_PIs [2];      // pinName = clear; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [4] = stim_PIs [4];      // pinName = en; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [6] = stim_PIs [6];      // pinName = scan_in;  tf =  SI  ; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [7] = stim_PIs [7];      // pinName = w[0]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [8] = stim_PIs [8];      // pinName = w[1]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [9] = stim_PIs [9];      // pinName = w[2]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [10] = stim_PIs [10];      // pinName = w[3]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [11] = stim_PIs [11];      // pinName = w[4]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [12] = stim_PIs [12];      // pinName = w[5]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [13] = stim_PIs [13];      // pinName = w[6]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [14] = stim_PIs [14];      // pinName = w[7]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [15] = stim_PIs [15];      // pinName = x[0]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [16] = stim_PIs [16];      // pinName = x[1]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [17] = stim_PIs [17];      // pinName = x[2]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [18] = stim_PIs [18];      // pinName = x[3]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [19] = stim_PIs [19];      // pinName = x[4]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [20] = stim_PIs [20];      // pinName = x[5]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [21] = stim_PIs [21];      // pinName = x[6]; testOffset = 0.000000;  scanOffset = 0.000000;  
      part_PIs [22] = stim_PIs [22];      // pinName = x[7]; testOffset = 0.000000;  scanOffset = 0.000000;  
     #8.000000;        // 8.000000 ns;  From the start of the cycle.
      part_PIs [3] = stim_PIs [3];      // pinName = clk;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
      part_PIs [5] = stim_PIs [5];      // pinName = rst_n;  tf = +SC  ; testOffset = 8.000000;  scanOffset = 0.000000;  
     #8.000000;        // 16.000000 ns;  From the start of the cycle.
      part_PIs [3] = stim_CIs [3];      // pinName = clk;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
      part_PIs [5] = stim_CIs [5];      // pinName = rst_n;  tf = +SC  ; testOffset = 8.000000;  scanOffset = 0.000000;  
     #56.000000;        // 72.000000 ns;  From the start of the cycle.

      for ( POnum = 1; POnum <= 33; POnum = POnum + 1 ) begin 
        if (( part_POs [ POnum ] !== meas_POs [ POnum ] ) & ( meas_POs [ POnum ] !== 1'bX )) begin 
          if ( test_num != failed_test_num )  begin 
            num_failed_tests = num_failed_tests + 1; 
            failed_test_num = test_num; 
          end  
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-650): PO miscompare at Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t ", test_num, PATTERN, CYCLE, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   On PO: %0s   ", meas_POs [ POnum ], part_POs [ POnum ], name_POs [ POnum ] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "mac_unit", name_POs [ POnum ], PATTERN, -1, part_POs [ POnum ] ); 
          end  
        end  
        else if ( meas_POs [ POnum ] !== 1'bX )  good_compares = good_compares + 1; 
      end  
     #8.000000;        // 80.000000 ns;  From the start of the cycle.
      meas_POs = {33{1'bX}}; 

    end  
  endtask  

//***************************************************************************//
//                       DEFINE SCAN PRECOND PROCEDURE                       //
//***************************************************************************//

  task Scan_Preconditioning_Sequence_TM_1_SEQ_1_SOP_1; 
    begin 

      PROCESSNAME = "SCAN PRECONDITIONING (Scan_Preconditioning_Sequence)";
      stim_PIs [1] = 1'b1;      // pinName = SE;  tf = +SE  ; testOffset = 0.000000;  scanOffset = 0.000000;  

      test_cycle; 
      PROCESSNAME = "";
      PROCESSNAME = "";

    end  
  endtask  

//***************************************************************************//
//                      DEFINE SCAN SEQUENCE PROCEDURE                       //
//***************************************************************************//

  task Scan_Sequence_TM_1_SEQ_2_SOP_1; 
    begin 

      PROCESSNAME = "SCAN SEQUENCE (Scan_Sequence)";
      if ( overlap )  test_num = test_num - 1; 
      SERIALCYCLE = SERIALCYCLE + MAX; 
      CYCLE = CYCLE + 1; 
     #0.000000;        // 0.000000 ns;  From the start of the cycle.

      for ( SCANCYCLE = 1; SCANCYCLE <= MAX; SCANCYCLE = SCANCYCLE + 1 ) begin 

        if (( part_M_OR_1_TM_1 [ 0 + SCANCYCLE ] !== meas_OR_1 [ 0 + SCANCYCLE ] ) & ( meas_OR_1 [ 0 + SCANCYCLE ] !== 1'bX )) begin      // pinName = scan_out;  tf =  SO  ; 
          if ( test_num != failed_test_num )  begin 
            num_failed_tests = num_failed_tests + 1; 
            failed_test_num = test_num; 
          end  
          miscompares = miscompares + 1; 
          $display ( "\nWARNING (TVE-660): Parallel scan miscompare at Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t ", test_num, PATTERN, CYCLE, $time ); 
          $display ( "           Expected: %0b   Simulated: %0b   Observe Register (OR) = 1;   Measured on Scan Cycle: %0d   Feeds Scan Out: %0s   ", meas_OR_1 [ 0 + SCANCYCLE ], part_M_OR_1_TM_1 [ 0 + SCANCYCLE ], SCANCYCLE + 0, name_POs [33] ); 

          if (( failset ) & ( FAILSETID == 0 ))  failset_setup; 
          if ( FAILSETID ) begin 
            $fdisplay ( FAILSETID, " Chip %0s pad %0s pattern %0s position %0d value %0b ", "mac_unit", name_POs [33], PATTERN, SCANCYCLE, part_M_OR_1_TM_1 [ 0 + SCANCYCLE ] ); 
          end  
        end  
        else  begin 
          if ( meas_OR_1 [ 0 + SCANCYCLE ] !== 1'bX )  begin 
            good_compares = good_compares + 1;
          end 
        end 
      end  
     #0.000000;        // 0.000000 ns;  From the start of the cycle.
      part_S_CR_1_TM_1 [1:32] = stim_CR_1 [1:32]; 
     #16.000000;        // 16.000000 ns;  From the start of the cycle.
      part_PIs [3] = 1'b1;      // pinName = clk;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #8.000000;        // 24.000000 ns;  From the start of the cycle.
      part_PIs [3] = 1'b0;      // pinName = clk;  tf = -ES  ; testOffset = 8.000000;  scanOffset = 16.000000;  
     #56.000000;        // 80.000000 ns;  From the start of the cycle.
      part_S_CR_1_TM_1 = {32{1'bZ}};   
     #0; 
      meas_OR_1 = {32{1'bX}};   
      stim_CR_1 = {32{1'b0}};   
      stim_PIs = part_PIs; 
      SCANCYCLE = 0; 
      NUM_SHIFTS = 0; 
      if ( overlap )  test_num = test_num + 1; 
      PROCESSNAME = "";

    end  
  endtask  

//***************************************************************************//
//                 READ COMMANDS AND DATA AND RUN SIMULATION                 //
//***************************************************************************//

  task cmd_code; 
    begin 

      if ( sim_trace )  $display ( "\nCommand code:  %0d ", CMD ); 

      case ( CMD ) 

        000: begin 
          rc_read = 0;  // This will stop execution 
          line_number = line_number + 1; 
        end  

        100: begin 
          rc_read = $fgets ( COMMENT, DATAID ); 
          if ( rc_read > 0 )  begin 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
          end  
          line_number = line_number + 1; 
        end  

        104: begin 
          rc_read = $fgets ( PROCESSNAME, DATAID ); 
          if ( rc_read > 0 )  begin 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, PROCESSNAME ); 
          end  
          line_number = line_number + 1; 
        end  

        110: begin 
          rc_read = $fgets ( COMMENT, DATAID ); 
          if ( rc_read > 0 )  begin 
            $display ( "\n %0s ", COMMENT ); 
          end  
          else  begin 
            $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
            $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
          end  
          line_number = line_number + 1; 
        end  

        151: begin 
          test_num_prev = test_num; 
          rc_read = $fscanf ( DATAID, "%d", test_num ); 
          if ( rc_read > 0 )  begin 
            if (( test_num != test_num_prev ) && ( sim_range ))  num_tests = num_tests + 1; 
          end  
          else  bad_cmd_code; 

          rc_read = $fscanf ( DATAID, "%d", scan_num ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 

          rc_read = $fscanf ( DATAID, "%d", overlap ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 

          line_number = line_number + 1; 
        end  

        200: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", stim_PIs [1:22] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        201: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", stim_CIs [1:22] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        202: begin 
          if ( rc_read > 0 )  begin 
            rc_read = $fscanf ( DATAID, "%b", meas_POs [1:33] ); 
            if ( rc_read <= 0 )  bad_cmd_code; 
            line_number = line_number + 1; 
          end  
        end  

        203: begin 
          rc_read = $fscanf ( DATAID, "%b", global_term ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        300: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SCANNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SCANNUM ) 

                    1: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", stim_CR_1 [1:32] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                  endcase  
                end  
              end  

            endcase  
          end  
        end  

        301: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SCANNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SCANNUM ) 

                    1: begin 

                      if ( rc_read > 0 )  begin 
                        rc_read = $fscanf ( DATAID, "%b", meas_OR_1 [1:32] ); 
                        if ( rc_read <= 0 )  bad_cmd_code; 
                        line_number = line_number + 1; 
                      end  
                    end  

                  endcase  
                end  
              end  

            endcase  
          end  
        end  

        400: begin 
          if ( sim_range )  test_cycle; 
          line_number = line_number + 1; 
        end  

        500: begin 
          repeat_depth = repeat_depth + 1; 
          rc_read = $fscanf ( DATAID, "%d", num_repeats [repeat_depth] ); 
          if ( rc_read > 0 )  begin 
            start_of_repeat[repeat_depth] = $ftell ( DATAID ); 
          end  
          else  bad_cmd_code; 
          if ((sim_range & sim_heart) && repeat_heart) 
            $display ( "\nINFO (TVE-202): Simulating Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t  Tests Passed %0d of %0d, Failed %0d.  Start of %0d cycles of a repeat loop.", test_num, pattern, CYCLE + 1, $time, num_tests - num_failed_tests, num_tests, num_failed_tests, num_repeats [repeat_depth] ); 
          line_number = line_number + 1; 
        end  

        501: begin 
          num_repeats [repeat_depth] = num_repeats [repeat_depth] - 1; 
          if ( num_repeats [repeat_depth] )  begin 
            if ((sim_range & sim_heart) && repeat_heart && (num_repeats [repeat_depth] % repeat_heart == 0 )) 
              $display ( "\nINFO (TVE-202): Simulating Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t  Tests Passed %0d of %0d, Failed %0d.  Number of cycles remaining in this repeat loop is %0d.", test_num, pattern, CYCLE + 1, $time, num_tests - num_failed_tests, num_tests, num_failed_tests, num_repeats [repeat_depth] ); 
            rc_read = $fseek ( DATAID, start_of_repeat [repeat_depth], 0 ); 
            rc_read = 1; 
            fseek_offset = $ftell ( DATAID ); 
            if ( fseek_offset != start_of_repeat [repeat_depth] )  begin 
              $display ( "\nERROR (TVE-956): A Verilog simulator limitation in the fseek routine has been reached.  The size of the Verilog Data file is so big that it can not support branching using fseek in the Verilog simulator.  Any branching after 9,223,372,036,854,775,807 (0x7fffffffffffffff) bytes of data will not run correctly under the Verilog simulator.  It is recommended that you break up the Verilog Data file using the keyword maxvectorsperfile.  The Verilog Data file:  %0s  \n", DATAFILE ); 
              rc_read = 0;  // This will stop execution 
            end  
          end  
          else  repeat_depth = repeat_depth - 1; 
          line_number = line_number + 1; 
        end  

        600: begin 
          rc_read = $fscanf ( DATAID, "%d", MODENUM ); 
          if ( rc_read <= 0 )  bad_cmd_code; 
          else  begin 

            case ( MODENUM ) 

              1: begin 
                rc_read = $fscanf ( DATAID, "%d", SEQNUM ); 
                if ( rc_read <= 0 )  bad_cmd_code; 
                else  begin 

                  case ( SEQNUM ) 

                    1: begin 
                      rc_read = $fscanf ( DATAID, "%d", MAX ); 
                      if ( rc_read > 0 )  begin 
                        if ( sim_range )  Scan_Preconditioning_Sequence_TM_1_SEQ_1_SOP_1; 
                      end  
                      else  bad_cmd_code; 
                      line_number = line_number + 1; 
                    end  

                    2: begin 
                      rc_read = $fscanf ( DATAID, "%d", MAX ); 
                      if ( rc_read > 0 )  begin 
                        if ( sim_range )  Scan_Sequence_TM_1_SEQ_2_SOP_1; 
                      end  
                      else  bad_cmd_code; 
                      line_number = line_number + 1; 
                    end  

                  endcase  
                end  
              end 

            endcase  
          end  
        end  

        900: begin 
          rc_read = $fscanf ( DATAID, "%s", pattern ); 
          if ( rc_read > 0 )  begin 
            if ( SOD == pattern )  begin 
              sim_range = 1'b1; 
            end  
            if (( sim_range ) & ( scan_num > 0 ))  begin 
              if ( overlap )  $display ( "\nINFO (TVE-211): Simulating Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t  Relative Scan: %0d  Overlap Tests %0d and %0d.  Tests Passed %0d of %0d, Failed %0d. ", test_num - 1, pattern, CYCLE + 1, $time, scan_num, test_num - 1, test_num, num_tests - num_failed_tests - 1, num_tests - 1, num_failed_tests ); 
              else  $display ( "\nINFO (TVE-211): Simulating Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t  Relative Scan: %0d  Tests Passed %0d of %0d, Failed %0d. ", test_num, pattern, CYCLE + 1, $time, scan_num, num_tests - num_failed_tests, num_tests, num_failed_tests ); 
              scan_num = 0; 
            end  
            else if ( sim_range & sim_heart )  begin 
              $display ( "\nINFO (TVE-202): Simulating Test: %0d  Odometer: %0s  Relative Cycle: %0d  Time: %0t  Tests Passed %0d of %0d, Failed %0d. ", test_num, pattern, CYCLE + 1, $time, num_tests - num_failed_tests, num_tests, num_failed_tests ); 
            end  
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        901: begin 
          rc_read = $fscanf ( DATAID, "%s", PATTERN ); 
          if ( rc_read > 0 )  begin 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        903: begin 
          measure_current = measure_current + 1; 
          line_number = line_number + 1; 
        end  

        904: begin 
          rc_read = $fscanf ( DATAID, "%s", eventID ); 
          if ( rc_read > 0 )  begin 
            `ifdef MISCOMPAREDEBUG 
              if ( diag_debug ) begin 
                $processSimulationDebugFile ( DIAG_DEBUG_FILE, "mac_unit_inst", eventID ); 
              end 
            `endif 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  

        905: begin 
          rc_read = $fscanf ( DATAID, "%s", eventID ); 
          if ( rc_read > 0 )  begin 
            `ifdef MISCOMPAREDEBUG 
              if ( diag_debug ) begin 
                $processSimulationDebugFile ( DIAG_DEBUG_FILE, "mac_unit_inst", eventID ); 
              end 
            `endif 
          end  
          else  bad_cmd_code; 
          line_number = line_number + 1; 
        end  


        default: begin 
          bad_cmd_code; 
          rc_read = 0;  // This will stop execution 
          line_number = line_number + 1; 
        end  

      endcase  

    end  
  endtask  

//***************************************************************************//
//                          PRINT BAD CMD CODE DATA                          //
//***************************************************************************//

  task bad_cmd_code; 
    begin 

      $display ( "\nERROR (TVE-998): Unrecognizable data at line %0.0f in file: %0s \n", line_number, DATAFILE ); 
      start_of_current_line = $ftell ( DATAID ); 
      rc_read = $fgets ( COMMENT, DATAID ); 
      $display ( "  Command code = %0d, Unrecognized data = %0s \n", CMD, COMMENT ); 
      rc_read = 0;  // This will stop execution 

    end  
  endtask  

  endmodule 
