module tt_um_pettit_microcpu_7t (clk,
    rst_n,
    ui_in,
    uo_out);
 input clk;
 input rst_n;
 input [7:0] ui_in;
 output [7:0] uo_out;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire _154_;
 wire _155_;
 wire _156_;
 wire _157_;
 wire _158_;
 wire _159_;
 wire _160_;
 wire _161_;
 wire _162_;
 wire _163_;
 wire _164_;
 wire _165_;
 wire _166_;
 wire _167_;
 wire _168_;
 wire _169_;
 wire _170_;
 wire _171_;
 wire _172_;
 wire _173_;
 wire _174_;
 wire _175_;
 wire _176_;
 wire _177_;
 wire _178_;
 wire _179_;
 wire _180_;
 wire _181_;
 wire _182_;
 wire _183_;
 wire _184_;
 wire _185_;
 wire _186_;
 wire _187_;
 wire _188_;
 wire _189_;
 wire _190_;
 wire _191_;
 wire _192_;
 wire _193_;
 wire _194_;
 wire _195_;
 wire _196_;
 wire _197_;
 wire _198_;
 wire _199_;
 wire _200_;
 wire _201_;
 wire _202_;
 wire _203_;
 wire _204_;
 wire _205_;
 wire _206_;
 wire _207_;
 wire _208_;
 wire _209_;
 wire _210_;
 wire _211_;
 wire _212_;
 wire _213_;
 wire _214_;
 wire _215_;
 wire _216_;
 wire _217_;
 wire _218_;
 wire _219_;
 wire _220_;
 wire _221_;
 wire _222_;
 wire _223_;
 wire _224_;
 wire _225_;
 wire _226_;
 wire _227_;
 wire \a[0] ;
 wire \a[1] ;
 wire \a[2] ;
 wire \a[3] ;
 wire \a_next[3] ;
 wire c;
 wire c_next;
 wire \inc[3] ;
 wire \ins[0] ;
 wire \ins[1] ;
 wire \ins[2] ;
 wire jt;
 wire k;
 wire kp;
 wire \pc[0] ;
 wire \pc[10] ;
 wire \pc[11] ;
 wire \pc[1] ;
 wire \pc[2] ;
 wire \pc[3] ;
 wire \pc[4] ;
 wire \pc[5] ;
 wire \pc[6] ;
 wire \pc[7] ;
 wire \pc[8] ;
 wire \pc[9] ;
 wire pend;
 wire \ph[0] ;
 wire \ph[1] ;
 wire \r0[0] ;
 wire \r0[1] ;
 wire \r0[2] ;
 wire \r0[3] ;
 wire \r1[0] ;
 wire \r1[1] ;
 wire \r1[2] ;
 wire \r1[3] ;
 wire \r2[0] ;
 wire \r2[1] ;
 wire \r2[2] ;
 wire \r2[3] ;
 wire \r3[0] ;
 wire \r3[1] ;
 wire \r3[2] ;
 wire \r3[3] ;
 wire z;
 wire z_next;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire clk_regs;
 wire clknet_leaf_0_clk;
 wire clknet_leaf_1_clk;
 wire clknet_leaf_2_clk;
 wire clknet_leaf_3_clk;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire clknet_0_clk_regs;
 wire clknet_3_0__leaf_clk_regs;
 wire clknet_3_1__leaf_clk_regs;
 wire clknet_3_2__leaf_clk_regs;
 wire clknet_3_3__leaf_clk_regs;
 wire clknet_3_4__leaf_clk_regs;
 wire clknet_3_5__leaf_clk_regs;
 wire clknet_3_6__leaf_clk_regs;
 wire clknet_3_7__leaf_clk_regs;
 wire delaynet_0_clk;
 wire delaynet_1_clk;
 wire delaynet_2_clk;
 wire delaynet_3_clk;
 wire delaynet_4_clk;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;

 sg13cmos5l7t_decap_9 FILLER_0_1 ();
 sg13cmos5l7t_decap_9 FILLER_0_10 ();
 sg13cmos5l7t_decap_6 FILLER_0_101 ();
 sg13cmos5l7t_fill_1 FILLER_0_107 ();
 sg13cmos5l7t_decap_9 FILLER_0_110 ();
 sg13cmos5l7t_decap_9 FILLER_0_119 ();
 sg13cmos5l7t_decap_3 FILLER_0_128 ();
 sg13cmos5l7t_decap_3 FILLER_0_141 ();
 sg13cmos5l7t_decap_6 FILLER_0_146 ();
 sg13cmos5l7t_fill_2 FILLER_0_152 ();
 sg13cmos5l7t_decap_6 FILLER_0_159 ();
 sg13cmos5l7t_fill_2 FILLER_0_165 ();
 sg13cmos5l7t_decap_9 FILLER_0_19 ();
 sg13cmos5l7t_decap_6 FILLER_0_28 ();
 sg13cmos5l7t_fill_2 FILLER_0_34 ();
 sg13cmos5l7t_decap_9 FILLER_0_38 ();
 sg13cmos5l7t_decap_6 FILLER_0_47 ();
 sg13cmos5l7t_fill_2 FILLER_0_53 ();
 sg13cmos5l7t_decap_9 FILLER_0_59 ();
 sg13cmos5l7t_decap_9 FILLER_0_74 ();
 sg13cmos5l7t_decap_9 FILLER_0_83 ();
 sg13cmos5l7t_fill_1 FILLER_0_92 ();
 sg13cmos5l7t_decap_9 FILLER_10_1 ();
 sg13cmos5l7t_decap_3 FILLER_10_10 ();
 sg13cmos5l7t_decap_3 FILLER_10_102 ();
 sg13cmos5l7t_fill_1 FILLER_10_105 ();
 sg13cmos5l7t_decap_3 FILLER_10_113 ();
 sg13cmos5l7t_fill_1 FILLER_10_116 ();
 sg13cmos5l7t_fill_2 FILLER_10_13 ();
 sg13cmos5l7t_fill_2 FILLER_10_137 ();
 sg13cmos5l7t_decap_6 FILLER_10_160 ();
 sg13cmos5l7t_fill_1 FILLER_10_166 ();
 sg13cmos5l7t_fill_1 FILLER_10_36 ();
 sg13cmos5l7t_fill_2 FILLER_10_42 ();
 sg13cmos5l7t_fill_1 FILLER_10_70 ();
 sg13cmos5l7t_decap_6 FILLER_11_1 ();
 sg13cmos5l7t_fill_1 FILLER_11_116 ();
 sg13cmos5l7t_fill_1 FILLER_11_127 ();
 sg13cmos5l7t_fill_1 FILLER_11_13 ();
 sg13cmos5l7t_fill_2 FILLER_11_132 ();
 sg13cmos5l7t_fill_1 FILLER_11_142 ();
 sg13cmos5l7t_fill_1 FILLER_11_150 ();
 sg13cmos5l7t_decap_6 FILLER_11_159 ();
 sg13cmos5l7t_fill_2 FILLER_11_165 ();
 sg13cmos5l7t_fill_2 FILLER_11_33 ();
 sg13cmos5l7t_fill_1 FILLER_11_40 ();
 sg13cmos5l7t_decap_3 FILLER_11_45 ();
 sg13cmos5l7t_fill_1 FILLER_11_7 ();
 sg13cmos5l7t_fill_1 FILLER_11_73 ();
 sg13cmos5l7t_fill_1 FILLER_11_76 ();
 sg13cmos5l7t_fill_2 FILLER_11_85 ();
 sg13cmos5l7t_fill_1 FILLER_11_90 ();
 sg13cmos5l7t_fill_1 FILLER_11_96 ();
 sg13cmos5l7t_decap_6 FILLER_12_1 ();
 sg13cmos5l7t_decap_3 FILLER_12_120 ();
 sg13cmos5l7t_fill_2 FILLER_12_132 ();
 sg13cmos5l7t_decap_6 FILLER_12_160 ();
 sg13cmos5l7t_fill_1 FILLER_12_166 ();
 sg13cmos5l7t_fill_2 FILLER_12_20 ();
 sg13cmos5l7t_fill_1 FILLER_12_31 ();
 sg13cmos5l7t_fill_2 FILLER_12_51 ();
 sg13cmos5l7t_decap_3 FILLER_12_57 ();
 sg13cmos5l7t_fill_1 FILLER_12_7 ();
 sg13cmos5l7t_decap_3 FILLER_12_74 ();
 sg13cmos5l7t_decap_6 FILLER_13_1 ();
 sg13cmos5l7t_fill_2 FILLER_13_108 ();
 sg13cmos5l7t_fill_1 FILLER_13_150 ();
 sg13cmos5l7t_decap_6 FILLER_13_160 ();
 sg13cmos5l7t_fill_1 FILLER_13_166 ();
 sg13cmos5l7t_decap_3 FILLER_13_39 ();
 sg13cmos5l7t_fill_1 FILLER_13_68 ();
 sg13cmos5l7t_fill_1 FILLER_13_7 ();
 sg13cmos5l7t_fill_2 FILLER_13_83 ();
 sg13cmos5l7t_fill_1 FILLER_13_93 ();
 sg13cmos5l7t_decap_6 FILLER_14_1 ();
 sg13cmos5l7t_fill_2 FILLER_14_109 ();
 sg13cmos5l7t_fill_1 FILLER_14_134 ();
 sg13cmos5l7t_fill_1 FILLER_14_154 ();
 sg13cmos5l7t_decap_6 FILLER_14_160 ();
 sg13cmos5l7t_fill_1 FILLER_14_166 ();
 sg13cmos5l7t_fill_2 FILLER_14_49 ();
 sg13cmos5l7t_fill_2 FILLER_14_7 ();
 sg13cmos5l7t_decap_3 FILLER_14_72 ();
 sg13cmos5l7t_fill_1 FILLER_14_75 ();
 sg13cmos5l7t_decap_6 FILLER_15_1 ();
 sg13cmos5l7t_decap_6 FILLER_15_159 ();
 sg13cmos5l7t_fill_2 FILLER_15_165 ();
 sg13cmos5l7t_fill_2 FILLER_15_63 ();
 sg13cmos5l7t_fill_1 FILLER_15_68 ();
 sg13cmos5l7t_fill_1 FILLER_15_7 ();
 sg13cmos5l7t_decap_6 FILLER_16_1 ();
 sg13cmos5l7t_decap_3 FILLER_16_128 ();
 sg13cmos5l7t_decap_6 FILLER_16_160 ();
 sg13cmos5l7t_fill_1 FILLER_16_166 ();
 sg13cmos5l7t_fill_1 FILLER_16_29 ();
 sg13cmos5l7t_fill_1 FILLER_16_42 ();
 sg13cmos5l7t_fill_2 FILLER_16_67 ();
 sg13cmos5l7t_fill_1 FILLER_16_7 ();
 sg13cmos5l7t_fill_1 FILLER_16_79 ();
 sg13cmos5l7t_decap_9 FILLER_17_1 ();
 sg13cmos5l7t_fill_2 FILLER_17_146 ();
 sg13cmos5l7t_decap_6 FILLER_17_150 ();
 sg13cmos5l7t_decap_6 FILLER_17_160 ();
 sg13cmos5l7t_fill_1 FILLER_17_166 ();
 sg13cmos5l7t_fill_2 FILLER_17_29 ();
 sg13cmos5l7t_decap_3 FILLER_17_45 ();
 sg13cmos5l7t_decap_3 FILLER_17_84 ();
 sg13cmos5l7t_fill_2 FILLER_17_87 ();
 sg13cmos5l7t_decap_6 FILLER_18_1 ();
 sg13cmos5l7t_decap_6 FILLER_18_160 ();
 sg13cmos5l7t_fill_1 FILLER_18_166 ();
 sg13cmos5l7t_decap_3 FILLER_18_60 ();
 sg13cmos5l7t_fill_2 FILLER_18_63 ();
 sg13cmos5l7t_fill_1 FILLER_18_7 ();
 sg13cmos5l7t_decap_3 FILLER_18_93 ();
 sg13cmos5l7t_fill_1 FILLER_18_96 ();
 sg13cmos5l7t_decap_9 FILLER_19_1 ();
 sg13cmos5l7t_fill_1 FILLER_19_117 ();
 sg13cmos5l7t_fill_1 FILLER_19_126 ();
 sg13cmos5l7t_decap_6 FILLER_19_160 ();
 sg13cmos5l7t_fill_1 FILLER_19_166 ();
 sg13cmos5l7t_fill_1 FILLER_19_73 ();
 sg13cmos5l7t_decap_9 FILLER_1_1 ();
 sg13cmos5l7t_fill_2 FILLER_1_10 ();
 sg13cmos5l7t_decap_9 FILLER_1_101 ();
 sg13cmos5l7t_fill_2 FILLER_1_126 ();
 sg13cmos5l7t_decap_3 FILLER_1_136 ();
 sg13cmos5l7t_fill_1 FILLER_1_139 ();
 sg13cmos5l7t_decap_3 FILLER_1_144 ();
 sg13cmos5l7t_fill_1 FILLER_1_147 ();
 sg13cmos5l7t_fill_2 FILLER_1_150 ();
 sg13cmos5l7t_decap_6 FILLER_1_160 ();
 sg13cmos5l7t_fill_1 FILLER_1_166 ();
 sg13cmos5l7t_decap_6 FILLER_1_20 ();
 sg13cmos5l7t_fill_2 FILLER_1_31 ();
 sg13cmos5l7t_decap_6 FILLER_1_43 ();
 sg13cmos5l7t_decap_9 FILLER_1_56 ();
 sg13cmos5l7t_decap_3 FILLER_1_65 ();
 sg13cmos5l7t_decap_6 FILLER_1_76 ();
 sg13cmos5l7t_decap_3 FILLER_1_92 ();
 sg13cmos5l7t_fill_2 FILLER_1_95 ();
 sg13cmos5l7t_decap_6 FILLER_20_1 ();
 sg13cmos5l7t_fill_2 FILLER_20_110 ();
 sg13cmos5l7t_decap_3 FILLER_20_127 ();
 sg13cmos5l7t_fill_1 FILLER_20_130 ();
 sg13cmos5l7t_decap_3 FILLER_20_136 ();
 sg13cmos5l7t_fill_1 FILLER_20_139 ();
 sg13cmos5l7t_decap_3 FILLER_20_146 ();
 sg13cmos5l7t_fill_1 FILLER_20_149 ();
 sg13cmos5l7t_fill_1 FILLER_20_154 ();
 sg13cmos5l7t_decap_6 FILLER_20_160 ();
 sg13cmos5l7t_fill_1 FILLER_20_166 ();
 sg13cmos5l7t_fill_1 FILLER_20_32 ();
 sg13cmos5l7t_decap_3 FILLER_20_38 ();
 sg13cmos5l7t_fill_1 FILLER_20_41 ();
 sg13cmos5l7t_decap_9 FILLER_20_46 ();
 sg13cmos5l7t_decap_3 FILLER_20_55 ();
 sg13cmos5l7t_fill_2 FILLER_20_58 ();
 sg13cmos5l7t_fill_1 FILLER_20_7 ();
 sg13cmos5l7t_fill_2 FILLER_20_74 ();
 sg13cmos5l7t_decap_3 FILLER_20_83 ();
 sg13cmos5l7t_fill_1 FILLER_20_86 ();
 sg13cmos5l7t_decap_6 FILLER_2_1 ();
 sg13cmos5l7t_decap_9 FILLER_2_102 ();
 sg13cmos5l7t_decap_9 FILLER_2_113 ();
 sg13cmos5l7t_decap_9 FILLER_2_122 ();
 sg13cmos5l7t_fill_2 FILLER_2_131 ();
 sg13cmos5l7t_decap_6 FILLER_2_143 ();
 sg13cmos5l7t_decap_9 FILLER_2_158 ();
 sg13cmos5l7t_decap_6 FILLER_2_20 ();
 sg13cmos5l7t_fill_2 FILLER_2_26 ();
 sg13cmos5l7t_decap_3 FILLER_2_33 ();
 sg13cmos5l7t_fill_1 FILLER_2_36 ();
 sg13cmos5l7t_decap_9 FILLER_2_39 ();
 sg13cmos5l7t_decap_6 FILLER_2_48 ();
 sg13cmos5l7t_decap_9 FILLER_2_59 ();
 sg13cmos5l7t_decap_3 FILLER_2_68 ();
 sg13cmos5l7t_fill_2 FILLER_2_7 ();
 sg13cmos5l7t_decap_9 FILLER_2_82 ();
 sg13cmos5l7t_decap_6 FILLER_2_91 ();
 sg13cmos5l7t_decap_9 FILLER_3_1 ();
 sg13cmos5l7t_decap_3 FILLER_3_103 ();
 sg13cmos5l7t_fill_2 FILLER_3_106 ();
 sg13cmos5l7t_decap_9 FILLER_3_121 ();
 sg13cmos5l7t_fill_2 FILLER_3_130 ();
 sg13cmos5l7t_decap_6 FILLER_3_160 ();
 sg13cmos5l7t_fill_1 FILLER_3_166 ();
 sg13cmos5l7t_decap_6 FILLER_3_21 ();
 sg13cmos5l7t_fill_2 FILLER_3_27 ();
 sg13cmos5l7t_decap_9 FILLER_3_38 ();
 sg13cmos5l7t_fill_1 FILLER_3_47 ();
 sg13cmos5l7t_decap_9 FILLER_3_58 ();
 sg13cmos5l7t_fill_1 FILLER_3_67 ();
 sg13cmos5l7t_decap_9 FILLER_3_76 ();
 sg13cmos5l7t_decap_9 FILLER_3_85 ();
 sg13cmos5l7t_decap_9 FILLER_3_94 ();
 sg13cmos5l7t_decap_9 FILLER_4_1 ();
 sg13cmos5l7t_decap_6 FILLER_4_103 ();
 sg13cmos5l7t_fill_2 FILLER_4_109 ();
 sg13cmos5l7t_decap_9 FILLER_4_113 ();
 sg13cmos5l7t_decap_6 FILLER_4_122 ();
 sg13cmos5l7t_fill_1 FILLER_4_132 ();
 sg13cmos5l7t_decap_6 FILLER_4_137 ();
 sg13cmos5l7t_fill_2 FILLER_4_143 ();
 sg13cmos5l7t_decap_6 FILLER_4_160 ();
 sg13cmos5l7t_fill_1 FILLER_4_166 ();
 sg13cmos5l7t_fill_2 FILLER_4_26 ();
 sg13cmos5l7t_decap_6 FILLER_4_31 ();
 sg13cmos5l7t_fill_1 FILLER_4_39 ();
 sg13cmos5l7t_decap_9 FILLER_4_51 ();
 sg13cmos5l7t_decap_3 FILLER_4_60 ();
 sg13cmos5l7t_fill_1 FILLER_4_63 ();
 sg13cmos5l7t_decap_9 FILLER_4_69 ();
 sg13cmos5l7t_fill_2 FILLER_4_78 ();
 sg13cmos5l7t_decap_6 FILLER_4_90 ();
 sg13cmos5l7t_fill_2 FILLER_4_96 ();
 sg13cmos5l7t_decap_6 FILLER_5_1 ();
 sg13cmos5l7t_decap_3 FILLER_5_107 ();
 sg13cmos5l7t_fill_1 FILLER_5_110 ();
 sg13cmos5l7t_decap_9 FILLER_5_121 ();
 sg13cmos5l7t_fill_2 FILLER_5_130 ();
 sg13cmos5l7t_fill_1 FILLER_5_137 ();
 sg13cmos5l7t_fill_1 FILLER_5_150 ();
 sg13cmos5l7t_decap_6 FILLER_5_160 ();
 sg13cmos5l7t_fill_1 FILLER_5_166 ();
 sg13cmos5l7t_decap_9 FILLER_5_45 ();
 sg13cmos5l7t_fill_2 FILLER_5_54 ();
 sg13cmos5l7t_decap_9 FILLER_5_61 ();
 sg13cmos5l7t_fill_1 FILLER_5_7 ();
 sg13cmos5l7t_decap_3 FILLER_5_70 ();
 sg13cmos5l7t_fill_1 FILLER_5_73 ();
 sg13cmos5l7t_decap_9 FILLER_5_76 ();
 sg13cmos5l7t_decap_6 FILLER_5_85 ();
 sg13cmos5l7t_fill_2 FILLER_5_91 ();
 sg13cmos5l7t_decap_9 FILLER_5_98 ();
 sg13cmos5l7t_decap_6 FILLER_6_1 ();
 sg13cmos5l7t_decap_3 FILLER_6_106 ();
 sg13cmos5l7t_fill_2 FILLER_6_109 ();
 sg13cmos5l7t_decap_3 FILLER_6_113 ();
 sg13cmos5l7t_decap_9 FILLER_6_120 ();
 sg13cmos5l7t_fill_1 FILLER_6_134 ();
 sg13cmos5l7t_decap_3 FILLER_6_146 ();
 sg13cmos5l7t_fill_1 FILLER_6_149 ();
 sg13cmos5l7t_decap_6 FILLER_6_159 ();
 sg13cmos5l7t_fill_2 FILLER_6_165 ();
 sg13cmos5l7t_fill_2 FILLER_6_27 ();
 sg13cmos5l7t_decap_3 FILLER_6_34 ();
 sg13cmos5l7t_decap_9 FILLER_6_39 ();
 sg13cmos5l7t_decap_3 FILLER_6_52 ();
 sg13cmos5l7t_decap_6 FILLER_6_59 ();
 sg13cmos5l7t_fill_1 FILLER_6_65 ();
 sg13cmos5l7t_fill_1 FILLER_6_7 ();
 sg13cmos5l7t_decap_9 FILLER_6_79 ();
 sg13cmos5l7t_decap_9 FILLER_6_88 ();
 sg13cmos5l7t_decap_9 FILLER_6_97 ();
 sg13cmos5l7t_decap_6 FILLER_7_1 ();
 sg13cmos5l7t_decap_6 FILLER_7_102 ();
 sg13cmos5l7t_fill_1 FILLER_7_108 ();
 sg13cmos5l7t_decap_9 FILLER_7_119 ();
 sg13cmos5l7t_fill_1 FILLER_7_13 ();
 sg13cmos5l7t_decap_3 FILLER_7_145 ();
 sg13cmos5l7t_fill_1 FILLER_7_150 ();
 sg13cmos5l7t_decap_6 FILLER_7_160 ();
 sg13cmos5l7t_fill_1 FILLER_7_166 ();
 sg13cmos5l7t_fill_1 FILLER_7_22 ();
 sg13cmos5l7t_decap_9 FILLER_7_48 ();
 sg13cmos5l7t_decap_9 FILLER_7_57 ();
 sg13cmos5l7t_decap_3 FILLER_7_66 ();
 sg13cmos5l7t_fill_1 FILLER_7_7 ();
 sg13cmos5l7t_decap_6 FILLER_7_81 ();
 sg13cmos5l7t_fill_2 FILLER_7_87 ();
 sg13cmos5l7t_decap_9 FILLER_8_1 ();
 sg13cmos5l7t_fill_1 FILLER_8_10 ();
 sg13cmos5l7t_decap_9 FILLER_8_102 ();
 sg13cmos5l7t_fill_2 FILLER_8_113 ();
 sg13cmos5l7t_decap_6 FILLER_8_160 ();
 sg13cmos5l7t_fill_1 FILLER_8_166 ();
 sg13cmos5l7t_fill_1 FILLER_8_44 ();
 sg13cmos5l7t_fill_2 FILLER_8_61 ();
 sg13cmos5l7t_decap_9 FILLER_8_84 ();
 sg13cmos5l7t_decap_9 FILLER_8_93 ();
 sg13cmos5l7t_decap_9 FILLER_9_1 ();
 sg13cmos5l7t_decap_9 FILLER_9_10 ();
 sg13cmos5l7t_fill_1 FILLER_9_104 ();
 sg13cmos5l7t_fill_2 FILLER_9_129 ();
 sg13cmos5l7t_decap_3 FILLER_9_140 ();
 sg13cmos5l7t_fill_1 FILLER_9_150 ();
 sg13cmos5l7t_decap_6 FILLER_9_160 ();
 sg13cmos5l7t_fill_1 FILLER_9_166 ();
 sg13cmos5l7t_fill_1 FILLER_9_19 ();
 sg13cmos5l7t_fill_1 FILLER_9_49 ();
 sg13cmos5l7t_decap_3 FILLER_9_71 ();
 sg13cmos5l7t_decap_9 FILLER_9_76 ();
 sg13cmos5l7t_decap_3 FILLER_9_85 ();
 sg13cmos5l7t_fill_1 FILLER_9_88 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_0_Left_21 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_0_Right_0 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_10_Left_31 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_10_Right_10 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_11_Left_32 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_11_Right_11 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_12_Left_33 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_12_Right_12 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_13_Left_34 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_13_Right_13 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_14_Left_35 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_14_Right_14 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_15_Left_36 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_15_Right_15 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_16_Left_37 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_16_Right_16 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_17_Left_38 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_17_Right_17 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_18_Left_39 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_18_Right_18 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_19_Left_40 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_19_Right_19 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_1_Left_22 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_1_Right_1 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_20_Left_41 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_20_Right_20 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_2_Left_23 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_2_Right_2 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_3_Left_24 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_3_Right_3 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_4_Left_25 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_4_Right_4 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_5_Left_26 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_5_Right_5 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_6_Left_27 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_6_Right_6 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_7_Left_28 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_7_Right_7 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_8_Left_29 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_8_Right_8 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_9_Left_30 ();
 sg13cmos5l7t_fill_1 PHY_EDGE_ROW_9_Right_9 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_0_42 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_0_43 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_0_44 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_0_45 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_10_64 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_10_65 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_11_66 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_11_67 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_12_68 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_12_69 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_13_70 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_13_71 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_14_72 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_14_73 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_15_74 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_15_75 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_16_76 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_16_77 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_17_78 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_17_79 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_18_80 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_18_81 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_19_82 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_19_83 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_1_46 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_1_47 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_20_84 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_20_85 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_20_86 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_20_87 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_2_48 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_2_49 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_3_50 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_3_51 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_4_52 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_4_53 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_5_54 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_5_55 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_6_56 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_6_57 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_7_58 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_7_59 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_8_60 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_8_61 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_9_62 ();
 sg13cmos5l7t_tap TAP_TAPCELL_ROW_9_63 ();
 sg13cmos5l7t_inv_1 _228_ (.A(ui_in[5]),
    .Y(_198_));
 sg13cmos5l7t_inv_1 _229_ (.A(ui_in[0]),
    .Y(_199_));
 sg13cmos5l7t_and2_1 _230_ (.A(ui_in[4]),
    .B(ui_in[7]),
    .Y(_207_));
 sg13cmos5l7t_o21ai_0 _231_ (.A1(_068_),
    .A2(_076_),
    .B1(_072_),
    .Y(_077_));
 sg13cmos5l7t_nor2_0 _232_ (.A(_073_),
    .B(_077_),
    .Y(\ins[0] ));
 sg13cmos5l7t_nor2_0 _233_ (.A(_205_),
    .B(_069_),
    .Y(_078_));
 sg13cmos5l7t_xnor2_1 _234_ (.A(_205_),
    .B(_069_),
    .Y(_079_));
 sg13cmos5l7t_nand3_0 _235_ (.A(_054_),
    .B(_068_),
    .C(_079_),
    .Y(_080_));
 sg13cmos5l7t_mux2_1 _236_ (.A0(\pc[1] ),
    .A1(ui_in[1]),
    .S(_028_),
    .Y(_081_));
 sg13cmos5l7t_nor2_0 _237_ (.A(_068_),
    .B(_081_),
    .Y(_082_));
 sg13cmos5l7t_o21ai_0 _238_ (.A1(ui_in[1]),
    .A2(_054_),
    .B1(_080_),
    .Y(_083_));
 sg13cmos5l7t_nor2_0 _239_ (.A(_082_),
    .B(_083_),
    .Y(\ins[1] ));
 sg13cmos5l7t_nor3_0 _240_ (.A(_204_),
    .B(_205_),
    .C(_069_),
    .Y(\inc[3] ));
 sg13cmos5l7t_nand2_0 _241_ (.A(ui_in[4]),
    .B(ui_in[7]),
    .Y(_208_));
 sg13cmos5l7t_xnor2_1 _242_ (.A(\pc[2] ),
    .B(_078_),
    .Y(_084_));
 sg13cmos5l7t_nand3_0 _243_ (.A(_054_),
    .B(_068_),
    .C(_084_),
    .Y(_085_));
 sg13cmos5l7t_mux2_1 _244_ (.A0(\pc[2] ),
    .A1(ui_in[2]),
    .S(net1),
    .Y(_086_));
 sg13cmos5l7t_nor2_0 _245_ (.A(_068_),
    .B(_086_),
    .Y(_087_));
 sg13cmos5l7t_o21ai_0 _246_ (.A1(ui_in[2]),
    .A2(_054_),
    .B1(_085_),
    .Y(_088_));
 sg13cmos5l7t_nor2_0 _247_ (.A(_087_),
    .B(_088_),
    .Y(\ins[2] ));
 sg13cmos5l7t_nor3_0 _248_ (.A(pend),
    .B(_024_),
    .C(_057_),
    .Y(_089_));
 sg13cmos5l7t_a21oi_0 _249_ (.A1(pend),
    .A2(_024_),
    .B1(_089_),
    .Y(_090_));
 sg13cmos5l7t_inv_1 _250_ (.A(_090_),
    .Y(_005_));
 sg13cmos5l7t_nor2_0 _251_ (.A(jt),
    .B(net1),
    .Y(_091_));
 sg13cmos5l7t_and2_1 _252_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_209_));
 sg13cmos5l7t_nor2_0 _253_ (.A(_200_),
    .B(_221_),
    .Y(_092_));
 sg13cmos5l7t_mux2_1 _254_ (.A0(\r0[1] ),
    .A1(\r2[1] ),
    .S(ui_in[1]),
    .Y(_093_));
 sg13cmos5l7t_mux2_1 _255_ (.A0(\r0[3] ),
    .A1(\r2[3] ),
    .S(ui_in[1]),
    .Y(_094_));
 sg13cmos5l7t_mux2_1 _256_ (.A0(\r0[2] ),
    .A1(\r2[2] ),
    .S(ui_in[1]),
    .Y(_095_));
 sg13cmos5l7t_nor3_0 _257_ (.A(_093_),
    .B(_094_),
    .C(_095_),
    .Y(_096_));
 sg13cmos5l7t_and3_1 _258_ (.A(_093_),
    .B(_094_),
    .C(_095_),
    .Y(_097_));
 sg13cmos5l7t_nand3_0 _259_ (.A(_200_),
    .B(_221_),
    .C(_097_),
    .Y(_098_));
 sg13cmos5l7t_a21oi_0 _260_ (.A1(_092_),
    .A2(_096_),
    .B1(_029_),
    .Y(_099_));
 sg13cmos5l7t_a21oi_0 _261_ (.A1(_098_),
    .A2(_099_),
    .B1(_091_),
    .Y(_100_));
 sg13cmos5l7t_xnor2_1 _262_ (.A(_200_),
    .B(_222_),
    .Y(_101_));
 sg13cmos5l7t_nand2_0 _263_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_210_));
 sg13cmos5l7t_nor2_0 _264_ (.A(pend),
    .B(_212_),
    .Y(_102_));
 sg13cmos5l7t_nand2_0 _265_ (.A(_100_),
    .B(_101_),
    .Y(_103_));
 sg13cmos5l7t_mux2_1 _266_ (.A0(_067_),
    .A1(_103_),
    .S(_211_),
    .Y(_104_));
 sg13cmos5l7t_o21ai_0 _267_ (.A1(pend),
    .A2(_104_),
    .B1(_054_),
    .Y(_004_));
 sg13cmos5l7t_nand2_0 _268_ (.A(_212_),
    .B(_037_),
    .Y(_105_));
 sg13cmos5l7t_a21oi_0 _269_ (.A1(_208_),
    .A2(_055_),
    .B1(_105_),
    .Y(_106_));
 sg13cmos5l7t_nor2_0 _270_ (.A(ui_in[3]),
    .B(_216_),
    .Y(_107_));
 sg13cmos5l7t_inv_1 _271_ (.A(_107_),
    .Y(_108_));
 sg13cmos5l7t_nand2_0 _272_ (.A(ui_in[2]),
    .B(_107_),
    .Y(_109_));
 sg13cmos5l7t_inv_1 _273_ (.A(_109_),
    .Y(_110_));
 sg13cmos5l7t_and3_1 _274_ (.A(ui_in[3]),
    .B(_207_),
    .C(_209_),
    .Y(_211_));
 sg13cmos5l7t_nor3_0 _275_ (.A(pend),
    .B(_106_),
    .C(_110_),
    .Y(_111_));
 sg13cmos5l7t_nor2b_0 _276_ (.A(_111_),
    .B_N(z),
    .Y(_112_));
 sg13cmos5l7t_nand2_0 _277_ (.A(_213_),
    .B(_010_),
    .Y(_113_));
 sg13cmos5l7t_nand2_0 _278_ (.A(_209_),
    .B(_215_),
    .Y(_114_));
 sg13cmos5l7t_nand2_0 _279_ (.A(_113_),
    .B(_114_),
    .Y(_115_));
 sg13cmos5l7t_and2_1 _280_ (.A(_031_),
    .B(_115_),
    .Y(_116_));
 sg13cmos5l7t_nand2_0 _281_ (.A(_031_),
    .B(_115_),
    .Y(_117_));
 sg13cmos5l7t_a21oi_0 _282_ (.A1(_035_),
    .A2(_050_),
    .B1(_048_),
    .Y(_118_));
 sg13cmos5l7t_nand2_0 _283_ (.A(_012_),
    .B(_013_),
    .Y(_119_));
 sg13cmos5l7t_a21oi_0 _284_ (.A1(ui_in[6]),
    .A2(ui_in[4]),
    .B1(ui_in[7]),
    .Y(_120_));
 sg13cmos5l7t_nand3_0 _285_ (.A(ui_in[3]),
    .B(_207_),
    .C(_209_),
    .Y(_212_));
 sg13cmos5l7t_nand3_0 _286_ (.A(_210_),
    .B(_214_),
    .C(_120_),
    .Y(_121_));
 sg13cmos5l7t_nand2_0 _287_ (.A(_119_),
    .B(_121_),
    .Y(_122_));
 sg13cmos5l7t_inv_1 _288_ (.A(_122_),
    .Y(_123_));
 sg13cmos5l7t_nor2_0 _289_ (.A(_024_),
    .B(_040_),
    .Y(_124_));
 sg13cmos5l7t_a21oi_0 _290_ (.A1(\a[1] ),
    .A2(_024_),
    .B1(_124_),
    .Y(_125_));
 sg13cmos5l7t_o21ai_0 _291_ (.A1(_038_),
    .A2(_125_),
    .B1(_123_),
    .Y(_126_));
 sg13cmos5l7t_and3_1 _292_ (.A(_035_),
    .B(_047_),
    .C(_050_),
    .Y(_127_));
 sg13cmos5l7t_nor3_0 _293_ (.A(_118_),
    .B(_126_),
    .C(_127_),
    .Y(_128_));
 sg13cmos5l7t_or3_1 _294_ (.A(_118_),
    .B(_126_),
    .C(_127_),
    .Y(_129_));
 sg13cmos5l7t_mux2_1 _295_ (.A0(_223_),
    .A1(_031_),
    .S(_210_),
    .Y(_130_));
 sg13cmos5l7t_nor2_0 _296_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_213_));
 sg13cmos5l7t_nand2_0 _297_ (.A(_012_),
    .B(_036_),
    .Y(_131_));
 sg13cmos5l7t_o21ai_0 _298_ (.A1(_198_),
    .A2(ui_in[4]),
    .B1(_131_),
    .Y(_132_));
 sg13cmos5l7t_a21oi_0 _299_ (.A1(\a[0] ),
    .A2(_130_),
    .B1(_132_),
    .Y(_133_));
 sg13cmos5l7t_o21ai_0 _300_ (.A1(\a[0] ),
    .A2(_130_),
    .B1(_133_),
    .Y(_134_));
 sg13cmos5l7t_a21oi_0 _301_ (.A1(ui_in[3]),
    .A2(_012_),
    .B1(_198_),
    .Y(_135_));
 sg13cmos5l7t_nand3_0 _302_ (.A(\a[0] ),
    .B(_130_),
    .C(_135_),
    .Y(_136_));
 sg13cmos5l7t_and3_1 _303_ (.A(_122_),
    .B(_134_),
    .C(_136_),
    .Y(_137_));
 sg13cmos5l7t_nand3_0 _304_ (.A(_122_),
    .B(_134_),
    .C(_136_),
    .Y(_138_));
 sg13cmos5l7t_a21oi_0 _305_ (.A1(_129_),
    .A2(_138_),
    .B1(_107_),
    .Y(_139_));
 sg13cmos5l7t_o21ai_0 _306_ (.A1(_128_),
    .A2(_137_),
    .B1(_108_),
    .Y(_140_));
 sg13cmos5l7t_or2_1 _307_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_214_));
 sg13cmos5l7t_nand2b_0 _308_ (.A_N(_223_),
    .B(_107_),
    .Y(_141_));
 sg13cmos5l7t_nor2b_0 _309_ (.A(_115_),
    .B_N(_141_),
    .Y(_142_));
 sg13cmos5l7t_nand2b_0 _310_ (.A_N(_115_),
    .B(_141_),
    .Y(_143_));
 sg13cmos5l7t_a21oi_0 _311_ (.A1(_140_),
    .A2(_142_),
    .B1(_116_),
    .Y(_144_));
 sg13cmos5l7t_o21ai_0 _312_ (.A1(_139_),
    .A2(_143_),
    .B1(_117_),
    .Y(_145_));
 sg13cmos5l7t_xor2_1 _313_ (.A(_222_),
    .B(_100_),
    .Y(_146_));
 sg13cmos5l7t_o21ai_0 _314_ (.A1(z),
    .A2(net1),
    .B1(_111_),
    .Y(_147_));
 sg13cmos5l7t_a21oi_0 _315_ (.A1(_211_),
    .A2(_146_),
    .B1(_147_),
    .Y(_148_));
 sg13cmos5l7t_a21oi_0 _316_ (.A1(_144_),
    .A2(_148_),
    .B1(_112_),
    .Y(_149_));
 sg13cmos5l7t_inv_1 _317_ (.A(_149_),
    .Y(z_next));
 sg13cmos5l7t_nor2b_0 _318_ (.A(ui_in[4]),
    .B_N(ui_in[7]),
    .Y(_215_));
 sg13cmos5l7t_nor2b_0 _319_ (.A(\ph[0] ),
    .B_N(\r1[1] ),
    .Y(_150_));
 sg13cmos5l7t_a21oi_0 _320_ (.A1(\r3[0] ),
    .A2(net4),
    .B1(_150_),
    .Y(_151_));
 sg13cmos5l7t_o21ai_0 _321_ (.A1(net2),
    .A2(_149_),
    .B1(_151_),
    .Y(_152_));
 sg13cmos5l7t_mux2_1 _322_ (.A0(\a[2] ),
    .A1(\pc[5] ),
    .S(net2),
    .Y(_153_));
 sg13cmos5l7t_mux2_1 _323_ (.A0(_153_),
    .A1(_152_),
    .S(clknet_leaf_1_clk),
    .Y(uo_out[5]));
 sg13cmos5l7t_and3_1 _324_ (.A(_009_),
    .B(_016_),
    .C(_037_),
    .Y(_154_));
 sg13cmos5l7t_nor3_0 _325_ (.A(pend),
    .B(_024_),
    .C(_154_),
    .Y(_155_));
 sg13cmos5l7t_mux2_1 _326_ (.A0(c),
    .A1(_006_),
    .S(_155_),
    .Y(c_next));
 sg13cmos5l7t_inv_1 _327_ (.A(c_next),
    .Y(_156_));
 sg13cmos5l7t_nor2b_0 _328_ (.A(\ph[0] ),
    .B_N(\r1[0] ),
    .Y(_157_));
 sg13cmos5l7t_nand2_0 _329_ (.A(_213_),
    .B(_215_),
    .Y(_216_));
 sg13cmos5l7t_a21oi_0 _330_ (.A1(\r3[3] ),
    .A2(net4),
    .B1(_157_),
    .Y(_158_));
 sg13cmos5l7t_o21ai_0 _331_ (.A1(net2),
    .A2(_156_),
    .B1(_158_),
    .Y(_159_));
 sg13cmos5l7t_mux2_1 _332_ (.A0(\a[1] ),
    .A1(\pc[4] ),
    .S(net3),
    .Y(_160_));
 sg13cmos5l7t_mux2_1 _333_ (.A0(_160_),
    .A1(_159_),
    .S(clknet_leaf_0_clk),
    .Y(uo_out[4]));
 sg13cmos5l7t_nor2_0 _334_ (.A(\r1[3] ),
    .B(net4),
    .Y(_161_));
 sg13cmos5l7t_o21ai_0 _335_ (.A1(\r3[2] ),
    .A2(_023_),
    .B1(clknet_leaf_1_clk),
    .Y(_162_));
 sg13cmos5l7t_a21oi_0 _336_ (.A1(ui_in[6]),
    .A2(_008_),
    .B1(_014_),
    .Y(_163_));
 sg13cmos5l7t_nand3_0 _337_ (.A(_219_),
    .B(_111_),
    .C(_163_),
    .Y(_164_));
 sg13cmos5l7t_mux2_1 _338_ (.A0(_145_),
    .A1(\a[0] ),
    .S(_164_),
    .Y(\a_next[3] ));
 sg13cmos5l7t_a21oi_0 _339_ (.A1(_201_),
    .A2(net3),
    .B1(clknet_leaf_0_clk),
    .Y(_165_));
 sg13cmos5l7t_inv_1 _340_ (.A(ui_in[2]),
    .Y(_200_));
 sg13cmos5l7t_and3_1 _341_ (.A(ui_in[3]),
    .B(_213_),
    .C(_215_),
    .Y(_217_));
 sg13cmos5l7t_o21ai_0 _342_ (.A1(net2),
    .A2(\a_next[3] ),
    .B1(_165_),
    .Y(_166_));
 sg13cmos5l7t_o21ai_0 _343_ (.A1(_161_),
    .A2(_162_),
    .B1(_166_),
    .Y(uo_out[7]));
 sg13cmos5l7t_nor2_0 _344_ (.A(\r3[1] ),
    .B(_023_),
    .Y(_167_));
 sg13cmos5l7t_o21ai_0 _345_ (.A1(\r1[2] ),
    .A2(net4),
    .B1(clknet_leaf_1_clk),
    .Y(_168_));
 sg13cmos5l7t_a21oi_0 _346_ (.A1(_202_),
    .A2(net2),
    .B1(clknet_leaf_0_clk),
    .Y(_169_));
 sg13cmos5l7t_o21ai_0 _347_ (.A1(\a[3] ),
    .A2(net2),
    .B1(_169_),
    .Y(_170_));
 sg13cmos5l7t_o21ai_0 _348_ (.A1(_167_),
    .A2(_168_),
    .B1(_170_),
    .Y(uo_out[6]));
 sg13cmos5l7t_nor2_0 _349_ (.A(\r0[3] ),
    .B(net4),
    .Y(_171_));
 sg13cmos5l7t_o21ai_0 _350_ (.A1(\r2[2] ),
    .A2(_023_),
    .B1(clknet_leaf_1_clk),
    .Y(_172_));
 sg13cmos5l7t_a21oi_0 _351_ (.A1(_203_),
    .A2(net2),
    .B1(clknet_leaf_0_clk),
    .Y(_173_));
 sg13cmos5l7t_nand3_0 _352_ (.A(ui_in[3]),
    .B(_213_),
    .C(_215_),
    .Y(_218_));
 sg13cmos5l7t_o21ai_0 _353_ (.A1(net2),
    .A2(\ins[2] ),
    .B1(_173_),
    .Y(_174_));
 sg13cmos5l7t_o21ai_0 _354_ (.A1(_171_),
    .A2(_172_),
    .B1(_174_),
    .Y(uo_out[3]));
 sg13cmos5l7t_nor2_0 _355_ (.A(\r0[2] ),
    .B(_022_),
    .Y(_175_));
 sg13cmos5l7t_o21ai_0 _356_ (.A1(\r2[1] ),
    .A2(_023_),
    .B1(clknet_leaf_2_clk),
    .Y(_176_));
 sg13cmos5l7t_a21oi_0 _357_ (.A1(_204_),
    .A2(net3),
    .B1(clknet_leaf_3_clk),
    .Y(_177_));
 sg13cmos5l7t_o21ai_0 _358_ (.A1(net3),
    .A2(\ins[1] ),
    .B1(_177_),
    .Y(_178_));
 sg13cmos5l7t_o21ai_0 _359_ (.A1(_175_),
    .A2(_176_),
    .B1(_178_),
    .Y(uo_out[2]));
 sg13cmos5l7t_nor2_0 _360_ (.A(\r0[1] ),
    .B(_022_),
    .Y(_179_));
 sg13cmos5l7t_o21ai_0 _361_ (.A1(\r2[0] ),
    .A2(_023_),
    .B1(clknet_leaf_2_clk),
    .Y(_180_));
 sg13cmos5l7t_a21oi_0 _362_ (.A1(_205_),
    .A2(net3),
    .B1(clknet_leaf_3_clk),
    .Y(_181_));
 sg13cmos5l7t_nor2_0 _363_ (.A(_211_),
    .B(_217_),
    .Y(_219_));
 sg13cmos5l7t_o21ai_0 _364_ (.A1(net3),
    .A2(\ins[0] ),
    .B1(_181_),
    .Y(_182_));
 sg13cmos5l7t_o21ai_0 _365_ (.A1(_179_),
    .A2(_180_),
    .B1(_182_),
    .Y(uo_out[1]));
 sg13cmos5l7t_nor2_0 _366_ (.A(\r2[3] ),
    .B(_023_),
    .Y(_183_));
 sg13cmos5l7t_o21ai_0 _367_ (.A1(\r0[0] ),
    .A2(_022_),
    .B1(clknet_leaf_2_clk),
    .Y(_184_));
 sg13cmos5l7t_a21oi_0 _368_ (.A1(_206_),
    .A2(net2),
    .B1(clknet_leaf_2_clk),
    .Y(_185_));
 sg13cmos5l7t_o21ai_0 _369_ (.A1(\pc[11] ),
    .A2(net2),
    .B1(_185_),
    .Y(_186_));
 sg13cmos5l7t_o21ai_0 _370_ (.A1(_183_),
    .A2(_184_),
    .B1(_186_),
    .Y(uo_out[0]));
 sg13cmos5l7t_a21oi_0 _371_ (.A1(_219_),
    .A2(_109_),
    .B1(pend),
    .Y(_187_));
 sg13cmos5l7t_inv_1 _372_ (.A(_187_),
    .Y(_188_));
 sg13cmos5l7t_nor3_0 _373_ (.A(ui_in[0]),
    .B(ui_in[1]),
    .C(_188_),
    .Y(_189_));
 sg13cmos5l7t_nor3_0 _374_ (.A(\a[0] ),
    .B(_211_),
    .C(_217_),
    .Y(_220_));
 sg13cmos5l7t_mux2_1 _375_ (.A0(\a[0] ),
    .A1(_145_),
    .S(_109_),
    .Y(_190_));
 sg13cmos5l7t_mux2_1 _376_ (.A0(\r0[0] ),
    .A1(_190_),
    .S(_189_),
    .Y(_000_));
 sg13cmos5l7t_nor3_0 _377_ (.A(_199_),
    .B(ui_in[1]),
    .C(_188_),
    .Y(_191_));
 sg13cmos5l7t_nor3_0 _378_ (.A(pend),
    .B(ui_in[1]),
    .C(_212_),
    .Y(_192_));
 sg13cmos5l7t_mux2_1 _379_ (.A0(\r1[0] ),
    .A1(_146_),
    .S(_192_),
    .Y(_193_));
 sg13cmos5l7t_mux2_1 _380_ (.A0(_193_),
    .A1(_190_),
    .S(_191_),
    .Y(_001_));
 sg13cmos5l7t_nand3_0 _381_ (.A(_199_),
    .B(ui_in[1]),
    .C(_187_),
    .Y(_194_));
 sg13cmos5l7t_mux2_1 _382_ (.A0(_190_),
    .A1(\r2[0] ),
    .S(_194_),
    .Y(_002_));
 sg13cmos5l7t_nand3_0 _383_ (.A(ui_in[0]),
    .B(ui_in[1]),
    .C(_187_),
    .Y(_195_));
 sg13cmos5l7t_nand2_0 _384_ (.A(ui_in[1]),
    .B(_102_),
    .Y(_196_));
 sg13cmos5l7t_mux2_1 _385_ (.A0(\r0[0] ),
    .A1(\r2[0] ),
    .S(ui_in[1]),
    .Y(_221_));
 sg13cmos5l7t_mux2_1 _386_ (.A0(_146_),
    .A1(\r3[0] ),
    .S(_196_),
    .Y(_197_));
 sg13cmos5l7t_mux2_1 _387_ (.A0(_190_),
    .A1(_197_),
    .S(_195_),
    .Y(_003_));
 sg13cmos5l7t_xor2_1 _388_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_227_));
 sg13cmos5l7t_mux2_1 _389_ (.A0(\r1[0] ),
    .A1(\r3[0] ),
    .S(ui_in[1]),
    .Y(_222_));
 sg13cmos5l7t_mux2_1 _390_ (.A0(_221_),
    .A1(_222_),
    .S(ui_in[0]),
    .Y(_223_));
 sg13cmos5l7t_nor2_0 _391_ (.A(_219_),
    .B(_223_),
    .Y(_224_));
 sg13cmos5l7t_or2_1 _392_ (.A(_220_),
    .B(_224_),
    .Y(_225_));
 sg13cmos5l7t_nand2b_0 _393_ (.A_N(ui_in[7]),
    .B(ui_in[4]),
    .Y(_007_));
 sg13cmos5l7t_inv_1 _394_ (.A(\ph[0] ),
    .Y(_226_));
 sg13cmos5l7t_nor2_0 _395_ (.A(ui_in[5]),
    .B(_007_),
    .Y(_008_));
 sg13cmos5l7t_nand2b_0 _396_ (.A_N(_007_),
    .B(_198_),
    .Y(_009_));
 sg13cmos5l7t_nor2_0 _397_ (.A(ui_in[4]),
    .B(ui_in[7]),
    .Y(_010_));
 sg13cmos5l7t_nand2_0 _398_ (.A(_209_),
    .B(_010_),
    .Y(_011_));
 sg13cmos5l7t_nor2_0 _399_ (.A(_210_),
    .B(_007_),
    .Y(_012_));
 sg13cmos5l7t_nand2_0 _400_ (.A(ui_in[2]),
    .B(ui_in[3]),
    .Y(_013_));
 sg13cmos5l7t_nor3_0 _401_ (.A(_210_),
    .B(_007_),
    .C(_013_),
    .Y(_014_));
 sg13cmos5l7t_or3_1 _402_ (.A(_210_),
    .B(_007_),
    .C(_013_),
    .Y(_015_));
 sg13cmos5l7t_a21oi_0 _403_ (.A1(_209_),
    .A2(_010_),
    .B1(_014_),
    .Y(_016_));
 sg13cmos5l7t_nand2_0 _404_ (.A(_011_),
    .B(_015_),
    .Y(_017_));
 sg13cmos5l7t_inv_1 _405_ (.A(\pc[7] ),
    .Y(_201_));
 sg13cmos5l7t_a21oi_0 _406_ (.A1(_212_),
    .A2(_218_),
    .B1(ui_in[2]),
    .Y(_018_));
 sg13cmos5l7t_nor3_0 _407_ (.A(_220_),
    .B(_017_),
    .C(_018_),
    .Y(_019_));
 sg13cmos5l7t_xnor2_1 _408_ (.A(ui_in[3]),
    .B(_223_),
    .Y(_020_));
 sg13cmos5l7t_nor2_0 _409_ (.A(_016_),
    .B(_020_),
    .Y(_021_));
 sg13cmos5l7t_nor2b_0 _410_ (.A(\ph[1] ),
    .B_N(\ph[0] ),
    .Y(_022_));
 sg13cmos5l7t_nand2b_0 _411_ (.A_N(\ph[1] ),
    .B(\ph[0] ),
    .Y(_023_));
 sg13cmos5l7t_nand2_0 _412_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_024_));
 sg13cmos5l7t_and3_1 _413_ (.A(ui_in[3]),
    .B(\ph[0] ),
    .C(\ph[1] ),
    .Y(_025_));
 sg13cmos5l7t_a21oi_0 _414_ (.A1(ui_in[1]),
    .A2(_022_),
    .B1(_025_),
    .Y(_026_));
 sg13cmos5l7t_nand3_0 _415_ (.A(ui_in[2]),
    .B(_226_),
    .C(\ph[1] ),
    .Y(_027_));
 sg13cmos5l7t_inv_1 _416_ (.A(\pc[6] ),
    .Y(_202_));
 sg13cmos5l7t_nor2_0 _417_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_028_));
 sg13cmos5l7t_inv_1 _418_ (.A(net1),
    .Y(_029_));
 sg13cmos5l7t_nand2_0 _419_ (.A(ui_in[0]),
    .B(net1),
    .Y(_030_));
 sg13cmos5l7t_nand3_0 _420_ (.A(_026_),
    .B(_027_),
    .C(_030_),
    .Y(_031_));
 sg13cmos5l7t_xor2_1 _421_ (.A(ui_in[6]),
    .B(_031_),
    .Y(_032_));
 sg13cmos5l7t_nor2_0 _422_ (.A(_009_),
    .B(_032_),
    .Y(_033_));
 sg13cmos5l7t_nor3_0 _423_ (.A(_008_),
    .B(_019_),
    .C(_021_),
    .Y(_034_));
 sg13cmos5l7t_o21ai_0 _424_ (.A1(_033_),
    .A2(_034_),
    .B1(_225_),
    .Y(_035_));
 sg13cmos5l7t_nor2_0 _425_ (.A(ui_in[2]),
    .B(ui_in[3]),
    .Y(_036_));
 sg13cmos5l7t_nand3_0 _426_ (.A(_207_),
    .B(_213_),
    .C(_036_),
    .Y(_037_));
 sg13cmos5l7t_inv_1 _427_ (.A(\pc[3] ),
    .Y(_203_));
 sg13cmos5l7t_or2_1 _428_ (.A(ui_in[1]),
    .B(_037_),
    .Y(_038_));
 sg13cmos5l7t_or2_1 _429_ (.A(k),
    .B(_028_),
    .Y(_039_));
 sg13cmos5l7t_nand2_0 _430_ (.A(ui_in[0]),
    .B(c),
    .Y(_040_));
 sg13cmos5l7t_nor3_0 _431_ (.A(_211_),
    .B(_217_),
    .C(_040_),
    .Y(_041_));
 sg13cmos5l7t_nor3_0 _432_ (.A(_017_),
    .B(_018_),
    .C(_041_),
    .Y(_042_));
 sg13cmos5l7t_mux2_1 _433_ (.A0(ui_in[3]),
    .A1(c),
    .S(ui_in[2]),
    .Y(_043_));
 sg13cmos5l7t_o21ai_0 _434_ (.A1(_011_),
    .A2(_043_),
    .B1(_009_),
    .Y(_044_));
 sg13cmos5l7t_a21oi_0 _435_ (.A1(ui_in[6]),
    .A2(_008_),
    .B1(_029_),
    .Y(_045_));
 sg13cmos5l7t_o21ai_0 _436_ (.A1(_042_),
    .A2(_044_),
    .B1(_045_),
    .Y(_046_));
 sg13cmos5l7t_nand2_0 _437_ (.A(_039_),
    .B(_046_),
    .Y(_047_));
 sg13cmos5l7t_inv_1 _438_ (.A(\pc[2] ),
    .Y(_204_));
 sg13cmos5l7t_nand3_0 _439_ (.A(_038_),
    .B(_039_),
    .C(_046_),
    .Y(_048_));
 sg13cmos5l7t_nor2b_0 _440_ (.A(_048_),
    .B_N(_035_),
    .Y(_049_));
 sg13cmos5l7t_or3_1 _441_ (.A(_225_),
    .B(_033_),
    .C(_034_),
    .Y(_050_));
 sg13cmos5l7t_o21ai_0 _442_ (.A1(_028_),
    .A2(_038_),
    .B1(_050_),
    .Y(_051_));
 sg13cmos5l7t_nor2_0 _443_ (.A(_049_),
    .B(_051_),
    .Y(_052_));
 sg13cmos5l7t_nor2_0 _444_ (.A(_038_),
    .B(_039_),
    .Y(_053_));
 sg13cmos5l7t_nor2_0 _445_ (.A(_052_),
    .B(_053_),
    .Y(_006_));
 sg13cmos5l7t_nand2_0 _446_ (.A(jt),
    .B(pend),
    .Y(_054_));
 sg13cmos5l7t_nand3_0 _447_ (.A(ui_in[7]),
    .B(_210_),
    .C(_214_),
    .Y(_055_));
 sg13cmos5l7t_nor3_0 _448_ (.A(ui_in[3]),
    .B(_208_),
    .C(_210_),
    .Y(_056_));
 sg13cmos5l7t_inv_1 _449_ (.A(\pc[1] ),
    .Y(_205_));
 sg13cmos5l7t_or3_1 _450_ (.A(ui_in[3]),
    .B(_208_),
    .C(_210_),
    .Y(_057_));
 sg13cmos5l7t_o21ai_0 _451_ (.A1(ui_in[0]),
    .A2(_057_),
    .B1(ui_in[4]),
    .Y(_058_));
 sg13cmos5l7t_nand2_0 _452_ (.A(ui_in[2]),
    .B(_056_),
    .Y(_059_));
 sg13cmos5l7t_nand2_0 _453_ (.A(ui_in[1]),
    .B(_056_),
    .Y(_060_));
 sg13cmos5l7t_nand2_0 _454_ (.A(ui_in[5]),
    .B(_060_),
    .Y(_061_));
 sg13cmos5l7t_o21ai_0 _455_ (.A1(z),
    .A2(_058_),
    .B1(_059_),
    .Y(_062_));
 sg13cmos5l7t_a21oi_0 _456_ (.A1(z),
    .A2(_061_),
    .B1(_062_),
    .Y(_063_));
 sg13cmos5l7t_a21oi_0 _457_ (.A1(c),
    .A2(_058_),
    .B1(_059_),
    .Y(_064_));
 sg13cmos5l7t_nand2_0 _458_ (.A(c),
    .B(_061_),
    .Y(_065_));
 sg13cmos5l7t_a21oi_0 _459_ (.A1(_058_),
    .A2(_059_),
    .B1(_065_),
    .Y(_066_));
 sg13cmos5l7t_inv_1 _460_ (.A(\pc[0] ),
    .Y(_206_));
 sg13cmos5l7t_nor3_0 _461_ (.A(_063_),
    .B(_064_),
    .C(_066_),
    .Y(_067_));
 sg13cmos5l7t_or3_1 _462_ (.A(pend),
    .B(_055_),
    .C(_067_),
    .Y(_068_));
 sg13cmos5l7t_o21ai_0 _463_ (.A1(kp),
    .A2(_028_),
    .B1(\pc[0] ),
    .Y(_069_));
 sg13cmos5l7t_or3_1 _464_ (.A(\pc[0] ),
    .B(kp),
    .C(_028_),
    .Y(_070_));
 sg13cmos5l7t_nand2_0 _465_ (.A(_069_),
    .B(_070_),
    .Y(_071_));
 sg13cmos5l7t_nand3_0 _466_ (.A(_054_),
    .B(_068_),
    .C(_071_),
    .Y(_072_));
 sg13cmos5l7t_nor2_0 _467_ (.A(ui_in[0]),
    .B(_054_),
    .Y(_073_));
 sg13cmos5l7t_nand2_0 _468_ (.A(ui_in[3]),
    .B(_022_),
    .Y(_074_));
 sg13cmos5l7t_nand2_0 _469_ (.A(\pc[0] ),
    .B(\ph[1] ),
    .Y(_075_));
 sg13cmos5l7t_nand3_0 _470_ (.A(_030_),
    .B(_074_),
    .C(_075_),
    .Y(_076_));
 sg13cmos5l7t_dfrtp_1 _471_ (.D(\a[1] ),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\a[0] ));
 sg13cmos5l7t_dfrtp_1 _472_ (.D(\a[2] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\a[1] ));
 sg13cmos5l7t_dfrtp_1 _473_ (.D(\a[3] ),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\a[2] ));
 sg13cmos5l7t_dfrtp_1 _474_ (.D(\a_next[3] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\a[3] ));
 sg13cmos5l7t_dfrtp_1 _475_ (.D(c_next),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(c));
 sg13cmos5l7t_dfrtp_1 _476_ (.D(z_next),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(z));
 sg13cmos5l7t_dfrtp_1 _477_ (.D(\r0[1] ),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r0[0] ));
 sg13cmos5l7t_dfrtp_1 _478_ (.D(\r0[2] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r0[1] ));
 sg13cmos5l7t_dfrtp_1 _479_ (.D(\r0[3] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r0[2] ));
 sg13cmos5l7t_dfrtp_1 _480_ (.D(_000_),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r0[3] ));
 sg13cmos5l7t_dfrtp_1 _481_ (.D(\r1[1] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r1[0] ));
 sg13cmos5l7t_dfrtp_1 _482_ (.D(net10),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r1[1] ));
 sg13cmos5l7t_dfrtp_1 _483_ (.D(\r1[3] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r1[2] ));
 sg13cmos5l7t_dfrtp_1 _484_ (.D(_001_),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r1[3] ));
 sg13cmos5l7t_dfrtp_1 _485_ (.D(\r2[1] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r2[0] ));
 sg13cmos5l7t_dfrtp_1 _486_ (.D(\r2[2] ),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r2[1] ));
 sg13cmos5l7t_dfrtp_1 _487_ (.D(\r2[3] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r2[2] ));
 sg13cmos5l7t_dfrtp_1 _488_ (.D(_002_),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r2[3] ));
 sg13cmos5l7t_dfrtp_1 _489_ (.D(net11),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r3[0] ));
 sg13cmos5l7t_dfrtp_1 _490_ (.D(\r3[2] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\r3[1] ));
 sg13cmos5l7t_dfrtp_1 _491_ (.D(\r3[3] ),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r3[2] ));
 sg13cmos5l7t_dfrtp_1 _492_ (.D(_003_),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\r3[3] ));
 sg13cmos5l7t_dfrtp_1 _493_ (.D(\inc[3] ),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(kp));
 sg13cmos5l7t_dfrtp_1 _494_ (.D(_226_),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\ph[0] ));
 sg13cmos5l7t_dfrtp_1 _495_ (.D(_227_),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\ph[1] ));
 sg13cmos5l7t_dfrtp_1 _496_ (.D(\pc[3] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[0] ));
 sg13cmos5l7t_dfrtp_1 _497_ (.D(net7),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[1] ));
 sg13cmos5l7t_dfrtp_1 _498_ (.D(\pc[5] ),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[2] ));
 sg13cmos5l7t_dfrtp_1 _499_ (.D(\pc[6] ),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[3] ));
 sg13cmos5l7t_dfrtp_1 _500_ (.D(\pc[7] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[4] ));
 sg13cmos5l7t_dfrtp_1 _501_ (.D(net8),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[5] ));
 sg13cmos5l7t_dfrtp_1 _502_ (.D(net6),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[6] ));
 sg13cmos5l7t_dfrtp_1 _503_ (.D(net9),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[7] ));
 sg13cmos5l7t_dfrtp_1 _504_ (.D(\pc[11] ),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[8] ));
 sg13cmos5l7t_dfrtp_1 _505_ (.D(\ins[0] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[9] ));
 sg13cmos5l7t_dfrtp_1 _506_ (.D(\ins[1] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[10] ));
 sg13cmos5l7t_dfrtp_1 _507_ (.D(\ins[2] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net5),
    .Q(\pc[11] ));
 sg13cmos5l7t_dfrtp_1 _508_ (.D(_005_),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(pend));
 sg13cmos5l7t_dfrtp_1 _509_ (.D(_004_),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(jt));
 sg13cmos5l7t_dfrtp_1 _510_ (.D(_006_),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(k));
 sg13cmos5l7t_buf_4 clkbuf_0_clk (.A(delaynet_4_clk),
    .Y(clknet_0_clk));
 sg13cmos5l7t_buf_4 clkbuf_0_clk_regs (.A(clk_regs),
    .Y(clknet_0_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .Y(clknet_1_0__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .Y(clknet_1_1__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_0__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_0__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_1__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_1__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_2__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_2__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_3__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_3__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_4__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_4__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_5__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_5__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_6__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_6__leaf_clk_regs));
 sg13cmos5l7t_buf_4 clkbuf_3_7__f_clk_regs (.A(clknet_0_clk_regs),
    .Y(clknet_3_7__leaf_clk_regs));
 sg13cmos5l7t_buf_2 clkbuf_leaf_0_clk (.A(clknet_1_0__leaf_clk),
    .Y(clknet_leaf_0_clk));
 sg13cmos5l7t_buf_2 clkbuf_leaf_1_clk (.A(clknet_1_1__leaf_clk),
    .Y(clknet_leaf_1_clk));
 sg13cmos5l7t_buf_2 clkbuf_leaf_2_clk (.A(clknet_1_1__leaf_clk),
    .Y(clknet_leaf_2_clk));
 sg13cmos5l7t_buf_2 clkbuf_leaf_3_clk (.A(clknet_1_0__leaf_clk),
    .Y(clknet_leaf_3_clk));
 sg13cmos5l7t_buf_4 clkbuf_regs_0_clk (.A(clk),
    .Y(clk_regs));
 sg13cmos5l7t_buf_4 clkload0 (.A(clknet_leaf_3_clk));
 sg13cmos5l7t_buf_2 clkload1 (.A(clknet_leaf_2_clk));
 sg13cmos5l7t_buf_4 delaybuf_0_clk (.A(clk),
    .Y(delaynet_0_clk));
 sg13cmos5l7t_buf_2 delaybuf_1_clk (.A(delaynet_0_clk),
    .Y(delaynet_1_clk));
 sg13cmos5l7t_buf_2 delaybuf_2_clk (.A(delaynet_1_clk),
    .Y(delaynet_2_clk));
 sg13cmos5l7t_buf_2 delaybuf_3_clk (.A(delaynet_2_clk),
    .Y(delaynet_3_clk));
 sg13cmos5l7t_buf_2 delaybuf_4_clk (.A(delaynet_3_clk),
    .Y(delaynet_4_clk));
 sg13cmos5l7t_buf_1 hold10 (.A(\r1[2] ),
    .Y(net10));
 sg13cmos5l7t_buf_1 hold11 (.A(\r3[1] ),
    .Y(net11));
 sg13cmos5l7t_buf_1 hold6 (.A(\pc[9] ),
    .Y(net6));
 sg13cmos5l7t_buf_1 hold7 (.A(\pc[4] ),
    .Y(net7));
 sg13cmos5l7t_buf_1 hold8 (.A(\pc[8] ),
    .Y(net8));
 sg13cmos5l7t_buf_1 hold9 (.A(\pc[10] ),
    .Y(net9));
 sg13cmos5l7t_buf_2 max_cap1 (.A(_028_),
    .Y(net1));
 sg13cmos5l7t_buf_4 max_cap2 (.A(net3),
    .Y(net2));
 sg13cmos5l7t_buf_2 max_cap3 (.A(_024_),
    .Y(net3));
 sg13cmos5l7t_buf_2 max_cap4 (.A(_022_),
    .Y(net4));
 sg13cmos5l7t_buf_8 max_cap5 (.A(rst_n),
    .Y(net5));
endmodule
