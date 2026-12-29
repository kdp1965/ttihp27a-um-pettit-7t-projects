module tt_um_pettit_adpcm_7t (clk,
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
 wire \acc[0] ;
 wire \acc[1] ;
 wire \acc[2] ;
 wire \acc[3] ;
 wire \acc[4] ;
 wire cout;
 wire cy;
 wire extra;
 wire \i[0] ;
 wire \i[1] ;
 wire \i[2] ;
 wire \i[3] ;
 wire pend;
 wire \phase[0] ;
 wire \phase[1] ;
 wire \phase[2] ;
 wire \pred[0] ;
 wire \pred[10] ;
 wire \pred[11] ;
 wire \pred[12] ;
 wire \pred[13] ;
 wire \pred[14] ;
 wire \pred[15] ;
 wire \pred[1] ;
 wire \pred[2] ;
 wire \pred[3] ;
 wire \pred[4] ;
 wire \pred[5] ;
 wire \pred[6] ;
 wire \pred[7] ;
 wire \pred[8] ;
 wire \pred[9] ;
 wire pwm;
 wire \ramp[4] ;
 wire \step[0] ;
 wire \step[10] ;
 wire \step[11] ;
 wire \step[12] ;
 wire \step[13] ;
 wire \step[14] ;
 wire \step[15] ;
 wire \step[1] ;
 wire \step[2] ;
 wire \step[3] ;
 wire \step[4] ;
 wire \step[5] ;
 wire \step[6] ;
 wire \step[7] ;
 wire \step[8] ;
 wire \step[9] ;
 wire net1;
 wire net2;
 wire net3;
 wire clknet_0_clk;
 wire clknet_3_0__leaf_clk;
 wire clknet_3_1__leaf_clk;
 wire clknet_3_2__leaf_clk;
 wire clknet_3_3__leaf_clk;
 wire clknet_3_4__leaf_clk;
 wire clknet_3_5__leaf_clk;
 wire clknet_3_6__leaf_clk;
 wire clknet_3_7__leaf_clk;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;

 sg13cmos5l7t_decap_9 FILLER_0_1 ();
 sg13cmos5l7t_decap_9 FILLER_0_10 ();
 sg13cmos5l7t_decap_6 FILLER_0_110 ();
 sg13cmos5l7t_fill_2 FILLER_0_116 ();
 sg13cmos5l7t_fill_1 FILLER_0_143 ();
 sg13cmos5l7t_fill_2 FILLER_0_146 ();
 sg13cmos5l7t_decap_6 FILLER_0_160 ();
 sg13cmos5l7t_fill_1 FILLER_0_166 ();
 sg13cmos5l7t_decap_9 FILLER_0_19 ();
 sg13cmos5l7t_decap_6 FILLER_0_28 ();
 sg13cmos5l7t_fill_2 FILLER_0_34 ();
 sg13cmos5l7t_decap_6 FILLER_0_38 ();
 sg13cmos5l7t_fill_1 FILLER_0_44 ();
 sg13cmos5l7t_fill_2 FILLER_0_70 ();
 sg13cmos5l7t_decap_9 FILLER_0_74 ();
 sg13cmos5l7t_decap_3 FILLER_0_83 ();
 sg13cmos5l7t_fill_1 FILLER_0_86 ();
 sg13cmos5l7t_decap_9 FILLER_10_1 ();
 sg13cmos5l7t_decap_9 FILLER_10_10 ();
 sg13cmos5l7t_fill_2 FILLER_10_102 ();
 sg13cmos5l7t_decap_9 FILLER_10_151 ();
 sg13cmos5l7t_decap_6 FILLER_10_160 ();
 sg13cmos5l7t_fill_1 FILLER_10_166 ();
 sg13cmos5l7t_decap_9 FILLER_10_19 ();
 sg13cmos5l7t_decap_9 FILLER_10_28 ();
 sg13cmos5l7t_fill_2 FILLER_10_81 ();
 sg13cmos5l7t_fill_1 FILLER_10_90 ();
 sg13cmos5l7t_decap_3 FILLER_10_99 ();
 sg13cmos5l7t_decap_9 FILLER_11_1 ();
 sg13cmos5l7t_decap_9 FILLER_11_10 ();
 sg13cmos5l7t_fill_2 FILLER_11_121 ();
 sg13cmos5l7t_decap_3 FILLER_11_144 ();
 sg13cmos5l7t_fill_1 FILLER_11_147 ();
 sg13cmos5l7t_decap_6 FILLER_11_160 ();
 sg13cmos5l7t_fill_1 FILLER_11_166 ();
 sg13cmos5l7t_decap_9 FILLER_11_19 ();
 sg13cmos5l7t_fill_2 FILLER_11_28 ();
 sg13cmos5l7t_fill_2 FILLER_11_72 ();
 sg13cmos5l7t_decap_3 FILLER_11_76 ();
 sg13cmos5l7t_decap_9 FILLER_12_1 ();
 sg13cmos5l7t_decap_9 FILLER_12_10 ();
 sg13cmos5l7t_decap_3 FILLER_12_140 ();
 sg13cmos5l7t_fill_1 FILLER_12_148 ();
 sg13cmos5l7t_decap_6 FILLER_12_159 ();
 sg13cmos5l7t_fill_2 FILLER_12_165 ();
 sg13cmos5l7t_decap_9 FILLER_12_19 ();
 sg13cmos5l7t_decap_9 FILLER_12_28 ();
 sg13cmos5l7t_decap_6 FILLER_12_39 ();
 sg13cmos5l7t_fill_2 FILLER_12_45 ();
 sg13cmos5l7t_fill_1 FILLER_12_98 ();
 sg13cmos5l7t_decap_9 FILLER_13_1 ();
 sg13cmos5l7t_decap_9 FILLER_13_10 ();
 sg13cmos5l7t_decap_3 FILLER_13_145 ();
 sg13cmos5l7t_decap_3 FILLER_13_150 ();
 sg13cmos5l7t_fill_1 FILLER_13_153 ();
 sg13cmos5l7t_decap_6 FILLER_13_159 ();
 sg13cmos5l7t_fill_2 FILLER_13_165 ();
 sg13cmos5l7t_decap_9 FILLER_13_19 ();
 sg13cmos5l7t_decap_6 FILLER_13_28 ();
 sg13cmos5l7t_decap_6 FILLER_13_62 ();
 sg13cmos5l7t_fill_2 FILLER_13_72 ();
 sg13cmos5l7t_fill_2 FILLER_13_88 ();
 sg13cmos5l7t_decap_9 FILLER_14_1 ();
 sg13cmos5l7t_decap_9 FILLER_14_10 ();
 sg13cmos5l7t_decap_3 FILLER_14_104 ();
 sg13cmos5l7t_fill_2 FILLER_14_118 ();
 sg13cmos5l7t_fill_1 FILLER_14_136 ();
 sg13cmos5l7t_fill_2 FILLER_14_141 ();
 sg13cmos5l7t_decap_9 FILLER_14_158 ();
 sg13cmos5l7t_decap_9 FILLER_14_19 ();
 sg13cmos5l7t_decap_9 FILLER_14_28 ();
 sg13cmos5l7t_decap_6 FILLER_14_39 ();
 sg13cmos5l7t_fill_2 FILLER_14_56 ();
 sg13cmos5l7t_decap_9 FILLER_14_67 ();
 sg13cmos5l7t_fill_2 FILLER_14_76 ();
 sg13cmos5l7t_fill_1 FILLER_14_82 ();
 sg13cmos5l7t_decap_9 FILLER_15_1 ();
 sg13cmos5l7t_decap_9 FILLER_15_10 ();
 sg13cmos5l7t_fill_2 FILLER_15_142 ();
 sg13cmos5l7t_decap_6 FILLER_15_160 ();
 sg13cmos5l7t_fill_1 FILLER_15_166 ();
 sg13cmos5l7t_decap_3 FILLER_15_19 ();
 sg13cmos5l7t_fill_1 FILLER_15_22 ();
 sg13cmos5l7t_decap_3 FILLER_15_52 ();
 sg13cmos5l7t_decap_9 FILLER_15_62 ();
 sg13cmos5l7t_decap_3 FILLER_15_71 ();
 sg13cmos5l7t_decap_6 FILLER_15_85 ();
 sg13cmos5l7t_fill_1 FILLER_15_91 ();
 sg13cmos5l7t_decap_9 FILLER_16_1 ();
 sg13cmos5l7t_decap_9 FILLER_16_10 ();
 sg13cmos5l7t_fill_1 FILLER_16_110 ();
 sg13cmos5l7t_decap_9 FILLER_16_155 ();
 sg13cmos5l7t_decap_3 FILLER_16_164 ();
 sg13cmos5l7t_decap_9 FILLER_16_19 ();
 sg13cmos5l7t_fill_2 FILLER_16_28 ();
 sg13cmos5l7t_decap_6 FILLER_16_47 ();
 sg13cmos5l7t_decap_3 FILLER_16_77 ();
 sg13cmos5l7t_fill_1 FILLER_16_88 ();
 sg13cmos5l7t_decap_9 FILLER_17_1 ();
 sg13cmos5l7t_decap_9 FILLER_17_10 ();
 sg13cmos5l7t_decap_6 FILLER_17_108 ();
 sg13cmos5l7t_decap_3 FILLER_17_118 ();
 sg13cmos5l7t_fill_1 FILLER_17_121 ();
 sg13cmos5l7t_decap_3 FILLER_17_144 ();
 sg13cmos5l7t_fill_1 FILLER_17_147 ();
 sg13cmos5l7t_decap_6 FILLER_17_160 ();
 sg13cmos5l7t_fill_1 FILLER_17_166 ();
 sg13cmos5l7t_decap_9 FILLER_17_19 ();
 sg13cmos5l7t_decap_6 FILLER_17_28 ();
 sg13cmos5l7t_fill_2 FILLER_17_34 ();
 sg13cmos5l7t_decap_9 FILLER_17_64 ();
 sg13cmos5l7t_fill_1 FILLER_17_73 ();
 sg13cmos5l7t_fill_2 FILLER_17_76 ();
 sg13cmos5l7t_decap_9 FILLER_18_1 ();
 sg13cmos5l7t_decap_9 FILLER_18_10 ();
 sg13cmos5l7t_fill_1 FILLER_18_113 ();
 sg13cmos5l7t_fill_1 FILLER_18_135 ();
 sg13cmos5l7t_decap_9 FILLER_18_157 ();
 sg13cmos5l7t_fill_1 FILLER_18_166 ();
 sg13cmos5l7t_decap_9 FILLER_18_19 ();
 sg13cmos5l7t_decap_9 FILLER_18_28 ();
 sg13cmos5l7t_decap_6 FILLER_18_60 ();
 sg13cmos5l7t_fill_1 FILLER_18_66 ();
 sg13cmos5l7t_fill_1 FILLER_18_76 ();
 sg13cmos5l7t_decap_9 FILLER_19_1 ();
 sg13cmos5l7t_decap_9 FILLER_19_10 ();
 sg13cmos5l7t_decap_6 FILLER_19_142 ();
 sg13cmos5l7t_decap_9 FILLER_19_150 ();
 sg13cmos5l7t_decap_6 FILLER_19_159 ();
 sg13cmos5l7t_fill_2 FILLER_19_165 ();
 sg13cmos5l7t_decap_6 FILLER_19_19 ();
 sg13cmos5l7t_fill_2 FILLER_19_25 ();
 sg13cmos5l7t_fill_1 FILLER_19_69 ();
 sg13cmos5l7t_fill_2 FILLER_19_76 ();
 sg13cmos5l7t_decap_9 FILLER_1_1 ();
 sg13cmos5l7t_decap_9 FILLER_1_10 ();
 sg13cmos5l7t_fill_1 FILLER_1_100 ();
 sg13cmos5l7t_fill_1 FILLER_1_122 ();
 sg13cmos5l7t_fill_2 FILLER_1_128 ();
 sg13cmos5l7t_decap_3 FILLER_1_140 ();
 sg13cmos5l7t_decap_9 FILLER_1_154 ();
 sg13cmos5l7t_decap_3 FILLER_1_163 ();
 sg13cmos5l7t_fill_1 FILLER_1_166 ();
 sg13cmos5l7t_decap_9 FILLER_1_19 ();
 sg13cmos5l7t_decap_3 FILLER_1_28 ();
 sg13cmos5l7t_fill_1 FILLER_1_31 ();
 sg13cmos5l7t_decap_3 FILLER_1_97 ();
 sg13cmos5l7t_decap_9 FILLER_20_1 ();
 sg13cmos5l7t_decap_9 FILLER_20_10 ();
 sg13cmos5l7t_fill_2 FILLER_20_106 ();
 sg13cmos5l7t_fill_1 FILLER_20_110 ();
 sg13cmos5l7t_decap_6 FILLER_20_127 ();
 sg13cmos5l7t_fill_2 FILLER_20_133 ();
 sg13cmos5l7t_fill_1 FILLER_20_143 ();
 sg13cmos5l7t_fill_1 FILLER_20_146 ();
 sg13cmos5l7t_decap_6 FILLER_20_159 ();
 sg13cmos5l7t_fill_2 FILLER_20_165 ();
 sg13cmos5l7t_decap_9 FILLER_20_19 ();
 sg13cmos5l7t_decap_6 FILLER_20_28 ();
 sg13cmos5l7t_fill_2 FILLER_20_34 ();
 sg13cmos5l7t_decap_9 FILLER_20_38 ();
 sg13cmos5l7t_decap_3 FILLER_20_47 ();
 sg13cmos5l7t_fill_1 FILLER_20_50 ();
 sg13cmos5l7t_decap_6 FILLER_20_74 ();
 sg13cmos5l7t_fill_1 FILLER_20_80 ();
 sg13cmos5l7t_decap_9 FILLER_2_1 ();
 sg13cmos5l7t_decap_9 FILLER_2_10 ();
 sg13cmos5l7t_decap_3 FILLER_2_106 ();
 sg13cmos5l7t_fill_2 FILLER_2_109 ();
 sg13cmos5l7t_decap_3 FILLER_2_113 ();
 sg13cmos5l7t_fill_2 FILLER_2_116 ();
 sg13cmos5l7t_fill_1 FILLER_2_133 ();
 sg13cmos5l7t_decap_6 FILLER_2_160 ();
 sg13cmos5l7t_fill_1 FILLER_2_166 ();
 sg13cmos5l7t_decap_9 FILLER_2_19 ();
 sg13cmos5l7t_decap_9 FILLER_2_28 ();
 sg13cmos5l7t_decap_3 FILLER_2_39 ();
 sg13cmos5l7t_fill_2 FILLER_2_50 ();
 sg13cmos5l7t_decap_3 FILLER_2_81 ();
 sg13cmos5l7t_fill_1 FILLER_2_84 ();
 sg13cmos5l7t_decap_9 FILLER_3_1 ();
 sg13cmos5l7t_decap_9 FILLER_3_10 ();
 sg13cmos5l7t_decap_3 FILLER_3_116 ();
 sg13cmos5l7t_fill_1 FILLER_3_119 ();
 sg13cmos5l7t_fill_2 FILLER_3_134 ();
 sg13cmos5l7t_fill_2 FILLER_3_141 ();
 sg13cmos5l7t_decap_3 FILLER_3_150 ();
 sg13cmos5l7t_fill_1 FILLER_3_153 ();
 sg13cmos5l7t_decap_6 FILLER_3_159 ();
 sg13cmos5l7t_fill_2 FILLER_3_165 ();
 sg13cmos5l7t_decap_9 FILLER_3_19 ();
 sg13cmos5l7t_fill_2 FILLER_3_28 ();
 sg13cmos5l7t_fill_2 FILLER_3_72 ();
 sg13cmos5l7t_fill_1 FILLER_3_84 ();
 sg13cmos5l7t_decap_9 FILLER_4_1 ();
 sg13cmos5l7t_decap_9 FILLER_4_10 ();
 sg13cmos5l7t_decap_3 FILLER_4_106 ();
 sg13cmos5l7t_fill_2 FILLER_4_109 ();
 sg13cmos5l7t_decap_3 FILLER_4_144 ();
 sg13cmos5l7t_fill_1 FILLER_4_147 ();
 sg13cmos5l7t_decap_6 FILLER_4_160 ();
 sg13cmos5l7t_fill_1 FILLER_4_166 ();
 sg13cmos5l7t_decap_9 FILLER_4_19 ();
 sg13cmos5l7t_decap_9 FILLER_4_28 ();
 sg13cmos5l7t_decap_6 FILLER_4_60 ();
 sg13cmos5l7t_fill_1 FILLER_4_66 ();
 sg13cmos5l7t_decap_3 FILLER_4_88 ();
 sg13cmos5l7t_fill_2 FILLER_4_91 ();
 sg13cmos5l7t_decap_9 FILLER_5_1 ();
 sg13cmos5l7t_decap_9 FILLER_5_10 ();
 sg13cmos5l7t_decap_9 FILLER_5_103 ();
 sg13cmos5l7t_fill_1 FILLER_5_112 ();
 sg13cmos5l7t_fill_1 FILLER_5_118 ();
 sg13cmos5l7t_fill_1 FILLER_5_133 ();
 sg13cmos5l7t_fill_2 FILLER_5_142 ();
 sg13cmos5l7t_fill_2 FILLER_5_150 ();
 sg13cmos5l7t_decap_6 FILLER_5_160 ();
 sg13cmos5l7t_fill_1 FILLER_5_166 ();
 sg13cmos5l7t_decap_9 FILLER_5_19 ();
 sg13cmos5l7t_fill_2 FILLER_5_28 ();
 sg13cmos5l7t_fill_2 FILLER_5_51 ();
 sg13cmos5l7t_decap_9 FILLER_6_1 ();
 sg13cmos5l7t_decap_9 FILLER_6_10 ();
 sg13cmos5l7t_decap_3 FILLER_6_102 ();
 sg13cmos5l7t_fill_2 FILLER_6_105 ();
 sg13cmos5l7t_decap_3 FILLER_6_118 ();
 sg13cmos5l7t_decap_3 FILLER_6_131 ();
 sg13cmos5l7t_decap_9 FILLER_6_155 ();
 sg13cmos5l7t_decap_3 FILLER_6_164 ();
 sg13cmos5l7t_decap_9 FILLER_6_19 ();
 sg13cmos5l7t_decap_9 FILLER_6_28 ();
 sg13cmos5l7t_fill_1 FILLER_6_39 ();
 sg13cmos5l7t_fill_1 FILLER_6_65 ();
 sg13cmos5l7t_fill_1 FILLER_6_75 ();
 sg13cmos5l7t_decap_3 FILLER_6_81 ();
 sg13cmos5l7t_decap_3 FILLER_6_89 ();
 sg13cmos5l7t_decap_9 FILLER_7_1 ();
 sg13cmos5l7t_decap_9 FILLER_7_10 ();
 sg13cmos5l7t_fill_2 FILLER_7_104 ();
 sg13cmos5l7t_fill_2 FILLER_7_120 ();
 sg13cmos5l7t_decap_3 FILLER_7_150 ();
 sg13cmos5l7t_decap_6 FILLER_7_160 ();
 sg13cmos5l7t_fill_1 FILLER_7_166 ();
 sg13cmos5l7t_decap_9 FILLER_7_19 ();
 sg13cmos5l7t_decap_3 FILLER_7_28 ();
 sg13cmos5l7t_fill_1 FILLER_7_31 ();
 sg13cmos5l7t_fill_2 FILLER_7_53 ();
 sg13cmos5l7t_fill_2 FILLER_7_86 ();
 sg13cmos5l7t_decap_6 FILLER_7_98 ();
 sg13cmos5l7t_decap_9 FILLER_8_1 ();
 sg13cmos5l7t_decap_9 FILLER_8_10 ();
 sg13cmos5l7t_decap_6 FILLER_8_103 ();
 sg13cmos5l7t_fill_2 FILLER_8_109 ();
 sg13cmos5l7t_fill_1 FILLER_8_149 ();
 sg13cmos5l7t_decap_6 FILLER_8_159 ();
 sg13cmos5l7t_fill_2 FILLER_8_165 ();
 sg13cmos5l7t_decap_9 FILLER_8_19 ();
 sg13cmos5l7t_decap_3 FILLER_8_28 ();
 sg13cmos5l7t_fill_2 FILLER_8_31 ();
 sg13cmos5l7t_fill_1 FILLER_8_72 ();
 sg13cmos5l7t_decap_6 FILLER_8_78 ();
 sg13cmos5l7t_decap_9 FILLER_8_94 ();
 sg13cmos5l7t_decap_9 FILLER_9_1 ();
 sg13cmos5l7t_decap_9 FILLER_9_10 ();
 sg13cmos5l7t_decap_3 FILLER_9_110 ();
 sg13cmos5l7t_decap_3 FILLER_9_122 ();
 sg13cmos5l7t_fill_2 FILLER_9_125 ();
 sg13cmos5l7t_decap_3 FILLER_9_154 ();
 sg13cmos5l7t_decap_6 FILLER_9_160 ();
 sg13cmos5l7t_fill_1 FILLER_9_166 ();
 sg13cmos5l7t_decap_9 FILLER_9_19 ();
 sg13cmos5l7t_decap_3 FILLER_9_28 ();
 sg13cmos5l7t_fill_1 FILLER_9_52 ();
 sg13cmos5l7t_fill_2 FILLER_9_76 ();
 sg13cmos5l7t_fill_2 FILLER_9_88 ();
 sg13cmos5l7t_fill_2 FILLER_9_93 ();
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
 sg13cmos5l7t_inv_1 _152_ (.A(_008_),
    .Y(uo_out[4]));
 sg13cmos5l7t_inv_1 _153_ (.A(ui_in[1]),
    .Y(_135_));
 sg13cmos5l7t_nor3_0 _154_ (.A(\i[0] ),
    .B(\i[3] ),
    .C(\i[1] ),
    .Y(_141_));
 sg13cmos5l7t_mux2_1 _155_ (.A0(_102_),
    .A1(\acc[2] ),
    .S(_144_),
    .Y(_022_));
 sg13cmos5l7t_nand2_0 _156_ (.A(\phase[0] ),
    .B(_046_),
    .Y(_103_));
 sg13cmos5l7t_o21ai_0 _157_ (.A1(\phase[0] ),
    .A2(_096_),
    .B1(_103_),
    .Y(_021_));
 sg13cmos5l7t_mux2_1 _158_ (.A0(\pred[13] ),
    .A1(uo_out[2]),
    .S(net1),
    .Y(_020_));
 sg13cmos5l7t_xnor2_1 _159_ (.A(_033_),
    .B(_035_),
    .Y(_104_));
 sg13cmos5l7t_mux2_1 _160_ (.A0(_104_),
    .A1(\acc[3] ),
    .S(_144_),
    .Y(_019_));
 sg13cmos5l7t_nand2_0 _161_ (.A(\phase[2] ),
    .B(_046_),
    .Y(_105_));
 sg13cmos5l7t_nand3_0 _162_ (.A(_048_),
    .B(_049_),
    .C(_060_),
    .Y(_106_));
 sg13cmos5l7t_o21ai_0 _163_ (.A1(_096_),
    .A2(_106_),
    .B1(_105_),
    .Y(_017_));
 sg13cmos5l7t_a21oi_0 _164_ (.A1(_006_),
    .A2(_143_),
    .B1(extra),
    .Y(_107_));
 sg13cmos5l7t_nor2b_0 _165_ (.A(\i[2] ),
    .B_N(_141_),
    .Y(_142_));
 sg13cmos5l7t_a21oi_0 _166_ (.A1(_037_),
    .A2(_039_),
    .B1(_107_),
    .Y(_016_));
 sg13cmos5l7t_nand3_0 _167_ (.A(\pred[6] ),
    .B(_006_),
    .C(_143_),
    .Y(_108_));
 sg13cmos5l7t_xnor2_1 _168_ (.A(\acc[0] ),
    .B(_108_),
    .Y(_015_));
 sg13cmos5l7t_mux2_1 _169_ (.A0(\pred[11] ),
    .A1(uo_out[0]),
    .S(net1),
    .Y(_014_));
 sg13cmos5l7t_xnor2_1 _170_ (.A(_028_),
    .B(_030_),
    .Y(_109_));
 sg13cmos5l7t_mux2_1 _171_ (.A0(_109_),
    .A1(\acc[1] ),
    .S(_144_),
    .Y(_013_));
 sg13cmos5l7t_mux2_1 _172_ (.A0(\pred[12] ),
    .A1(uo_out[1]),
    .S(net1),
    .Y(_012_));
 sg13cmos5l7t_xor2_1 _173_ (.A(\i[0] ),
    .B(\i[1] ),
    .Y(_148_));
 sg13cmos5l7t_xnor2_1 _174_ (.A(\i[2] ),
    .B(_042_),
    .Y(_149_));
 sg13cmos5l7t_xnor2_1 _175_ (.A(\i[3] ),
    .B(_043_),
    .Y(_150_));
 sg13cmos5l7t_nor2b_0 _176_ (.A(\ramp[4] ),
    .B_N(_142_),
    .Y(_143_));
 sg13cmos5l7t_xnor2_1 _177_ (.A(\ramp[4] ),
    .B(_046_),
    .Y(_151_));
 sg13cmos5l7t_nand3_0 _178_ (.A(_006_),
    .B(_045_),
    .C(_095_),
    .Y(_110_));
 sg13cmos5l7t_nand2_0 _179_ (.A(pend),
    .B(_110_),
    .Y(_111_));
 sg13cmos5l7t_o21ai_0 _180_ (.A1(_138_),
    .A2(_004_),
    .B1(_111_),
    .Y(_003_));
 sg13cmos5l7t_nand2_0 _181_ (.A(_087_),
    .B(_089_),
    .Y(_112_));
 sg13cmos5l7t_and2_1 _182_ (.A(_086_),
    .B(_112_),
    .Y(cout));
 sg13cmos5l7t_nand2_0 _183_ (.A(extra),
    .B(uo_out[0]),
    .Y(_113_));
 sg13cmos5l7t_nand3_0 _184_ (.A(extra),
    .B(uo_out[0]),
    .C(uo_out[1]),
    .Y(_114_));
 sg13cmos5l7t_nor2_0 _185_ (.A(_136_),
    .B(_114_),
    .Y(_115_));
 sg13cmos5l7t_xnor2_1 _186_ (.A(_136_),
    .B(_114_),
    .Y(_116_));
 sg13cmos5l7t_nand2_0 _187_ (.A(_006_),
    .B(_143_),
    .Y(_144_));
 sg13cmos5l7t_xor2_1 _188_ (.A(uo_out[1]),
    .B(_113_),
    .Y(_117_));
 sg13cmos5l7t_or2_1 _189_ (.A(extra),
    .B(uo_out[0]),
    .Y(_118_));
 sg13cmos5l7t_a21oi_0 _190_ (.A1(_113_),
    .A2(_118_),
    .B1(_147_),
    .Y(_119_));
 sg13cmos5l7t_o21ai_0 _191_ (.A1(\i[1] ),
    .A2(_117_),
    .B1(_119_),
    .Y(_120_));
 sg13cmos5l7t_nand2_0 _192_ (.A(\i[1] ),
    .B(_117_),
    .Y(_121_));
 sg13cmos5l7t_nand2_0 _193_ (.A(_120_),
    .B(_121_),
    .Y(_122_));
 sg13cmos5l7t_a21oi_0 _194_ (.A1(\i[2] ),
    .A2(_116_),
    .B1(_122_),
    .Y(_123_));
 sg13cmos5l7t_or2_1 _195_ (.A(\i[2] ),
    .B(_116_),
    .Y(_124_));
 sg13cmos5l7t_nand2_0 _196_ (.A(uo_out[3]),
    .B(_115_),
    .Y(_125_));
 sg13cmos5l7t_xnor2_1 _197_ (.A(uo_out[3]),
    .B(_115_),
    .Y(_126_));
 sg13cmos5l7t_mux2_1 _198_ (.A0(\pred[14] ),
    .A1(uo_out[3]),
    .S(net1),
    .Y(_026_));
 sg13cmos5l7t_o21ai_0 _199_ (.A1(\i[3] ),
    .A2(_126_),
    .B1(_124_),
    .Y(_127_));
 sg13cmos5l7t_nand2_0 _200_ (.A(_008_),
    .B(_125_),
    .Y(_128_));
 sg13cmos5l7t_nand3_0 _201_ (.A(_008_),
    .B(\ramp[4] ),
    .C(_125_),
    .Y(_129_));
 sg13cmos5l7t_o21ai_0 _202_ (.A1(_123_),
    .A2(_127_),
    .B1(_129_),
    .Y(_130_));
 sg13cmos5l7t_a21oi_0 _203_ (.A1(\i[3] ),
    .A2(_126_),
    .B1(_130_),
    .Y(_131_));
 sg13cmos5l7t_o21ai_0 _204_ (.A1(_008_),
    .A2(_125_),
    .B1(\ramp[4] ),
    .Y(_132_));
 sg13cmos5l7t_a21oi_0 _205_ (.A1(_128_),
    .A2(_132_),
    .B1(_131_),
    .Y(_133_));
 sg13cmos5l7t_or3_1 _206_ (.A(_140_),
    .B(_143_),
    .C(_133_),
    .Y(_134_));
 sg13cmos5l7t_o21ai_0 _207_ (.A1(pwm),
    .A2(rst_n),
    .B1(_134_),
    .Y(_002_));
 sg13cmos5l7t_buf_1 _208_ (.A(_007_),
    .Y(_009_));
 sg13cmos5l7t_nand2_0 _209_ (.A(\pred[9] ),
    .B(\acc[3] ),
    .Y(_145_));
 sg13cmos5l7t_buf_1 _210_ (.A(_004_),
    .Y(_010_));
 sg13cmos5l7t_and2_1 _211_ (.A(\pred[8] ),
    .B(\acc[2] ),
    .Y(_146_));
 sg13cmos5l7t_nand2_0 _212_ (.A(\pred[7] ),
    .B(\acc[1] ),
    .Y(_027_));
 sg13cmos5l7t_nand2_0 _213_ (.A(\pred[6] ),
    .B(\acc[0] ),
    .Y(_028_));
 sg13cmos5l7t_nor2_0 _214_ (.A(\pred[7] ),
    .B(\acc[1] ),
    .Y(_029_));
 sg13cmos5l7t_inv_1 _215_ (.A(uo_out[2]),
    .Y(_136_));
 sg13cmos5l7t_xor2_1 _216_ (.A(\pred[7] ),
    .B(\acc[1] ),
    .Y(_030_));
 sg13cmos5l7t_o21ai_0 _217_ (.A1(_028_),
    .A2(_029_),
    .B1(_027_),
    .Y(_031_));
 sg13cmos5l7t_xor2_1 _218_ (.A(\pred[8] ),
    .B(\acc[2] ),
    .Y(_032_));
 sg13cmos5l7t_a21oi_0 _219_ (.A1(_031_),
    .A2(_032_),
    .B1(_146_),
    .Y(_033_));
 sg13cmos5l7t_nor2_0 _220_ (.A(\pred[9] ),
    .B(\acc[3] ),
    .Y(_034_));
 sg13cmos5l7t_xor2_1 _221_ (.A(\pred[9] ),
    .B(\acc[3] ),
    .Y(_035_));
 sg13cmos5l7t_o21ai_0 _222_ (.A1(_033_),
    .A2(_034_),
    .B1(_145_),
    .Y(_036_));
 sg13cmos5l7t_nand2_0 _223_ (.A(\acc[4] ),
    .B(\pred[10] ),
    .Y(_037_));
 sg13cmos5l7t_xor2_1 _224_ (.A(\acc[4] ),
    .B(\pred[10] ),
    .Y(_038_));
 sg13cmos5l7t_a21oi_0 _225_ (.A1(_036_),
    .A2(_038_),
    .B1(net1),
    .Y(_039_));
 sg13cmos5l7t_inv_1 _226_ (.A(\i[0] ),
    .Y(_147_));
 sg13cmos5l7t_o21ai_0 _227_ (.A1(_036_),
    .A2(_038_),
    .B1(_039_),
    .Y(_040_));
 sg13cmos5l7t_nand2_0 _228_ (.A(\acc[4] ),
    .B(net1),
    .Y(_041_));
 sg13cmos5l7t_nand2_0 _229_ (.A(_040_),
    .B(_041_),
    .Y(_025_));
 sg13cmos5l7t_nand2_0 _230_ (.A(\i[0] ),
    .B(\i[1] ),
    .Y(_042_));
 sg13cmos5l7t_nand3_0 _231_ (.A(\i[0] ),
    .B(\i[1] ),
    .C(\i[2] ),
    .Y(_043_));
 sg13cmos5l7t_nand2_0 _232_ (.A(\i[3] ),
    .B(\i[2] ),
    .Y(_044_));
 sg13cmos5l7t_nor2_0 _233_ (.A(_042_),
    .B(_044_),
    .Y(_045_));
 sg13cmos5l7t_or2_1 _234_ (.A(_042_),
    .B(_044_),
    .Y(_046_));
 sg13cmos5l7t_nor2_0 _235_ (.A(_006_),
    .B(_045_),
    .Y(_047_));
 sg13cmos5l7t_inv_1 _236_ (.A(_047_),
    .Y(_018_));
 sg13cmos5l7t_inv_1 _237_ (.A(_006_),
    .Y(_137_));
 sg13cmos5l7t_nand2_0 _238_ (.A(\phase[0] ),
    .B(\phase[2] ),
    .Y(_048_));
 sg13cmos5l7t_nand2b_0 _239_ (.A_N(\phase[1] ),
    .B(\phase[0] ),
    .Y(_049_));
 sg13cmos5l7t_nor2_0 _240_ (.A(\phase[1] ),
    .B(_048_),
    .Y(_050_));
 sg13cmos5l7t_or2_1 _241_ (.A(\phase[1] ),
    .B(_048_),
    .Y(_051_));
 sg13cmos5l7t_nand2b_0 _242_ (.A_N(ui_in[2]),
    .B(_050_),
    .Y(_052_));
 sg13cmos5l7t_nand2b_0 _243_ (.A_N(\phase[2] ),
    .B(\phase[0] ),
    .Y(_053_));
 sg13cmos5l7t_nand2b_0 _244_ (.A_N(ui_in[0]),
    .B(ui_in[2]),
    .Y(_054_));
 sg13cmos5l7t_o21ai_0 _245_ (.A1(_049_),
    .A2(_054_),
    .B1(_053_),
    .Y(_055_));
 sg13cmos5l7t_and2_1 _246_ (.A(\step[3] ),
    .B(_055_),
    .Y(_056_));
 sg13cmos5l7t_nor2_0 _247_ (.A(_139_),
    .B(_055_),
    .Y(_057_));
 sg13cmos5l7t_inv_1 _248_ (.A(_005_),
    .Y(_138_));
 sg13cmos5l7t_a21oi_0 _249_ (.A1(_135_),
    .A2(ui_in[2]),
    .B1(_048_),
    .Y(_058_));
 sg13cmos5l7t_nor2_0 _250_ (.A(\phase[0] ),
    .B(\phase[2] ),
    .Y(_059_));
 sg13cmos5l7t_or2_1 _251_ (.A(\phase[0] ),
    .B(\phase[2] ),
    .Y(_060_));
 sg13cmos5l7t_nor3_0 _252_ (.A(\phase[1] ),
    .B(_058_),
    .C(_059_),
    .Y(_061_));
 sg13cmos5l7t_or3_1 _253_ (.A(\phase[1] ),
    .B(_058_),
    .C(_059_),
    .Y(_062_));
 sg13cmos5l7t_nor3_0 _254_ (.A(_056_),
    .B(_057_),
    .C(_062_),
    .Y(_063_));
 sg13cmos5l7t_mux2_1 _255_ (.A0(\step[0] ),
    .A1(\step[1] ),
    .S(_055_),
    .Y(_064_));
 sg13cmos5l7t_nor2_0 _256_ (.A(_061_),
    .B(_064_),
    .Y(_065_));
 sg13cmos5l7t_o21ai_0 _257_ (.A1(_063_),
    .A2(_065_),
    .B1(_052_),
    .Y(_066_));
 sg13cmos5l7t_o21ai_0 _258_ (.A1(\step[4] ),
    .A2(_052_),
    .B1(_044_),
    .Y(_067_));
 sg13cmos5l7t_inv_1 _259_ (.A(pwm),
    .Y(uo_out[6]));
 sg13cmos5l7t_a21oi_0 _260_ (.A1(\i[0] ),
    .A2(_055_),
    .B1(\i[1] ),
    .Y(_068_));
 sg13cmos5l7t_nor2_0 _261_ (.A(_062_),
    .B(_068_),
    .Y(_069_));
 sg13cmos5l7t_nand3_0 _262_ (.A(\i[0] ),
    .B(\i[1] ),
    .C(_055_),
    .Y(_070_));
 sg13cmos5l7t_nand2_0 _263_ (.A(_052_),
    .B(_070_),
    .Y(_071_));
 sg13cmos5l7t_o21ai_0 _264_ (.A1(_069_),
    .A2(_071_),
    .B1(_067_),
    .Y(_072_));
 sg13cmos5l7t_nand2_0 _265_ (.A(ui_in[3]),
    .B(_051_),
    .Y(_073_));
 sg13cmos5l7t_and2_1 _266_ (.A(_052_),
    .B(_073_),
    .Y(_074_));
 sg13cmos5l7t_and2_1 _267_ (.A(ui_in[2]),
    .B(_059_),
    .Y(_075_));
 sg13cmos5l7t_nor2_0 _268_ (.A(_135_),
    .B(_053_),
    .Y(_076_));
 sg13cmos5l7t_o21ai_0 _269_ (.A1(_075_),
    .A2(_076_),
    .B1(\phase[1] ),
    .Y(_077_));
 sg13cmos5l7t_inv_1 _270_ (.A(\step[2] ),
    .Y(_139_));
 sg13cmos5l7t_a21oi_0 _271_ (.A1(\phase[2] ),
    .A2(ui_in[0]),
    .B1(\phase[0] ),
    .Y(_078_));
 sg13cmos5l7t_o21ai_0 _272_ (.A1(\phase[1] ),
    .A2(_078_),
    .B1(_077_),
    .Y(_079_));
 sg13cmos5l7t_and2_1 _273_ (.A(_074_),
    .B(_079_),
    .Y(_080_));
 sg13cmos5l7t_and3_1 _274_ (.A(_066_),
    .B(_072_),
    .C(_080_),
    .Y(_081_));
 sg13cmos5l7t_nand2b_0 _275_ (.A_N(_074_),
    .B(_079_),
    .Y(_082_));
 sg13cmos5l7t_a21oi_0 _276_ (.A1(_066_),
    .A2(_072_),
    .B1(_082_),
    .Y(_083_));
 sg13cmos5l7t_nor2_0 _277_ (.A(cy),
    .B(_142_),
    .Y(_084_));
 sg13cmos5l7t_a21oi_0 _278_ (.A1(_142_),
    .A2(_082_),
    .B1(_084_),
    .Y(_085_));
 sg13cmos5l7t_or3_1 _279_ (.A(_081_),
    .B(_083_),
    .C(_085_),
    .Y(_086_));
 sg13cmos5l7t_o21ai_0 _280_ (.A1(_081_),
    .A2(_083_),
    .B1(_085_),
    .Y(_087_));
 sg13cmos5l7t_inv_1 _281_ (.A(rst_n),
    .Y(_140_));
 sg13cmos5l7t_nand2b_0 _282_ (.A_N(\pred[0] ),
    .B(_051_),
    .Y(_088_));
 sg13cmos5l7t_o21ai_0 _283_ (.A1(\step[0] ),
    .A2(_051_),
    .B1(_088_),
    .Y(_089_));
 sg13cmos5l7t_and3_1 _284_ (.A(_086_),
    .B(_087_),
    .C(_089_),
    .Y(_090_));
 sg13cmos5l7t_a21oi_0 _285_ (.A1(_086_),
    .A2(_087_),
    .B1(_089_),
    .Y(_091_));
 sg13cmos5l7t_o21ai_0 _286_ (.A1(_090_),
    .A2(_091_),
    .B1(_051_),
    .Y(_092_));
 sg13cmos5l7t_a21oi_0 _287_ (.A1(\pred[0] ),
    .A2(_050_),
    .B1(_137_),
    .Y(_093_));
 sg13cmos5l7t_a21oi_0 _288_ (.A1(_092_),
    .A2(_093_),
    .B1(_047_),
    .Y(_000_));
 sg13cmos5l7t_nand2_0 _289_ (.A(_008_),
    .B(net1),
    .Y(_094_));
 sg13cmos5l7t_o21ai_0 _290_ (.A1(\pred[15] ),
    .A2(net1),
    .B1(_094_),
    .Y(_024_));
 sg13cmos5l7t_nor2_0 _291_ (.A(\phase[1] ),
    .B(_060_),
    .Y(_095_));
 sg13cmos5l7t_inv_1 _292_ (.A(ui_in[4]),
    .Y(_011_));
 sg13cmos5l7t_nand2b_0 _293_ (.A_N(pend),
    .B(_095_),
    .Y(uo_out[5]));
 sg13cmos5l7t_nand3_0 _294_ (.A(_006_),
    .B(_045_),
    .C(uo_out[5]),
    .Y(_096_));
 sg13cmos5l7t_nand2_0 _295_ (.A(\phase[1] ),
    .B(_046_),
    .Y(_097_));
 sg13cmos5l7t_mux2_1 _296_ (.A0(_053_),
    .A1(\phase[0] ),
    .S(\phase[1] ),
    .Y(_098_));
 sg13cmos5l7t_o21ai_0 _297_ (.A1(_096_),
    .A2(_098_),
    .B1(_097_),
    .Y(_023_));
 sg13cmos5l7t_nor3_0 _298_ (.A(_051_),
    .B(_090_),
    .C(_091_),
    .Y(_099_));
 sg13cmos5l7t_o21ai_0 _299_ (.A1(\step[0] ),
    .A2(_050_),
    .B1(_006_),
    .Y(_100_));
 sg13cmos5l7t_nand3_0 _300_ (.A(_137_),
    .B(\i[2] ),
    .C(_141_),
    .Y(_101_));
 sg13cmos5l7t_o21ai_0 _301_ (.A1(_099_),
    .A2(_100_),
    .B1(_101_),
    .Y(_001_));
 sg13cmos5l7t_xor2_1 _302_ (.A(_031_),
    .B(_032_),
    .Y(_102_));
 sg13cmos5l7t_dfxtp_1 _303_ (.D(_002_),
    .CLK(clknet_3_7__leaf_clk),
    .Q(pwm));
 sg13cmos5l7t_dfrtp_1 _304_ (.D(_147_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(\i[0] ));
 sg13cmos5l7t_dfrtp_1 _305_ (.D(_148_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(\i[1] ));
 sg13cmos5l7t_dfrtp_1 _306_ (.D(_149_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(\i[2] ));
 sg13cmos5l7t_dfrtp_1 _307_ (.D(_150_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(\i[3] ));
 sg13cmos5l7t_dfrtp_1 _308_ (.D(_151_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(rst_n),
    .Q(\ramp[4] ));
 sg13cmos5l7t_dfrtp_1 _309_ (.D(_011_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(rst_n),
    .Q(_007_));
 sg13cmos5l7t_dfrtp_1 _310_ (.D(_009_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(rst_n),
    .Q(_004_));
 sg13cmos5l7t_dfrtp_1 _311_ (.D(_010_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(rst_n),
    .Q(_005_));
 sg13cmos5l7t_dfrtp_1 _312_ (.D(_003_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(pend));
 sg13cmos5l7t_dfrtp_1 _313_ (.D(\pred[1] ),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[0] ));
 sg13cmos5l7t_dfrtp_1 _314_ (.D(\pred[2] ),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net3),
    .Q(\pred[1] ));
 sg13cmos5l7t_dfrtp_1 _315_ (.D(\pred[3] ),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net3),
    .Q(\pred[2] ));
 sg13cmos5l7t_dfrtp_1 _316_ (.D(\pred[4] ),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[3] ));
 sg13cmos5l7t_dfrtp_1 _317_ (.D(net6),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[4] ));
 sg13cmos5l7t_dfrtp_1 _318_ (.D(\pred[6] ),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[5] ));
 sg13cmos5l7t_dfrtp_1 _319_ (.D(\pred[7] ),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[6] ));
 sg13cmos5l7t_dfrtp_1 _320_ (.D(\pred[8] ),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[7] ));
 sg13cmos5l7t_dfrtp_1 _321_ (.D(\pred[9] ),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[8] ));
 sg13cmos5l7t_dfrtp_1 _322_ (.D(\pred[10] ),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[9] ));
 sg13cmos5l7t_dfrtp_1 _323_ (.D(\pred[11] ),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[10] ));
 sg13cmos5l7t_dfrtp_1 _324_ (.D(\pred[12] ),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[11] ));
 sg13cmos5l7t_dfrtp_1 _325_ (.D(\pred[13] ),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(\pred[12] ));
 sg13cmos5l7t_dfrtp_1 _326_ (.D(\pred[14] ),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(\pred[13] ));
 sg13cmos5l7t_dfrtp_1 _327_ (.D(\pred[15] ),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(rst_n),
    .Q(\pred[14] ));
 sg13cmos5l7t_dfrtp_1 _328_ (.D(_000_),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(net2),
    .Q(\pred[15] ));
 sg13cmos5l7t_dfrtp_1 _329_ (.D(\step[1] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[0] ));
 sg13cmos5l7t_dfrtp_1 _330_ (.D(\step[2] ),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[1] ));
 sg13cmos5l7t_dfrtp_1 _331_ (.D(\step[3] ),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[2] ));
 sg13cmos5l7t_dfrtp_1 _332_ (.D(\step[4] ),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(net3),
    .Q(\step[3] ));
 sg13cmos5l7t_dfrtp_1 _333_ (.D(\step[5] ),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[4] ));
 sg13cmos5l7t_dfrtp_1 _334_ (.D(\step[6] ),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[5] ));
 sg13cmos5l7t_dfrtp_1 _335_ (.D(net7),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[6] ));
 sg13cmos5l7t_dfrtp_1 _336_ (.D(\step[8] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[7] ));
 sg13cmos5l7t_dfrtp_1 _337_ (.D(\step[9] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[8] ));
 sg13cmos5l7t_dfrtp_1 _338_ (.D(\step[10] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[9] ));
 sg13cmos5l7t_dfrtp_1 _339_ (.D(\step[11] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[10] ));
 sg13cmos5l7t_dfrtp_1 _340_ (.D(\step[12] ),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[11] ));
 sg13cmos5l7t_dfrtp_1 _341_ (.D(net5),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[12] ));
 sg13cmos5l7t_dfrtp_1 _342_ (.D(net8),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(\step[13] ));
 sg13cmos5l7t_dfrtp_1 _343_ (.D(net4),
    .CLK(clknet_3_0__leaf_clk),
    .RESET_B(net3),
    .Q(\step[14] ));
 sg13cmos5l7t_dfrtp_1 _344_ (.D(_001_),
    .CLK(clknet_3_3__leaf_clk),
    .RESET_B(net3),
    .Q(\step[15] ));
 sg13cmos5l7t_dfrtp_1 _345_ (.D(cout),
    .CLK(clknet_3_1__leaf_clk),
    .RESET_B(net3),
    .Q(cy));
 sg13cmos5l7t_dfrtp_1 _346_ (.D(_021_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(net3),
    .Q(\phase[0] ));
 sg13cmos5l7t_dfrtp_1 _347_ (.D(_023_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(net3),
    .Q(\phase[1] ));
 sg13cmos5l7t_dfrtp_1 _348_ (.D(_017_),
    .CLK(clknet_3_5__leaf_clk),
    .RESET_B(rst_n),
    .Q(\phase[2] ));
 sg13cmos5l7t_dfrtp_1 _349_ (.D(_018_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(_006_));
 sg13cmos5l7t_dfrtp_1 _350_ (.D(_016_),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(net2),
    .Q(extra));
 sg13cmos5l7t_dfrtp_1 _351_ (.D(_015_),
    .CLK(clknet_3_4__leaf_clk),
    .RESET_B(net2),
    .Q(\acc[0] ));
 sg13cmos5l7t_dfrtp_1 _352_ (.D(_013_),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\acc[1] ));
 sg13cmos5l7t_dfrtp_1 _353_ (.D(_022_),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\acc[2] ));
 sg13cmos5l7t_dfrtp_1 _354_ (.D(_019_),
    .CLK(clknet_3_2__leaf_clk),
    .RESET_B(net2),
    .Q(\acc[3] ));
 sg13cmos5l7t_dfrtp_1 _355_ (.D(_025_),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(net2),
    .Q(\acc[4] ));
 sg13cmos5l7t_dfrtp_1 _356_ (.D(_014_),
    .CLK(clknet_3_6__leaf_clk),
    .RESET_B(rst_n),
    .Q(uo_out[0]));
 sg13cmos5l7t_dfrtp_1 _357_ (.D(_012_),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(uo_out[1]));
 sg13cmos5l7t_dfrtp_1 _358_ (.D(_020_),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(uo_out[2]));
 sg13cmos5l7t_dfrtp_1 _359_ (.D(_026_),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(uo_out[3]));
 sg13cmos5l7t_dfrtp_1 _360_ (.D(_024_),
    .CLK(clknet_3_7__leaf_clk),
    .RESET_B(rst_n),
    .Q(_008_));
 sg13cmos5l7t_buf_1 _361_ (.A(pwm),
    .Y(uo_out[7]));
 sg13cmos5l7t_buf_4 clkbuf_0_clk (.A(clk),
    .Y(clknet_0_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_0__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_0__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_1__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_1__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_2__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_2__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_3__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_3__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_4__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_4__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_5__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_5__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_6__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_6__leaf_clk));
 sg13cmos5l7t_buf_4 clkbuf_3_7__f_clk (.A(clknet_0_clk),
    .Y(clknet_3_7__leaf_clk));
 sg13cmos5l7t_buf_4 clkload0 (.A(clknet_3_1__leaf_clk));
 sg13cmos5l7t_buf_4 clkload1 (.A(clknet_3_2__leaf_clk));
 sg13cmos5l7t_buf_4 clkload2 (.A(clknet_3_3__leaf_clk));
 sg13cmos5l7t_buf_4 clkload3 (.A(clknet_3_5__leaf_clk));
 sg13cmos5l7t_buf_4 clkload4 (.A(clknet_3_6__leaf_clk));
 sg13cmos5l7t_buf_4 clkload5 (.A(clknet_3_7__leaf_clk));
 sg13cmos5l7t_buf_1 hold4 (.A(\step[15] ),
    .Y(net4));
 sg13cmos5l7t_buf_1 hold5 (.A(\step[13] ),
    .Y(net5));
 sg13cmos5l7t_buf_1 hold6 (.A(\pred[5] ),
    .Y(net6));
 sg13cmos5l7t_buf_1 hold7 (.A(\step[7] ),
    .Y(net7));
 sg13cmos5l7t_buf_1 hold8 (.A(\step[14] ),
    .Y(net8));
 sg13cmos5l7t_buf_8 max_cap2 (.A(rst_n),
    .Y(net2));
 sg13cmos5l7t_buf_8 max_cap3 (.A(rst_n),
    .Y(net3));
 sg13cmos5l7t_buf_4 wire1 (.A(_144_),
    .Y(net1));
endmodule
