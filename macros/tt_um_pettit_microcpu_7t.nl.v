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
 wire _228_;
 wire _229_;
 wire _230_;
 wire _231_;
 wire _232_;
 wire _233_;
 wire _234_;
 wire _235_;
 wire _236_;
 wire _237_;
 wire _238_;
 wire _239_;
 wire _240_;
 wire _241_;
 wire _242_;
 wire _243_;
 wire _244_;
 wire _245_;
 wire _246_;
 wire _247_;
 wire _248_;
 wire _249_;
 wire _250_;
 wire _251_;
 wire _252_;
 wire _253_;
 wire _254_;
 wire _255_;
 wire _256_;
 wire _257_;
 wire _258_;
 wire _259_;
 wire _260_;
 wire _261_;
 wire _262_;
 wire _263_;
 wire _264_;
 wire _265_;
 wire _266_;
 wire _267_;
 wire _268_;
 wire _269_;
 wire \a[0] ;
 wire \a[1] ;
 wire \a[2] ;
 wire \a[3] ;
 wire c;
 wire c_next;
 wire \dt[1] ;
 wire \dt[2] ;
 wire \dt[3] ;
 wire \high[0] ;
 wire \high[1] ;
 wire \high[2] ;
 wire \high[3] ;
 wire \high[4] ;
 wire \high[5] ;
 wire \high[6] ;
 wire \high[7] ;
 wire \inc[3] ;
 wire \ins[0] ;
 wire \ins[1] ;
 wire \ins[2] ;
 wire jt;
 wire k;
 wire kp;
 wire \low[0] ;
 wire \low[1] ;
 wire \low[2] ;
 wire \low[3] ;
 wire \low[4] ;
 wire \low[5] ;
 wire \low[6] ;
 wire \low[7] ;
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
 wire \r3[3] ;
 wire \sph[0] ;
 wire \sph[1] ;
 wire \sph[2] ;
 wire \sph[3] ;
 wire \spl[0] ;
 wire \spl[1] ;
 wire \spl[2] ;
 wire \spl[3] ;
 wire z;
 wire z_next;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire clk_regs;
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
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;

 sg13cmos5l7t_decap_6 FILLER_0_1 ();
 sg13cmos5l7t_decap_6 FILLER_0_102 ();
 sg13cmos5l7t_fill_2 FILLER_0_110 ();
 sg13cmos5l7t_fill_1 FILLER_0_121 ();
 sg13cmos5l7t_decap_3 FILLER_0_130 ();
 sg13cmos5l7t_fill_1 FILLER_0_133 ();
 sg13cmos5l7t_fill_1 FILLER_0_146 ();
 sg13cmos5l7t_decap_6 FILLER_0_160 ();
 sg13cmos5l7t_fill_1 FILLER_0_166 ();
 sg13cmos5l7t_decap_9 FILLER_0_23 ();
 sg13cmos5l7t_decap_3 FILLER_0_32 ();
 sg13cmos5l7t_fill_1 FILLER_0_35 ();
 sg13cmos5l7t_decap_9 FILLER_0_38 ();
 sg13cmos5l7t_decap_9 FILLER_0_47 ();
 sg13cmos5l7t_decap_9 FILLER_0_56 ();
 sg13cmos5l7t_decap_3 FILLER_0_65 ();
 sg13cmos5l7t_fill_1 FILLER_0_7 ();
 sg13cmos5l7t_decap_9 FILLER_0_74 ();
 sg13cmos5l7t_decap_9 FILLER_0_83 ();
 sg13cmos5l7t_decap_3 FILLER_0_92 ();
 sg13cmos5l7t_fill_2 FILLER_0_95 ();
 sg13cmos5l7t_decap_6 FILLER_10_1 ();
 sg13cmos5l7t_decap_6 FILLER_10_159 ();
 sg13cmos5l7t_fill_2 FILLER_10_165 ();
 sg13cmos5l7t_fill_2 FILLER_10_35 ();
 sg13cmos5l7t_decap_3 FILLER_10_39 ();
 sg13cmos5l7t_fill_1 FILLER_10_47 ();
 sg13cmos5l7t_fill_1 FILLER_10_65 ();
 sg13cmos5l7t_fill_1 FILLER_10_7 ();
 sg13cmos5l7t_decap_6 FILLER_11_1 ();
 sg13cmos5l7t_fill_1 FILLER_11_110 ();
 sg13cmos5l7t_fill_1 FILLER_11_155 ();
 sg13cmos5l7t_decap_6 FILLER_11_160 ();
 sg13cmos5l7t_fill_1 FILLER_11_166 ();
 sg13cmos5l7t_fill_2 FILLER_11_29 ();
 sg13cmos5l7t_fill_1 FILLER_11_7 ();
 sg13cmos5l7t_decap_3 FILLER_11_70 ();
 sg13cmos5l7t_fill_1 FILLER_11_73 ();
 sg13cmos5l7t_fill_1 FILLER_11_83 ();
 sg13cmos5l7t_decap_9 FILLER_12_1 ();
 sg13cmos5l7t_fill_1 FILLER_12_10 ();
 sg13cmos5l7t_fill_1 FILLER_12_110 ();
 sg13cmos5l7t_decap_9 FILLER_12_157 ();
 sg13cmos5l7t_fill_1 FILLER_12_166 ();
 sg13cmos5l7t_decap_6 FILLER_13_1 ();
 sg13cmos5l7t_fill_2 FILLER_13_114 ();
 sg13cmos5l7t_decap_9 FILLER_13_157 ();
 sg13cmos5l7t_fill_1 FILLER_13_166 ();
 sg13cmos5l7t_fill_1 FILLER_13_26 ();
 sg13cmos5l7t_fill_1 FILLER_13_52 ();
 sg13cmos5l7t_fill_2 FILLER_13_7 ();
 sg13cmos5l7t_fill_2 FILLER_13_89 ();
 sg13cmos5l7t_decap_3 FILLER_13_99 ();
 sg13cmos5l7t_decap_6 FILLER_14_1 ();
 sg13cmos5l7t_decap_6 FILLER_14_160 ();
 sg13cmos5l7t_fill_1 FILLER_14_166 ();
 sg13cmos5l7t_decap_3 FILLER_14_65 ();
 sg13cmos5l7t_fill_1 FILLER_14_68 ();
 sg13cmos5l7t_fill_1 FILLER_14_7 ();
 sg13cmos5l7t_decap_6 FILLER_15_1 ();
 sg13cmos5l7t_decap_3 FILLER_15_106 ();
 sg13cmos5l7t_decap_9 FILLER_15_157 ();
 sg13cmos5l7t_fill_1 FILLER_15_166 ();
 sg13cmos5l7t_fill_2 FILLER_15_40 ();
 sg13cmos5l7t_decap_3 FILLER_15_49 ();
 sg13cmos5l7t_fill_1 FILLER_15_52 ();
 sg13cmos5l7t_fill_1 FILLER_15_7 ();
 sg13cmos5l7t_fill_1 FILLER_15_76 ();
 sg13cmos5l7t_decap_6 FILLER_16_1 ();
 sg13cmos5l7t_fill_2 FILLER_16_109 ();
 sg13cmos5l7t_decap_9 FILLER_16_158 ();
 sg13cmos5l7t_fill_2 FILLER_16_7 ();
 sg13cmos5l7t_fill_2 FILLER_16_79 ();
 sg13cmos5l7t_fill_1 FILLER_16_86 ();
 sg13cmos5l7t_decap_6 FILLER_17_1 ();
 sg13cmos5l7t_fill_1 FILLER_17_115 ();
 sg13cmos5l7t_decap_3 FILLER_17_120 ();
 sg13cmos5l7t_fill_1 FILLER_17_130 ();
 sg13cmos5l7t_fill_2 FILLER_17_146 ();
 sg13cmos5l7t_decap_9 FILLER_17_157 ();
 sg13cmos5l7t_fill_1 FILLER_17_166 ();
 sg13cmos5l7t_fill_1 FILLER_17_52 ();
 sg13cmos5l7t_fill_1 FILLER_17_7 ();
 sg13cmos5l7t_decap_9 FILLER_18_1 ();
 sg13cmos5l7t_fill_1 FILLER_18_10 ();
 sg13cmos5l7t_fill_1 FILLER_18_134 ();
 sg13cmos5l7t_decap_6 FILLER_18_160 ();
 sg13cmos5l7t_fill_1 FILLER_18_166 ();
 sg13cmos5l7t_fill_1 FILLER_18_48 ();
 sg13cmos5l7t_fill_1 FILLER_18_56 ();
 sg13cmos5l7t_decap_3 FILLER_18_76 ();
 sg13cmos5l7t_decap_6 FILLER_19_1 ();
 sg13cmos5l7t_decap_3 FILLER_19_105 ();
 sg13cmos5l7t_fill_1 FILLER_19_108 ();
 sg13cmos5l7t_decap_3 FILLER_19_150 ();
 sg13cmos5l7t_decap_6 FILLER_19_160 ();
 sg13cmos5l7t_fill_1 FILLER_19_166 ();
 sg13cmos5l7t_fill_2 FILLER_19_51 ();
 sg13cmos5l7t_fill_1 FILLER_19_7 ();
 sg13cmos5l7t_decap_9 FILLER_1_1 ();
 sg13cmos5l7t_fill_1 FILLER_1_108 ();
 sg13cmos5l7t_fill_1 FILLER_1_120 ();
 sg13cmos5l7t_fill_1 FILLER_1_135 ();
 sg13cmos5l7t_fill_1 FILLER_1_139 ();
 sg13cmos5l7t_fill_1 FILLER_1_143 ();
 sg13cmos5l7t_decap_6 FILLER_1_160 ();
 sg13cmos5l7t_fill_1 FILLER_1_166 ();
 sg13cmos5l7t_decap_3 FILLER_1_19 ();
 sg13cmos5l7t_decap_3 FILLER_1_43 ();
 sg13cmos5l7t_decap_3 FILLER_1_60 ();
 sg13cmos5l7t_fill_1 FILLER_1_63 ();
 sg13cmos5l7t_decap_3 FILLER_1_85 ();
 sg13cmos5l7t_fill_1 FILLER_1_93 ();
 sg13cmos5l7t_decap_6 FILLER_20_1 ();
 sg13cmos5l7t_fill_1 FILLER_20_115 ();
 sg13cmos5l7t_decap_9 FILLER_20_154 ();
 sg13cmos5l7t_decap_3 FILLER_20_163 ();
 sg13cmos5l7t_fill_1 FILLER_20_166 ();
 sg13cmos5l7t_fill_1 FILLER_20_59 ();
 sg13cmos5l7t_fill_1 FILLER_20_7 ();
 sg13cmos5l7t_fill_1 FILLER_20_71 ();
 sg13cmos5l7t_fill_2 FILLER_20_95 ();
 sg13cmos5l7t_decap_6 FILLER_2_1 ();
 sg13cmos5l7t_fill_2 FILLER_2_104 ();
 sg13cmos5l7t_fill_1 FILLER_2_110 ();
 sg13cmos5l7t_fill_2 FILLER_2_118 ();
 sg13cmos5l7t_decap_3 FILLER_2_124 ();
 sg13cmos5l7t_decap_9 FILLER_2_158 ();
 sg13cmos5l7t_decap_3 FILLER_2_16 ();
 sg13cmos5l7t_decap_9 FILLER_2_24 ();
 sg13cmos5l7t_decap_3 FILLER_2_33 ();
 sg13cmos5l7t_fill_1 FILLER_2_36 ();
 sg13cmos5l7t_decap_9 FILLER_2_39 ();
 sg13cmos5l7t_decap_3 FILLER_2_48 ();
 sg13cmos5l7t_fill_2 FILLER_2_51 ();
 sg13cmos5l7t_fill_2 FILLER_2_56 ();
 sg13cmos5l7t_decap_9 FILLER_2_63 ();
 sg13cmos5l7t_fill_1 FILLER_2_7 ();
 sg13cmos5l7t_decap_6 FILLER_2_72 ();
 sg13cmos5l7t_fill_1 FILLER_2_93 ();
 sg13cmos5l7t_decap_6 FILLER_3_1 ();
 sg13cmos5l7t_decap_3 FILLER_3_138 ();
 sg13cmos5l7t_fill_2 FILLER_3_141 ();
 sg13cmos5l7t_fill_2 FILLER_3_150 ();
 sg13cmos5l7t_decap_6 FILLER_3_160 ();
 sg13cmos5l7t_fill_1 FILLER_3_166 ();
 sg13cmos5l7t_fill_1 FILLER_3_19 ();
 sg13cmos5l7t_fill_2 FILLER_3_25 ();
 sg13cmos5l7t_decap_6 FILLER_3_41 ();
 sg13cmos5l7t_fill_1 FILLER_3_47 ();
 sg13cmos5l7t_decap_3 FILLER_3_55 ();
 sg13cmos5l7t_fill_2 FILLER_3_67 ();
 sg13cmos5l7t_fill_1 FILLER_3_7 ();
 sg13cmos5l7t_fill_1 FILLER_3_76 ();
 sg13cmos5l7t_fill_1 FILLER_3_81 ();
 sg13cmos5l7t_fill_1 FILLER_3_86 ();
 sg13cmos5l7t_decap_3 FILLER_3_92 ();
 sg13cmos5l7t_decap_6 FILLER_4_1 ();
 sg13cmos5l7t_fill_2 FILLER_4_106 ();
 sg13cmos5l7t_fill_2 FILLER_4_117 ();
 sg13cmos5l7t_fill_2 FILLER_4_123 ();
 sg13cmos5l7t_fill_1 FILLER_4_128 ();
 sg13cmos5l7t_fill_1 FILLER_4_139 ();
 sg13cmos5l7t_fill_2 FILLER_4_148 ();
 sg13cmos5l7t_fill_2 FILLER_4_153 ();
 sg13cmos5l7t_decap_6 FILLER_4_160 ();
 sg13cmos5l7t_fill_1 FILLER_4_166 ();
 sg13cmos5l7t_fill_1 FILLER_4_20 ();
 sg13cmos5l7t_fill_2 FILLER_4_29 ();
 sg13cmos5l7t_fill_2 FILLER_4_35 ();
 sg13cmos5l7t_decap_3 FILLER_4_39 ();
 sg13cmos5l7t_fill_2 FILLER_4_47 ();
 sg13cmos5l7t_fill_1 FILLER_4_58 ();
 sg13cmos5l7t_decap_3 FILLER_4_69 ();
 sg13cmos5l7t_fill_1 FILLER_4_7 ();
 sg13cmos5l7t_decap_3 FILLER_4_84 ();
 sg13cmos5l7t_decap_9 FILLER_5_1 ();
 sg13cmos5l7t_fill_1 FILLER_5_10 ();
 sg13cmos5l7t_fill_1 FILLER_5_104 ();
 sg13cmos5l7t_fill_1 FILLER_5_131 ();
 sg13cmos5l7t_decap_6 FILLER_5_159 ();
 sg13cmos5l7t_fill_2 FILLER_5_165 ();
 sg13cmos5l7t_fill_1 FILLER_5_20 ();
 sg13cmos5l7t_decap_6 FILLER_5_37 ();
 sg13cmos5l7t_decap_3 FILLER_5_55 ();
 sg13cmos5l7t_fill_2 FILLER_5_58 ();
 sg13cmos5l7t_decap_3 FILLER_5_94 ();
 sg13cmos5l7t_decap_6 FILLER_6_1 ();
 sg13cmos5l7t_fill_2 FILLER_6_103 ();
 sg13cmos5l7t_fill_2 FILLER_6_109 ();
 sg13cmos5l7t_decap_3 FILLER_6_113 ();
 sg13cmos5l7t_fill_1 FILLER_6_12 ();
 sg13cmos5l7t_decap_6 FILLER_6_159 ();
 sg13cmos5l7t_fill_2 FILLER_6_165 ();
 sg13cmos5l7t_fill_1 FILLER_6_39 ();
 sg13cmos5l7t_fill_1 FILLER_6_45 ();
 sg13cmos5l7t_fill_1 FILLER_6_63 ();
 sg13cmos5l7t_fill_2 FILLER_6_7 ();
 sg13cmos5l7t_fill_1 FILLER_6_95 ();
 sg13cmos5l7t_decap_9 FILLER_7_1 ();
 sg13cmos5l7t_decap_6 FILLER_7_10 ();
 sg13cmos5l7t_fill_1 FILLER_7_16 ();
 sg13cmos5l7t_decap_6 FILLER_7_160 ();
 sg13cmos5l7t_fill_1 FILLER_7_166 ();
 sg13cmos5l7t_decap_3 FILLER_7_54 ();
 sg13cmos5l7t_decap_3 FILLER_7_71 ();
 sg13cmos5l7t_decap_6 FILLER_8_1 ();
 sg13cmos5l7t_decap_3 FILLER_8_102 ();
 sg13cmos5l7t_fill_1 FILLER_8_105 ();
 sg13cmos5l7t_fill_1 FILLER_8_153 ();
 sg13cmos5l7t_decap_6 FILLER_8_159 ();
 sg13cmos5l7t_fill_2 FILLER_8_165 ();
 sg13cmos5l7t_fill_2 FILLER_8_18 ();
 sg13cmos5l7t_fill_1 FILLER_8_25 ();
 sg13cmos5l7t_decap_3 FILLER_8_39 ();
 sg13cmos5l7t_decap_3 FILLER_8_54 ();
 sg13cmos5l7t_fill_1 FILLER_8_57 ();
 sg13cmos5l7t_fill_1 FILLER_8_7 ();
 sg13cmos5l7t_fill_2 FILLER_8_70 ();
 sg13cmos5l7t_fill_1 FILLER_8_88 ();
 sg13cmos5l7t_decap_9 FILLER_9_1 ();
 sg13cmos5l7t_fill_1 FILLER_9_10 ();
 sg13cmos5l7t_fill_1 FILLER_9_111 ();
 sg13cmos5l7t_fill_2 FILLER_9_150 ();
 sg13cmos5l7t_decap_6 FILLER_9_160 ();
 sg13cmos5l7t_fill_1 FILLER_9_166 ();
 sg13cmos5l7t_decap_3 FILLER_9_24 ();
 sg13cmos5l7t_fill_2 FILLER_9_42 ();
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
 sg13cmos5l7t_nor3_0 _270_ (.A(_237_),
    .B(\a[3] ),
    .C(_252_),
    .Y(_262_));
 sg13cmos5l7t_a21oi_0 _271_ (.A1(\r2[0] ),
    .A2(_244_),
    .B1(\r2[1] ),
    .Y(_263_));
 sg13cmos5l7t_nor3_0 _272_ (.A(_242_),
    .B(_245_),
    .C(_236_),
    .Y(_020_));
 sg13cmos5l7t_mux2_1 _273_ (.A0(\a[0] ),
    .A1(\a[1] ),
    .S(_030_),
    .Y(_010_));
 sg13cmos5l7t_nor3_0 _274_ (.A(_090_),
    .B(_093_),
    .C(\a[0] ),
    .Y(_100_));
 sg13cmos5l7t_nand3_0 _275_ (.A(_238_),
    .B(_065_),
    .C(_068_),
    .Y(_101_));
 sg13cmos5l7t_o21ai_0 _276_ (.A1(_238_),
    .A2(_087_),
    .B1(_101_),
    .Y(_102_));
 sg13cmos5l7t_nand2_0 _277_ (.A(_257_),
    .B(_102_),
    .Y(_103_));
 sg13cmos5l7t_o21ai_0 _278_ (.A1(\spl[0] ),
    .A2(_061_),
    .B1(_103_),
    .Y(_104_));
 sg13cmos5l7t_nor2_0 _279_ (.A(_100_),
    .B(_104_),
    .Y(_105_));
 sg13cmos5l7t_o21ai_0 _280_ (.A1(\dt[2] ),
    .A2(_094_),
    .B1(_105_),
    .Y(_106_));
 sg13cmos5l7t_nor2_0 _281_ (.A(_238_),
    .B(_251_),
    .Y(_107_));
 sg13cmos5l7t_nand2_0 _282_ (.A(_245_),
    .B(_107_),
    .Y(_108_));
 sg13cmos5l7t_o21ai_0 _283_ (.A1(_239_),
    .A2(_020_),
    .B1(ui_in[4]),
    .Y(_021_));
 sg13cmos5l7t_a21oi_0 _284_ (.A1(ui_in[2]),
    .A2(c),
    .B1(ui_in[4]),
    .Y(_109_));
 sg13cmos5l7t_o21ai_0 _285_ (.A1(ui_in[2]),
    .A2(_245_),
    .B1(_109_),
    .Y(_110_));
 sg13cmos5l7t_o21ai_0 _286_ (.A1(ui_in[6]),
    .A2(ui_in[7]),
    .B1(_110_),
    .Y(_111_));
 sg13cmos5l7t_a21oi_0 _287_ (.A1(ui_in[7]),
    .A2(_108_),
    .B1(_111_),
    .Y(_112_));
 sg13cmos5l7t_nor3_0 _288_ (.A(_234_),
    .B(_112_),
    .C(_086_),
    .Y(_113_));
 sg13cmos5l7t_o21ai_0 _289_ (.A1(_094_),
    .A2(_229_),
    .B1(_113_),
    .Y(_114_));
 sg13cmos5l7t_o21ai_0 _290_ (.A1(k),
    .A2(_227_),
    .B1(_114_),
    .Y(_115_));
 sg13cmos5l7t_nand2_0 _291_ (.A(_106_),
    .B(_115_),
    .Y(_116_));
 sg13cmos5l7t_nand2_0 _292_ (.A(_245_),
    .B(_102_),
    .Y(_117_));
 sg13cmos5l7t_o21ai_0 _293_ (.A1(_245_),
    .A2(_102_),
    .B1(_117_),
    .Y(_118_));
 sg13cmos5l7t_nand2_0 _294_ (.A(ui_in[6]),
    .B(ui_in[5]),
    .Y(_022_));
 sg13cmos5l7t_o21ai_0 _295_ (.A1(_238_),
    .A2(\ph[1] ),
    .B1(_268_),
    .Y(_119_));
 sg13cmos5l7t_a21oi_0 _296_ (.A1(ui_in[2]),
    .A2(\ph[1] ),
    .B1(_119_),
    .Y(_120_));
 sg13cmos5l7t_nand2b_0 _297_ (.A_N(\ph[1] ),
    .B(\ph[0] ),
    .Y(_121_));
 sg13cmos5l7t_a21oi_0 _298_ (.A1(_245_),
    .A2(_255_),
    .B1(_120_),
    .Y(_122_));
 sg13cmos5l7t_o21ai_0 _299_ (.A1(ui_in[1]),
    .A2(_121_),
    .B1(_122_),
    .Y(_123_));
 sg13cmos5l7t_or2_1 _300_ (.A(ui_in[5]),
    .B(_123_),
    .Y(_124_));
 sg13cmos5l7t_nor2_0 _301_ (.A(_236_),
    .B(_124_),
    .Y(_125_));
 sg13cmos5l7t_a21oi_0 _302_ (.A1(ui_in[5]),
    .A2(_118_),
    .B1(_125_),
    .Y(_126_));
 sg13cmos5l7t_nor2b_0 _303_ (.A(ui_in[7]),
    .B_N(_024_),
    .Y(_127_));
 sg13cmos5l7t_nand2_0 _304_ (.A(_236_),
    .B(_123_),
    .Y(_128_));
 sg13cmos5l7t_or2_1 _305_ (.A(_022_),
    .B(ui_in[4]),
    .Y(_023_));
 sg13cmos5l7t_nand3_0 _306_ (.A(_127_),
    .B(_128_),
    .C(_126_),
    .Y(_129_));
 sg13cmos5l7t_nor2_0 _307_ (.A(_086_),
    .B(_127_),
    .Y(_130_));
 sg13cmos5l7t_nor2_0 _308_ (.A(_252_),
    .B(_096_),
    .Y(_131_));
 sg13cmos5l7t_o21ai_0 _309_ (.A1(_094_),
    .A2(_131_),
    .B1(_130_),
    .Y(_132_));
 sg13cmos5l7t_o21ai_0 _310_ (.A1(_100_),
    .A2(_132_),
    .B1(_129_),
    .Y(_133_));
 sg13cmos5l7t_nor3_0 _311_ (.A(ui_in[2]),
    .B(ui_in[3]),
    .C(_046_),
    .Y(_134_));
 sg13cmos5l7t_xor2_1 _312_ (.A(_133_),
    .B(_213_),
    .Y(_135_));
 sg13cmos5l7t_nand2_0 _313_ (.A(_116_),
    .B(_135_),
    .Y(_136_));
 sg13cmos5l7t_o21ai_0 _314_ (.A1(_106_),
    .A2(_115_),
    .B1(_136_),
    .Y(_009_));
 sg13cmos5l7t_mux2_1 _315_ (.A0(\a[1] ),
    .A1(\a[2] ),
    .S(_030_),
    .Y(_008_));
 sg13cmos5l7t_o21ai_0 _316_ (.A1(ui_in[7]),
    .A2(_023_),
    .B1(_021_),
    .Y(_024_));
 sg13cmos5l7t_xnor2_1 _317_ (.A(_243_),
    .B(_214_),
    .Y(_137_));
 sg13cmos5l7t_mux2_1 _318_ (.A0(_137_),
    .A1(\dt[3] ),
    .S(_030_),
    .Y(_007_));
 sg13cmos5l7t_nand2_0 _319_ (.A(ui_in[7]),
    .B(_023_),
    .Y(_138_));
 sg13cmos5l7t_o21ai_0 _320_ (.A1(_134_),
    .A2(_138_),
    .B1(_246_),
    .Y(_139_));
 sg13cmos5l7t_nand3_0 _321_ (.A(_255_),
    .B(_260_),
    .C(_024_),
    .Y(_140_));
 sg13cmos5l7t_nand2b_0 _322_ (.A_N(_095_),
    .B(_227_),
    .Y(_141_));
 sg13cmos5l7t_nand2_0 _323_ (.A(c),
    .B(_140_),
    .Y(_142_));
 sg13cmos5l7t_mux2_1 _324_ (.A0(_216_),
    .A1(_142_),
    .S(_141_),
    .Y(_143_));
 sg13cmos5l7t_o21ai_0 _325_ (.A1(_259_),
    .A2(_140_),
    .B1(_143_),
    .Y(c_next));
 sg13cmos5l7t_nor3_0 _326_ (.A(ui_in[2]),
    .B(_245_),
    .C(_029_),
    .Y(_144_));
 sg13cmos5l7t_nand2_0 _327_ (.A(ui_in[7]),
    .B(ui_in[4]),
    .Y(_025_));
 sg13cmos5l7t_nand2_0 _328_ (.A(_240_),
    .B(_144_),
    .Y(_145_));
 sg13cmos5l7t_nand2b_0 _329_ (.A_N(_208_),
    .B(_145_),
    .Y(_146_));
 sg13cmos5l7t_nand2_0 _330_ (.A(_268_),
    .B(_146_),
    .Y(_147_));
 sg13cmos5l7t_nor2_0 _331_ (.A(\ph[0] ),
    .B(_146_),
    .Y(_148_));
 sg13cmos5l7t_nand2_0 _332_ (.A(\r1[0] ),
    .B(_148_),
    .Y(_149_));
 sg13cmos5l7t_o21ai_0 _333_ (.A1(_250_),
    .A2(net1),
    .B1(_149_),
    .Y(_150_));
 sg13cmos5l7t_a21oi_0 _334_ (.A1(_255_),
    .A2(c_next),
    .B1(_150_),
    .Y(_151_));
 sg13cmos5l7t_o21ai_0 _335_ (.A1(_249_),
    .A2(_121_),
    .B1(_151_),
    .Y(\high[4] ));
 sg13cmos5l7t_xnor2_1 _336_ (.A(_081_),
    .B(_088_),
    .Y(_152_));
 sg13cmos5l7t_nor2_0 _337_ (.A(_254_),
    .B(_152_),
    .Y(_153_));
 sg13cmos5l7t_nand3_0 _338_ (.A(ui_in[7]),
    .B(ui_in[4]),
    .C(_240_),
    .Y(_026_));
 sg13cmos5l7t_nand2_0 _339_ (.A(_027_),
    .B(_085_),
    .Y(_154_));
 sg13cmos5l7t_o21ai_0 _340_ (.A1(_106_),
    .A2(_115_),
    .B1(_116_),
    .Y(_155_));
 sg13cmos5l7t_xnor2_1 _341_ (.A(_133_),
    .B(_155_),
    .Y(_156_));
 sg13cmos5l7t_nand2b_0 _342_ (.A_N(_156_),
    .B(_154_),
    .Y(_157_));
 sg13cmos5l7t_nand3_0 _343_ (.A(ui_in[6]),
    .B(\a[0] ),
    .C(_073_),
    .Y(_158_));
 sg13cmos5l7t_nor2_0 _344_ (.A(_126_),
    .B(_158_),
    .Y(_159_));
 sg13cmos5l7t_nor2_0 _345_ (.A(ui_in[4]),
    .B(_128_),
    .Y(_160_));
 sg13cmos5l7t_a21oi_0 _346_ (.A1(_247_),
    .A2(_124_),
    .B1(_160_),
    .Y(_161_));
 sg13cmos5l7t_a21oi_0 _347_ (.A1(_242_),
    .A2(_245_),
    .B1(_102_),
    .Y(_162_));
 sg13cmos5l7t_o21ai_0 _348_ (.A1(_236_),
    .A2(_162_),
    .B1(_128_),
    .Y(_163_));
 sg13cmos5l7t_nand2_0 _349_ (.A(_024_),
    .B(_026_),
    .Y(_027_));
 sg13cmos5l7t_nor2b_0 _350_ (.A(_163_),
    .B_N(ui_in[4]),
    .Y(_164_));
 sg13cmos5l7t_nor2_0 _351_ (.A(_161_),
    .B(_164_),
    .Y(_165_));
 sg13cmos5l7t_nor3_0 _352_ (.A(ui_in[7]),
    .B(_165_),
    .C(_159_),
    .Y(_166_));
 sg13cmos5l7t_a21oi_0 _353_ (.A1(ui_in[6]),
    .A2(_123_),
    .B1(_082_),
    .Y(_167_));
 sg13cmos5l7t_or3_1 _354_ (.A(_154_),
    .B(_167_),
    .C(_166_),
    .Y(_168_));
 sg13cmos5l7t_o21ai_0 _355_ (.A1(_218_),
    .A2(_168_),
    .B1(_157_),
    .Y(_169_));
 sg13cmos5l7t_nor2_0 _356_ (.A(_083_),
    .B(_117_),
    .Y(_170_));
 sg13cmos5l7t_nor2_0 _357_ (.A(_169_),
    .B(_170_),
    .Y(_171_));
 sg13cmos5l7t_o21ai_0 _358_ (.A1(pend),
    .A2(_085_),
    .B1(_139_),
    .Y(_172_));
 sg13cmos5l7t_o21ai_0 _359_ (.A1(_153_),
    .A2(_171_),
    .B1(_172_),
    .Y(_173_));
 sg13cmos5l7t_nor2_0 _360_ (.A(_022_),
    .B(_025_),
    .Y(_028_));
 sg13cmos5l7t_and2_1 _361_ (.A(_227_),
    .B(_172_),
    .Y(_174_));
 sg13cmos5l7t_o21ai_0 _362_ (.A1(z),
    .A2(_174_),
    .B1(_173_),
    .Y(_175_));
 sg13cmos5l7t_nor2_0 _363_ (.A(\dt[1] ),
    .B(_121_),
    .Y(_176_));
 sg13cmos5l7t_a21oi_0 _364_ (.A1(_253_),
    .A2(_148_),
    .B1(_176_),
    .Y(_177_));
 sg13cmos5l7t_o21ai_0 _365_ (.A1(\sph[1] ),
    .A2(_147_),
    .B1(_177_),
    .Y(_178_));
 sg13cmos5l7t_a21oi_0 _366_ (.A1(_255_),
    .A2(_175_),
    .B1(_178_),
    .Y(\high[5] ));
 sg13cmos5l7t_or2_1 _367_ (.A(_255_),
    .B(_148_),
    .Y(_179_));
 sg13cmos5l7t_nand2_0 _368_ (.A(ui_in[1]),
    .B(_144_),
    .Y(_180_));
 sg13cmos5l7t_mux2_1 _369_ (.A0(\spl[0] ),
    .A1(\r0[0] ),
    .S(_180_),
    .Y(_181_));
 sg13cmos5l7t_nor2_0 _370_ (.A(_242_),
    .B(_083_),
    .Y(_182_));
 sg13cmos5l7t_nand3_0 _371_ (.A(_246_),
    .B(_028_),
    .C(ui_in[0]),
    .Y(_029_));
 sg13cmos5l7t_o21ai_0 _372_ (.A1(_257_),
    .A2(_182_),
    .B1(_246_),
    .Y(_183_));
 sg13cmos5l7t_nand3_0 _373_ (.A(_238_),
    .B(_240_),
    .C(_261_),
    .Y(_184_));
 sg13cmos5l7t_nand2_0 _374_ (.A(_181_),
    .B(_184_),
    .Y(_185_));
 sg13cmos5l7t_o21ai_0 _375_ (.A1(_184_),
    .A2(_223_),
    .B1(_185_),
    .Y(_001_));
 sg13cmos5l7t_nor2b_0 _376_ (.A(net1),
    .B_N(\sph[2] ),
    .Y(_186_));
 sg13cmos5l7t_a21oi_0 _377_ (.A1(\r1[2] ),
    .A2(_179_),
    .B1(_186_),
    .Y(_187_));
 sg13cmos5l7t_o21ai_0 _378_ (.A1(_243_),
    .A2(_121_),
    .B1(_187_),
    .Y(\high[6] ));
 sg13cmos5l7t_nor2b_0 _379_ (.A(net1),
    .B_N(\sph[3] ),
    .Y(_188_));
 sg13cmos5l7t_a21oi_0 _380_ (.A1(\r1[3] ),
    .A2(_179_),
    .B1(_188_),
    .Y(_189_));
 sg13cmos5l7t_o21ai_0 _381_ (.A1(_235_),
    .A2(_121_),
    .B1(_189_),
    .Y(\high[7] ));
 sg13cmos5l7t_nor2_0 _382_ (.A(\dt[1] ),
    .B(_263_),
    .Y(_264_));
 sg13cmos5l7t_or3_1 _383_ (.A(_029_),
    .B(_234_),
    .C(_027_),
    .Y(_030_));
 sg13cmos5l7t_a21oi_0 _384_ (.A1(_236_),
    .A2(_238_),
    .B1(_183_),
    .Y(_190_));
 sg13cmos5l7t_nand2_0 _385_ (.A(_240_),
    .B(_190_),
    .Y(_191_));
 sg13cmos5l7t_mux2_1 _386_ (.A0(_223_),
    .A1(_152_),
    .S(ui_in[4]),
    .Y(_192_));
 sg13cmos5l7t_mux2_1 _387_ (.A0(\sph[0] ),
    .A1(\r1[0] ),
    .S(_180_),
    .Y(_193_));
 sg13cmos5l7t_nand2_0 _388_ (.A(_191_),
    .B(_193_),
    .Y(_194_));
 sg13cmos5l7t_o21ai_0 _389_ (.A1(_191_),
    .A2(_192_),
    .B1(_194_),
    .Y(_002_));
 sg13cmos5l7t_nand3_0 _390_ (.A(ui_in[1]),
    .B(_261_),
    .C(_238_),
    .Y(_195_));
 sg13cmos5l7t_nand2_0 _391_ (.A(\r2[0] ),
    .B(_195_),
    .Y(_196_));
 sg13cmos5l7t_o21ai_0 _392_ (.A1(_223_),
    .A2(_195_),
    .B1(_196_),
    .Y(_003_));
 sg13cmos5l7t_or2_1 _393_ (.A(\r1[0] ),
    .B(_145_),
    .Y(_197_));
 sg13cmos5l7t_nor2b_0 _394_ (.A(_030_),
    .B_N(_019_),
    .Y(_031_));
 sg13cmos5l7t_o21ai_0 _395_ (.A1(\sph[0] ),
    .A2(_146_),
    .B1(_197_),
    .Y(_198_));
 sg13cmos5l7t_a21oi_0 _396_ (.A1(_208_),
    .A2(_152_),
    .B1(_198_),
    .Y(_006_));
 sg13cmos5l7t_nor2_0 _397_ (.A(_227_),
    .B(_255_),
    .Y(_269_));
 sg13cmos5l7t_mux2_1 _398_ (.A0(\ins[0] ),
    .A1(\pc[1] ),
    .S(_033_),
    .Y(\low[1] ));
 sg13cmos5l7t_nand2_0 _399_ (.A(\pc[1] ),
    .B(\pc[2] ),
    .Y(_199_));
 sg13cmos5l7t_nor2_0 _400_ (.A(_052_),
    .B(_199_),
    .Y(\inc[3] ));
 sg13cmos5l7t_mux2_1 _401_ (.A0(\ins[1] ),
    .A1(\pc[2] ),
    .S(_033_),
    .Y(\low[2] ));
 sg13cmos5l7t_mux2_1 _402_ (.A0(\ins[2] ),
    .A1(\pc[3] ),
    .S(net2),
    .Y(\low[3] ));
 sg13cmos5l7t_o21ai_0 _403_ (.A1(_236_),
    .A2(_021_),
    .B1(_260_),
    .Y(_200_));
 sg13cmos5l7t_nand2_0 _404_ (.A(_095_),
    .B(_200_),
    .Y(_201_));
 sg13cmos5l7t_or3_1 _405_ (.A(_235_),
    .B(_030_),
    .C(_018_),
    .Y(_032_));
 sg13cmos5l7t_mux2_1 _406_ (.A0(\a[0] ),
    .A1(_171_),
    .S(_201_),
    .Y(_202_));
 sg13cmos5l7t_mux2_1 _407_ (.A0(_202_),
    .A1(\pc[7] ),
    .S(net2),
    .Y(\low[7] ));
 sg13cmos5l7t_mux2_1 _408_ (.A0(\pc[11] ),
    .A1(\pc[0] ),
    .S(_033_),
    .Y(\low[0] ));
 sg13cmos5l7t_and3_1 _409_ (.A(ui_in[1]),
    .B(_190_),
    .C(_192_),
    .Y(_203_));
 sg13cmos5l7t_a21oi_0 _410_ (.A1(ui_in[1]),
    .A2(_190_),
    .B1(\dt[1] ),
    .Y(_204_));
 sg13cmos5l7t_nor2_0 _411_ (.A(_237_),
    .B(_258_),
    .Y(_205_));
 sg13cmos5l7t_mux2_1 _412_ (.A0(\a[3] ),
    .A1(\pc[6] ),
    .S(net2),
    .Y(\low[6] ));
 sg13cmos5l7t_mux2_1 _413_ (.A0(_098_),
    .A1(_202_),
    .S(_030_),
    .Y(_000_));
 sg13cmos5l7t_nor3_0 _414_ (.A(ui_in[3]),
    .B(_033_),
    .C(pend),
    .Y(_206_));
 sg13cmos5l7t_nand2_0 _415_ (.A(_206_),
    .B(_028_),
    .Y(_207_));
 sg13cmos5l7t_o21ai_0 _416_ (.A1(_249_),
    .A2(_031_),
    .B1(_032_),
    .Y(_015_));
 sg13cmos5l7t_nor2_0 _417_ (.A(_061_),
    .B(pend),
    .Y(_208_));
 sg13cmos5l7t_nor2_0 _418_ (.A(_045_),
    .B(_208_),
    .Y(_209_));
 sg13cmos5l7t_mux2_1 _419_ (.A0(_096_),
    .A1(_209_),
    .S(_095_),
    .Y(_210_));
 sg13cmos5l7t_nor3_0 _420_ (.A(_263_),
    .B(_262_),
    .C(_258_),
    .Y(_211_));
 sg13cmos5l7t_nand2_0 _421_ (.A(_134_),
    .B(_234_),
    .Y(_212_));
 sg13cmos5l7t_nor2_0 _422_ (.A(_212_),
    .B(_026_),
    .Y(_213_));
 sg13cmos5l7t_nor3_0 _423_ (.A(_266_),
    .B(_267_),
    .C(_258_),
    .Y(_214_));
 sg13cmos5l7t_and2_1 _424_ (.A(\r2[0] ),
    .B(\a[0] ),
    .Y(_215_));
 sg13cmos5l7t_o21ai_0 _425_ (.A1(_215_),
    .A2(\dt[1] ),
    .B1(_229_),
    .Y(_216_));
 sg13cmos5l7t_mux2_1 _426_ (.A0(_107_),
    .A1(\a[1] ),
    .S(_033_),
    .Y(_217_));
 sg13cmos5l7t_nand2_0 _427_ (.A(\ph[0] ),
    .B(\ph[1] ),
    .Y(_033_));
 sg13cmos5l7t_nor2b_0 _428_ (.A(_025_),
    .B_N(_217_),
    .Y(_218_));
 sg13cmos5l7t_mux2_1 _429_ (.A0(\spl[0] ),
    .A1(\r2[3] ),
    .S(net1),
    .Y(_219_));
 sg13cmos5l7t_mux2_1 _430_ (.A0(_219_),
    .A1(\r0[0] ),
    .S(_179_),
    .Y(\high[0] ));
 sg13cmos5l7t_mux2_1 _431_ (.A0(\spl[1] ),
    .A1(\r2[0] ),
    .S(net1),
    .Y(_220_));
 sg13cmos5l7t_mux2_1 _432_ (.A0(_220_),
    .A1(\r0[1] ),
    .S(_179_),
    .Y(\high[1] ));
 sg13cmos5l7t_mux2_1 _433_ (.A0(\spl[2] ),
    .A1(\r2[1] ),
    .S(net1),
    .Y(_221_));
 sg13cmos5l7t_mux2_1 _434_ (.A0(_221_),
    .A1(\r0[2] ),
    .S(_179_),
    .Y(\high[2] ));
 sg13cmos5l7t_mux2_1 _435_ (.A0(\spl[3] ),
    .A1(\r2[2] ),
    .S(net1),
    .Y(_222_));
 sg13cmos5l7t_mux2_1 _436_ (.A0(_222_),
    .A1(\r0[3] ),
    .S(_179_),
    .Y(\high[3] ));
 sg13cmos5l7t_nand2b_0 _437_ (.A_N(_100_),
    .B(_157_),
    .Y(_223_));
 sg13cmos5l7t_mux2_1 _438_ (.A0(\a[1] ),
    .A1(\pc[4] ),
    .S(net2),
    .Y(\low[4] ));
 sg13cmos5l7t_mux2_1 _439_ (.A0(_156_),
    .A1(\r0[0] ),
    .S(ui_in[6]),
    .Y(_224_));
 sg13cmos5l7t_mux2_1 _440_ (.A0(\spl[0] ),
    .A1(_224_),
    .S(_146_),
    .Y(_005_));
 sg13cmos5l7t_mux2_1 _441_ (.A0(_156_),
    .A1(k),
    .S(_255_),
    .Y(_225_));
 sg13cmos5l7t_xor2_1 _442_ (.A(\a[3] ),
    .B(_205_),
    .Y(_226_));
 sg13cmos5l7t_mux2_1 _443_ (.A0(_226_),
    .A1(_231_),
    .S(_030_),
    .Y(_004_));
 sg13cmos5l7t_nor2_0 _444_ (.A(\ph[1] ),
    .B(\ph[0] ),
    .Y(_227_));
 sg13cmos5l7t_or3_1 _445_ (.A(\r0[1] ),
    .B(\r0[2] ),
    .C(\r0[3] ),
    .Y(_228_));
 sg13cmos5l7t_nand2_0 _446_ (.A(\dt[1] ),
    .B(_215_),
    .Y(_229_));
 sg13cmos5l7t_nor2_0 _447_ (.A(_204_),
    .B(_203_),
    .Y(_230_));
 sg13cmos5l7t_mux2_1 _448_ (.A0(_225_),
    .A1(_230_),
    .S(_095_),
    .Y(_231_));
 sg13cmos5l7t_mux2_1 _449_ (.A0(\a[2] ),
    .A1(\a[3] ),
    .S(_030_),
    .Y(_014_));
 sg13cmos5l7t_nand3_0 _450_ (.A(\r0[1] ),
    .B(\r0[3] ),
    .C(\r0[2] ),
    .Y(_232_));
 sg13cmos5l7t_nor2_0 _451_ (.A(_232_),
    .B(_068_),
    .Y(_233_));
 sg13cmos5l7t_inv_1 _452_ (.A(_227_),
    .Y(_234_));
 sg13cmos5l7t_inv_1 _453_ (.A(\dt[3] ),
    .Y(_235_));
 sg13cmos5l7t_inv_1 _454_ (.A(ui_in[6]),
    .Y(_236_));
 sg13cmos5l7t_inv_1 _455_ (.A(\r2[0] ),
    .Y(_237_));
 sg13cmos5l7t_inv_1 _456_ (.A(ui_in[0]),
    .Y(_238_));
 sg13cmos5l7t_inv_1 _457_ (.A(ui_in[5]),
    .Y(_239_));
 sg13cmos5l7t_inv_1 _458_ (.A(ui_in[1]),
    .Y(_240_));
 sg13cmos5l7t_inv_1 _459_ (.A(jt),
    .Y(_241_));
 sg13cmos5l7t_nand2_0 _460_ (.A(jt),
    .B(pend),
    .Y(_034_));
 sg13cmos5l7t_inv_1 _461_ (.A(ui_in[2]),
    .Y(_242_));
 sg13cmos5l7t_inv_1 _462_ (.A(\dt[2] ),
    .Y(_243_));
 sg13cmos5l7t_inv_1 _463_ (.A(\a[3] ),
    .Y(_244_));
 sg13cmos5l7t_inv_1 _464_ (.A(ui_in[3]),
    .Y(_245_));
 sg13cmos5l7t_inv_1 _465_ (.A(pend),
    .Y(_246_));
 sg13cmos5l7t_inv_1 _466_ (.A(\a[0] ),
    .Y(_247_));
 sg13cmos5l7t_inv_1 _467_ (.A(\ph[0] ),
    .Y(_268_));
 sg13cmos5l7t_inv_1 _468_ (.A(\r2[3] ),
    .Y(_248_));
 sg13cmos5l7t_inv_1 _469_ (.A(\r3[3] ),
    .Y(_249_));
 sg13cmos5l7t_inv_1 _470_ (.A(\sph[0] ),
    .Y(_250_));
 sg13cmos5l7t_nor3_0 _471_ (.A(ui_in[3]),
    .B(_254_),
    .C(_240_),
    .Y(_035_));
 sg13cmos5l7t_inv_1 _472_ (.A(c),
    .Y(_251_));
 sg13cmos5l7t_inv_1 _473_ (.A(\r2[1] ),
    .Y(_252_));
 sg13cmos5l7t_inv_1 _474_ (.A(\r1[1] ),
    .Y(_253_));
 sg13cmos5l7t_inv_1 _475_ (.A(_028_),
    .Y(_254_));
 sg13cmos5l7t_inv_1 _476_ (.A(_033_),
    .Y(_255_));
 sg13cmos5l7t_inv_1 _477_ (.A(_038_),
    .Y(_256_));
 sg13cmos5l7t_inv_1 _478_ (.A(_085_),
    .Y(_257_));
 sg13cmos5l7t_inv_1 _479_ (.A(_098_),
    .Y(_258_));
 sg13cmos5l7t_inv_1 _480_ (.A(_009_),
    .Y(_259_));
 sg13cmos5l7t_inv_1 _481_ (.A(_139_),
    .Y(_260_));
 sg13cmos5l7t_nor2_0 _482_ (.A(_239_),
    .B(_035_),
    .Y(_036_));
 sg13cmos5l7t_inv_1 _483_ (.A(_175_),
    .Y(z_next));
 sg13cmos5l7t_inv_1 _484_ (.A(_183_),
    .Y(_261_));
 sg13cmos5l7t_nor2_0 _485_ (.A(_262_),
    .B(_264_),
    .Y(_265_));
 sg13cmos5l7t_and2_1 _486_ (.A(z),
    .B(_036_),
    .Y(_037_));
 sg13cmos5l7t_o21ai_0 _487_ (.A1(ui_in[0]),
    .A2(_254_),
    .B1(ui_in[4]),
    .Y(_038_));
 sg13cmos5l7t_nor3_0 _488_ (.A(_251_),
    .B(_036_),
    .C(_038_),
    .Y(_039_));
 sg13cmos5l7t_nand3_0 _489_ (.A(_245_),
    .B(_028_),
    .C(ui_in[2]),
    .Y(_040_));
 sg13cmos5l7t_o21ai_0 _490_ (.A1(z),
    .A2(_256_),
    .B1(_040_),
    .Y(_041_));
 sg13cmos5l7t_nor3_0 _491_ (.A(_039_),
    .B(_041_),
    .C(_037_),
    .Y(_042_));
 sg13cmos5l7t_nand2_0 _492_ (.A(_238_),
    .B(_240_),
    .Y(_043_));
 sg13cmos5l7t_nor3_0 _493_ (.A(_251_),
    .B(_043_),
    .C(_040_),
    .Y(_044_));
 sg13cmos5l7t_nor3_0 _494_ (.A(pend),
    .B(_042_),
    .C(_044_),
    .Y(_045_));
 sg13cmos5l7t_nand2_0 _495_ (.A(_236_),
    .B(_239_),
    .Y(_046_));
 sg13cmos5l7t_nor2b_0 _496_ (.A(_265_),
    .B_N(\r2[2] ),
    .Y(_266_));
 sg13cmos5l7t_and3_1 _497_ (.A(_022_),
    .B(_046_),
    .C(ui_in[7]),
    .Y(_047_));
 sg13cmos5l7t_nand2_0 _498_ (.A(_045_),
    .B(_047_),
    .Y(_048_));
 sg13cmos5l7t_o21ai_0 _499_ (.A1(_234_),
    .A2(_048_),
    .B1(_034_),
    .Y(_049_));
 sg13cmos5l7t_nand2_0 _500_ (.A(ui_in[1]),
    .B(_049_),
    .Y(_050_));
 sg13cmos5l7t_or2_1 _501_ (.A(kp),
    .B(_227_),
    .Y(_051_));
 sg13cmos5l7t_nand2_0 _502_ (.A(\pc[0] ),
    .B(_051_),
    .Y(_052_));
 sg13cmos5l7t_nor2b_0 _503_ (.A(_052_),
    .B_N(_048_),
    .Y(_053_));
 sg13cmos5l7t_nand2_0 _504_ (.A(\pc[1] ),
    .B(_053_),
    .Y(_054_));
 sg13cmos5l7t_o21ai_0 _505_ (.A1(\pc[1] ),
    .A2(_053_),
    .B1(_054_),
    .Y(_055_));
 sg13cmos5l7t_o21ai_0 _506_ (.A1(_049_),
    .A2(_055_),
    .B1(_050_),
    .Y(\ins[1] ));
 sg13cmos5l7t_nor2b_0 _507_ (.A(\r2[2] ),
    .B_N(_265_),
    .Y(_267_));
 sg13cmos5l7t_xnor2_1 _508_ (.A(\pc[2] ),
    .B(_054_),
    .Y(_056_));
 sg13cmos5l7t_mux2_1 _509_ (.A0(_056_),
    .A1(ui_in[2]),
    .S(_049_),
    .Y(\ins[2] ));
 sg13cmos5l7t_xor2_1 _510_ (.A(\pc[0] ),
    .B(_051_),
    .Y(_057_));
 sg13cmos5l7t_mux2_1 _511_ (.A0(ui_in[3]),
    .A1(\pc[0] ),
    .S(\ph[1] ),
    .Y(_058_));
 sg13cmos5l7t_mux2_1 _512_ (.A0(_058_),
    .A1(_057_),
    .S(_048_),
    .Y(_059_));
 sg13cmos5l7t_mux2_1 _513_ (.A0(_059_),
    .A1(ui_in[0]),
    .S(_049_),
    .Y(\ins[0] ));
 sg13cmos5l7t_o21ai_0 _514_ (.A1(_246_),
    .A2(_255_),
    .B1(_207_),
    .Y(_013_));
 sg13cmos5l7t_nor3_0 _515_ (.A(_242_),
    .B(_245_),
    .C(_026_),
    .Y(_060_));
 sg13cmos5l7t_nand3_0 _516_ (.A(_236_),
    .B(_239_),
    .C(_060_),
    .Y(_061_));
 sg13cmos5l7t_nand2b_0 _517_ (.A_N(_061_),
    .B(_238_),
    .Y(_062_));
 sg13cmos5l7t_nor2_0 _518_ (.A(\dt[2] ),
    .B(_267_),
    .Y(_016_));
 sg13cmos5l7t_nand3_0 _519_ (.A(\spl[1] ),
    .B(\spl[2] ),
    .C(\spl[3] ),
    .Y(_063_));
 sg13cmos5l7t_nor2b_0 _520_ (.A(_063_),
    .B_N(\spl[0] ),
    .Y(_064_));
 sg13cmos5l7t_nand2_0 _521_ (.A(\r2[0] ),
    .B(ui_in[1]),
    .Y(_065_));
 sg13cmos5l7t_nand2_0 _522_ (.A(\r2[3] ),
    .B(\r2[2] ),
    .Y(_066_));
 sg13cmos5l7t_nor3_0 _523_ (.A(_252_),
    .B(_065_),
    .C(_066_),
    .Y(_067_));
 sg13cmos5l7t_nand2_0 _524_ (.A(_240_),
    .B(\r0[0] ),
    .Y(_068_));
 sg13cmos5l7t_nor3_0 _525_ (.A(ui_in[2]),
    .B(_067_),
    .C(_233_),
    .Y(_069_));
 sg13cmos5l7t_nor3_0 _526_ (.A(ui_in[1]),
    .B(\r0[0] ),
    .C(_228_),
    .Y(_070_));
 sg13cmos5l7t_nor3_0 _527_ (.A(\r2[3] ),
    .B(\r2[1] ),
    .C(\r2[2] ),
    .Y(_071_));
 sg13cmos5l7t_and3_1 _528_ (.A(_237_),
    .B(ui_in[1]),
    .C(_071_),
    .Y(_072_));
 sg13cmos5l7t_nor2_0 _529_ (.A(_266_),
    .B(_016_),
    .Y(_017_));
 sg13cmos5l7t_nand2_0 _530_ (.A(ui_in[5]),
    .B(ui_in[2]),
    .Y(_073_));
 sg13cmos5l7t_nor3_0 _531_ (.A(_070_),
    .B(_073_),
    .C(_072_),
    .Y(_074_));
 sg13cmos5l7t_nor2_0 _532_ (.A(\spl[0] ),
    .B(\spl[1] ),
    .Y(_075_));
 sg13cmos5l7t_nor2_0 _533_ (.A(\spl[2] ),
    .B(\spl[3] ),
    .Y(_076_));
 sg13cmos5l7t_a21oi_0 _534_ (.A1(_075_),
    .A2(_076_),
    .B1(_238_),
    .Y(_077_));
 sg13cmos5l7t_or3_1 _535_ (.A(_234_),
    .B(_077_),
    .C(_074_),
    .Y(_078_));
 sg13cmos5l7t_nor2_0 _536_ (.A(_069_),
    .B(_078_),
    .Y(_079_));
 sg13cmos5l7t_o21ai_0 _537_ (.A1(_062_),
    .A2(_064_),
    .B1(_079_),
    .Y(_080_));
 sg13cmos5l7t_o21ai_0 _538_ (.A1(_241_),
    .A2(_227_),
    .B1(_080_),
    .Y(_081_));
 sg13cmos5l7t_nand2b_0 _539_ (.A_N(ui_in[4]),
    .B(ui_in[7]),
    .Y(_082_));
 sg13cmos5l7t_xor2_1 _540_ (.A(_248_),
    .B(_017_),
    .Y(_018_));
 sg13cmos5l7t_or2_1 _541_ (.A(_046_),
    .B(_082_),
    .Y(_083_));
 sg13cmos5l7t_o21ai_0 _542_ (.A1(ui_in[0]),
    .A2(_254_),
    .B1(_083_),
    .Y(_084_));
 sg13cmos5l7t_nand2_0 _543_ (.A(ui_in[3]),
    .B(_084_),
    .Y(_085_));
 sg13cmos5l7t_o21ai_0 _544_ (.A1(ui_in[2]),
    .A2(_085_),
    .B1(_062_),
    .Y(_086_));
 sg13cmos5l7t_mux2_1 _545_ (.A0(\dt[1] ),
    .A1(\r1[0] ),
    .S(_240_),
    .Y(_087_));
 sg13cmos5l7t_mux2_1 _546_ (.A0(\sph[0] ),
    .A1(_087_),
    .S(_061_),
    .Y(_088_));
 sg13cmos5l7t_xnor2_1 _547_ (.A(_086_),
    .B(_088_),
    .Y(_089_));
 sg13cmos5l7t_nand2_0 _548_ (.A(_061_),
    .B(_085_),
    .Y(_090_));
 sg13cmos5l7t_nand2_0 _549_ (.A(ui_in[4]),
    .B(_090_),
    .Y(_091_));
 sg13cmos5l7t_a21oi_0 _550_ (.A1(_081_),
    .A2(_089_),
    .B1(_091_),
    .Y(_092_));
 sg13cmos5l7t_nand2_0 _551_ (.A(_235_),
    .B(_018_),
    .Y(_019_));
 sg13cmos5l7t_nor2b_0 _552_ (.A(_022_),
    .B_N(_060_),
    .Y(_093_));
 sg13cmos5l7t_nand2_0 _553_ (.A(_085_),
    .B(_093_),
    .Y(_094_));
 sg13cmos5l7t_nand2b_0 _554_ (.A_N(_094_),
    .B(_246_),
    .Y(_095_));
 sg13cmos5l7t_mux2_1 _555_ (.A0(_247_),
    .A1(_241_),
    .S(_234_),
    .Y(_096_));
 sg13cmos5l7t_o21ai_0 _556_ (.A1(_092_),
    .A2(_210_),
    .B1(_034_),
    .Y(_012_));
 sg13cmos5l7t_o21ai_0 _557_ (.A1(_248_),
    .A2(_017_),
    .B1(_019_),
    .Y(_097_));
 sg13cmos5l7t_nand2_0 _558_ (.A(_249_),
    .B(_097_),
    .Y(_098_));
 sg13cmos5l7t_xor2_1 _559_ (.A(\dt[1] ),
    .B(_211_),
    .Y(_099_));
 sg13cmos5l7t_mux2_1 _560_ (.A0(_099_),
    .A1(\dt[2] ),
    .S(_030_),
    .Y(_011_));
 sg13cmos5l7t_mux2_1 _561_ (.A0(\a[2] ),
    .A1(\pc[5] ),
    .S(net2),
    .Y(\low[5] ));
 sg13cmos5l7t_dfrtp_1 _562_ (.D(c_next),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(net4),
    .Q(c));
 sg13cmos5l7t_dfrtp_1 _563_ (.D(z_next),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(z));
 sg13cmos5l7t_dfrtp_1 _564_ (.D(\r0[1] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r0[0] ));
 sg13cmos5l7t_dfrtp_1 _565_ (.D(\r0[2] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r0[1] ));
 sg13cmos5l7t_dfrtp_1 _566_ (.D(\r0[3] ),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r0[2] ));
 sg13cmos5l7t_dfrtp_1 _567_ (.D(_001_),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r0[3] ));
 sg13cmos5l7t_dfrtp_1 _568_ (.D(\r1[1] ),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r1[0] ));
 sg13cmos5l7t_dfrtp_1 _569_ (.D(\r1[2] ),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\r1[1] ));
 sg13cmos5l7t_dfrtp_1 _570_ (.D(\r1[3] ),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\r1[2] ));
 sg13cmos5l7t_dfrtp_1 _571_ (.D(_002_),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\r1[3] ));
 sg13cmos5l7t_dfrtp_1 _572_ (.D(\r2[1] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r2[0] ));
 sg13cmos5l7t_dfrtp_1 _573_ (.D(\r2[2] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r2[1] ));
 sg13cmos5l7t_dfrtp_1 _574_ (.D(\r2[3] ),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r2[2] ));
 sg13cmos5l7t_dfrtp_1 _575_ (.D(_003_),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\r2[3] ));
 sg13cmos5l7t_dfrtp_1 _576_ (.D(\spl[1] ),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\spl[0] ));
 sg13cmos5l7t_dfrtp_1 _577_ (.D(\spl[2] ),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\spl[1] ));
 sg13cmos5l7t_dfrtp_1 _578_ (.D(\spl[3] ),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\spl[2] ));
 sg13cmos5l7t_dfrtp_1 _579_ (.D(_005_),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\spl[3] ));
 sg13cmos5l7t_dfrtp_1 _580_ (.D(\sph[1] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\sph[0] ));
 sg13cmos5l7t_dfrtp_1 _581_ (.D(net11),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\sph[1] ));
 sg13cmos5l7t_dfrtp_1 _582_ (.D(net9),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\sph[2] ));
 sg13cmos5l7t_dfrtp_1 _583_ (.D(_006_),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\sph[3] ));
 sg13cmos5l7t_dfrtp_1 _584_ (.D(\inc[3] ),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(kp));
 sg13cmos5l7t_dfrtp_1 _585_ (.D(_268_),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\ph[0] ));
 sg13cmos5l7t_dfrtp_1 _586_ (.D(_269_),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\ph[1] ));
 sg13cmos5l7t_dfrtp_1 _587_ (.D(\pc[3] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[0] ));
 sg13cmos5l7t_dfrtp_1 _588_ (.D(\pc[4] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[1] ));
 sg13cmos5l7t_dfrtp_1 _589_ (.D(net8),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[2] ));
 sg13cmos5l7t_dfrtp_1 _590_ (.D(\pc[6] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\pc[3] ));
 sg13cmos5l7t_dfrtp_1 _591_ (.D(\pc[7] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[4] ));
 sg13cmos5l7t_dfrtp_1 _592_ (.D(net5),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[5] ));
 sg13cmos5l7t_dfrtp_1 _593_ (.D(net6),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\pc[6] ));
 sg13cmos5l7t_dfrtp_1 _594_ (.D(net7),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[7] ));
 sg13cmos5l7t_dfrtp_1 _595_ (.D(net10),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[8] ));
 sg13cmos5l7t_dfrtp_1 _596_ (.D(\ins[0] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\pc[9] ));
 sg13cmos5l7t_dfrtp_1 _597_ (.D(\ins[1] ),
    .CLK(clknet_3_7__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[10] ));
 sg13cmos5l7t_dfrtp_1 _598_ (.D(\ins[2] ),
    .CLK(clknet_3_4__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(\pc[11] ));
 sg13cmos5l7t_dfrtp_1 _599_ (.D(_013_),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(rst_n),
    .Q(pend));
 sg13cmos5l7t_dfrtp_1 _600_ (.D(_012_),
    .CLK(clknet_3_1__leaf_clk_regs),
    .RESET_B(net4),
    .Q(jt));
 sg13cmos5l7t_dfrtp_1 _601_ (.D(_009_),
    .CLK(clknet_3_0__leaf_clk_regs),
    .RESET_B(net4),
    .Q(k));
 sg13cmos5l7t_dfrtp_1 _602_ (.D(_011_),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\dt[1] ));
 sg13cmos5l7t_dfrtp_1 _603_ (.D(_007_),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\dt[2] ));
 sg13cmos5l7t_dfrtp_1 _604_ (.D(_015_),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\dt[3] ));
 sg13cmos5l7t_dfrtp_1 _605_ (.D(_004_),
    .CLK(clknet_3_2__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\r3[3] ));
 sg13cmos5l7t_dfrtp_1 _606_ (.D(_010_),
    .CLK(clknet_3_5__leaf_clk_regs),
    .RESET_B(net4),
    .Q(\a[0] ));
 sg13cmos5l7t_dfrtp_1 _607_ (.D(_008_),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\a[1] ));
 sg13cmos5l7t_dfrtp_1 _608_ (.D(_014_),
    .CLK(clknet_3_6__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\a[2] ));
 sg13cmos5l7t_dfrtp_1 _609_ (.D(_000_),
    .CLK(clknet_3_3__leaf_clk_regs),
    .RESET_B(net3),
    .Q(\a[3] ));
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
 sg13cmos5l7t_buf_4 clkbuf_regs_0_clk (.A(clk),
    .Y(clk_regs));
 sg13cmos5l7t_buf_4 delaybuf_0_clk (.A(clk),
    .Y(delaynet_0_clk));
 sg13cmos5l7t_buf_4 delaybuf_1_clk (.A(delaynet_0_clk),
    .Y(delaynet_1_clk));
 sg13cmos5l7t_buf_4 delaybuf_2_clk (.A(delaynet_1_clk),
    .Y(delaynet_2_clk));
 sg13cmos5l7t_buf_2 delaybuf_3_clk (.A(delaynet_2_clk),
    .Y(delaynet_3_clk));
 sg13cmos5l7t_buf_2 delaybuf_4_clk (.A(delaynet_3_clk),
    .Y(delaynet_4_clk));
 sg13cmos5l7t_buf_1 hold10 (.A(\pc[11] ),
    .Y(net10));
 sg13cmos5l7t_buf_1 hold11 (.A(\sph[2] ),
    .Y(net11));
 sg13cmos5l7t_buf_1 hold5 (.A(\pc[8] ),
    .Y(net5));
 sg13cmos5l7t_buf_1 hold6 (.A(\pc[9] ),
    .Y(net6));
 sg13cmos5l7t_buf_1 hold7 (.A(\pc[10] ),
    .Y(net7));
 sg13cmos5l7t_buf_1 hold8 (.A(\pc[5] ),
    .Y(net8));
 sg13cmos5l7t_buf_1 hold9 (.A(\sph[3] ),
    .Y(net9));
 sg13cmos5l7t_buf_4 max_cap1 (.A(_147_),
    .Y(net1));
 sg13cmos5l7t_buf_2 max_cap2 (.A(_033_),
    .Y(net2));
 sg13cmos5l7t_buf_8 max_cap3 (.A(rst_n),
    .Y(net3));
 sg13cmos5l7t_buf_8 max_cap4 (.A(rst_n),
    .Y(net4));
 sg13cmos5l7t_mux2_1 \view/_0_  (.A0(\low[0] ),
    .A1(\high[0] ),
    .S(clknet_1_0__leaf_clk),
    .Y(uo_out[0]));
 sg13cmos5l7t_mux2_1 \view/_1_  (.A0(\low[1] ),
    .A1(\high[1] ),
    .S(clknet_1_0__leaf_clk),
    .Y(uo_out[1]));
 sg13cmos5l7t_mux2_1 \view/_2_  (.A0(\low[2] ),
    .A1(\high[2] ),
    .S(clknet_1_1__leaf_clk),
    .Y(uo_out[2]));
 sg13cmos5l7t_mux2_1 \view/_3_  (.A0(\low[3] ),
    .A1(\high[3] ),
    .S(clknet_1_0__leaf_clk),
    .Y(uo_out[3]));
 sg13cmos5l7t_mux2_1 \view/_4_  (.A0(\low[4] ),
    .A1(\high[4] ),
    .S(clknet_1_0__leaf_clk),
    .Y(uo_out[4]));
 sg13cmos5l7t_mux2_1 \view/_5_  (.A0(\low[5] ),
    .A1(\high[5] ),
    .S(clknet_1_1__leaf_clk),
    .Y(uo_out[5]));
 sg13cmos5l7t_mux2_1 \view/_6_  (.A0(\low[6] ),
    .A1(\high[6] ),
    .S(clknet_1_1__leaf_clk),
    .Y(uo_out[6]));
 sg13cmos5l7t_mux2_1 \view/_7_  (.A0(\low[7] ),
    .A1(\high[7] ),
    .S(clknet_1_1__leaf_clk),
    .Y(uo_out[7]));
endmodule
