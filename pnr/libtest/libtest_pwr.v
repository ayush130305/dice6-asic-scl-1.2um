module libtest (clk,
    in0,
    in1,
    in2,
    in3,
    in4,
    in5,
    out0,
    out1,
    out2,
    out3,
    out4,
    out5,
    out6,
    out7,
    rst_n);
 input clk;
 input in0;
 input in1;
 input in2;
 input in3;
 input in4;
 input in5;
 output out0;
 output out1;
 output out2;
 output out3;
 output out4;
 output out5;
 output out6;
 output out7;
 input rst_n;

 wire n0;
 wire n1;
 wire n10;
 wire n100;
 wire n101;
 wire n102;
 wire n103;
 wire n104;
 wire n105;
 wire n106;
 wire n107;
 wire n108;
 wire n109;
 wire n11;
 wire n110;
 wire n111;
 wire n112;
 wire n113;
 wire n114;
 wire n115;
 wire n116;
 wire n117;
 wire n118;
 wire n119;
 wire n12;
 wire n120;
 wire n121;
 wire n122;
 wire n123;
 wire n124;
 wire n125;
 wire n126;
 wire n127;
 wire n128;
 wire n129;
 wire n13;
 wire n130;
 wire n131;
 wire n132;
 wire n133;
 wire n134;
 wire n135;
 wire n136;
 wire n137;
 wire n138;
 wire n139;
 wire n14;
 wire n140;
 wire n141;
 wire n142;
 wire n143;
 wire n144;
 wire n145;
 wire n146;
 wire n147;
 wire n148;
 wire n149;
 wire n15;
 wire n150;
 wire n151;
 wire n152;
 wire n153;
 wire n154;
 wire n155;
 wire n156;
 wire n157;
 wire n158;
 wire n159;
 wire n16;
 wire n160;
 wire n161;
 wire n162;
 wire n163;
 wire n164;
 wire n165;
 wire n166;
 wire n167;
 wire n168;
 wire n169;
 wire n17;
 wire n170;
 wire n171;
 wire n172;
 wire n173;
 wire n174;
 wire n175;
 wire n176;
 wire n177;
 wire n178;
 wire n179;
 wire n18;
 wire n180;
 wire n181;
 wire n182;
 wire n183;
 wire n184;
 wire n185;
 wire n186;
 wire n187;
 wire n188;
 wire n189;
 wire n19;
 wire n190;
 wire n191;
 wire n2;
 wire n20;
 wire n21;
 wire n22;
 wire n23;
 wire n24;
 wire n25;
 wire n26;
 wire n27;
 wire n28;
 wire n29;
 wire n3;
 wire n30;
 wire n31;
 wire n32;
 wire n33;
 wire n34;
 wire n35;
 wire n36;
 wire n37;
 wire n38;
 wire n39;
 wire n4;
 wire n40;
 wire n41;
 wire n42;
 wire n43;
 wire n44;
 wire n45;
 wire n46;
 wire n47;
 wire n48;
 wire n49;
 wire n5;
 wire n50;
 wire n51;
 wire n52;
 wire n53;
 wire n54;
 wire n55;
 wire n56;
 wire n57;
 wire n58;
 wire n59;
 wire n6;
 wire n60;
 wire n61;
 wire n62;
 wire n63;
 wire n64;
 wire n65;
 wire n66;
 wire n67;
 wire n68;
 wire n69;
 wire n7;
 wire n70;
 wire n71;
 wire n72;
 wire n73;
 wire n74;
 wire n75;
 wire n76;
 wire n77;
 wire n78;
 wire n79;
 wire n8;
 wire n80;
 wire n81;
 wire n82;
 wire n83;
 wire n84;
 wire n85;
 wire n86;
 wire n87;
 wire n88;
 wire n89;
 wire n9;
 wire n90;
 wire n91;
 wire n92;
 wire n93;
 wire n94;
 wire n95;
 wire n96;
 wire n97;
 wire n98;
 wire n99;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;

 ADNR01 u0 (.A(in0),
    .B(in3),
    .C(in0),
    .OUT1(n0),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 u1 (.A(in2),
    .B(in5),
    .C(in1),
    .OUT1(n1),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 u10 (.Q(n14),
    .C(in3),
    .D(n0),
    .QB(n15),
    .PRB(n0),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 u100 (.Q(n114),
    .C(n73),
    .D(n76),
    .QB(n115),
    .PRB(n74),
    .VSS(VSS),
    .VDD(VDD));
 INVR01 u101 (.OUT1(n116),
    .VSS(VSS),
    .IN1(n72),
    .VDD(VDD));
 INVR01 u102 (.OUT1(n117),
    .VSS(VSS),
    .IN1(n70),
    .VDD(VDD));
 INVR05 u103 (.OUT1(n118),
    .VSS(VSS),
    .IN1(n68),
    .VDD(VDD));
 INVR05 u104 (.OUT1(n119),
    .VSS(VSS),
    .IN1(n66),
    .VDD(VDD));
 MX2101 u105 (.D0(n69),
    .OUT1(n120),
    .A0(n67),
    .D1(n70),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 u106 (.D0(n73),
    .OUT1(n121),
    .A0(n71),
    .D1(n74),
    .VSS(VSS),
    .VDD(VDD));
 NND201 u107 (.OUT1(n122),
    .VSS(VSS),
    .IN1(n72),
    .IN2(n75),
    .VDD(VDD));
 NND201 u108 (.OUT1(n123),
    .VSS(VSS),
    .IN1(n73),
    .IN2(n76),
    .VDD(VDD));
 NND401 u109 (.OUT1(n124),
    .VSS(VSS),
    .IN1(n74),
    .IN2(n77),
    .IN3(n80),
    .IN4(n83),
    .VDD(VDD));
 INVR01 u11 (.OUT1(n16),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 NND401 u110 (.OUT1(n125),
    .VSS(VSS),
    .IN1(n81),
    .IN2(n84),
    .IN3(n87),
    .IN4(n90),
    .VDD(VDD));
 NND601 u111 (.OUT1(n126),
    .VSS(VSS),
    .IN1(n88),
    .IN2(n91),
    .IN3(n94),
    .IN4(n97),
    .IN5(n100),
    .IN6(n103),
    .VDD(VDD));
 NND601 u112 (.OUT1(n127),
    .VSS(VSS),
    .IN1(n101),
    .IN2(n104),
    .IN3(n107),
    .IN4(n110),
    .IN5(n113),
    .IN6(n116),
    .VDD(VDD));
 NOR200 u113 (.OUT1(n128),
    .VSS(VSS),
    .IN1(n114),
    .IN2(n117),
    .VDD(VDD));
 NOR200 u114 (.OUT1(n129),
    .VSS(VSS),
    .IN1(n115),
    .IN2(n118),
    .VDD(VDD));
 NOR300 u115 (.OUT1(n130),
    .VSS(VSS),
    .IN1(n116),
    .IN2(n119),
    .IN3(n122),
    .VDD(VDD));
 NOR300 u116 (.OUT1(n131),
    .VSS(VSS),
    .IN1(n120),
    .IN2(n123),
    .IN3(n126),
    .VDD(VDD));
 NOR401 u117 (.OUT1(n132),
    .VSS(VSS),
    .IN1(n124),
    .IN2(n127),
    .IN3(n130),
    .IN4(in0),
    .VDD(VDD));
 NOR401 u118 (.OUT1(n133),
    .VSS(VSS),
    .IN1(n131),
    .IN2(in0),
    .IN3(in3),
    .IN4(n0),
    .VDD(VDD));
 OR2101 u119 (.OUT1(n134),
    .VSS(VSS),
    .IN1(in3),
    .IN2(n0),
    .VDD(VDD));
 INVR01 u12 (.OUT1(n17),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 OR2101 u120 (.OUT1(n135),
    .VSS(VSS),
    .IN1(in3),
    .IN2(n0),
    .VDD(VDD));
 ORND01 u121 (.A(n3),
    .B(n6),
    .C(n9),
    .OUT1(n136),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 u122 (.A(n6),
    .B(n9),
    .C(n12),
    .OUT1(n137),
    .VSS(VSS),
    .VDD(VDD));
 XNR201 u123 (.OUT1(n138),
    .VSS(VSS),
    .IN1(n3),
    .IN2(n6),
    .VDD(VDD));
 XNR201 u124 (.OUT1(n139),
    .VSS(VSS),
    .IN1(n3),
    .IN2(n6),
    .VDD(VDD));
 XOR201 u125 (.OUT1(n140),
    .VSS(VSS),
    .IN1(n3),
    .IN2(n6),
    .VDD(VDD));
 XOR201 u126 (.OUT1(n141),
    .VSS(VSS),
    .IN1(n3),
    .IN2(n6),
    .VDD(VDD));
 CDRI01 u127 (.Q(n142),
    .VSS(VSS),
    .IN1(n3),
    .VDD(VDD));
 CDRI01 u128 (.Q(n143),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 INVR02 u129 (.OUT1(n144),
    .VSS(VSS),
    .IN1(in3),
    .VDD(VDD));
 INVR05 u13 (.OUT1(n18),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 INVR02 u130 (.OUT1(n145),
    .VSS(VSS),
    .IN1(in0),
    .VDD(VDD));
 INVR04 u131 (.OUT1(n146),
    .VSS(VSS),
    .IN1(n144),
    .VDD(VDD));
 INVR04 u132 (.OUT1(n147),
    .VSS(VSS),
    .IN1(n142),
    .VDD(VDD));
 INVR06 u133 (.OUT1(n148),
    .VSS(VSS),
    .IN1(n140),
    .VDD(VDD));
 INVR06 u134 (.OUT1(n149),
    .VSS(VSS),
    .IN1(n138),
    .VDD(VDD));
 ADNR01 u135 (.A(n141),
    .B(n144),
    .C(n147),
    .OUT1(n150),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 u136 (.A(n145),
    .B(n148),
    .C(in0),
    .OUT1(n151),
    .VSS(VSS),
    .VDD(VDD));
 AND201 u137 (.OUT1(n152),
    .VSS(VSS),
    .IN1(n144),
    .IN2(n147),
    .VDD(VDD));
 AND201 u138 (.OUT1(n153),
    .VSS(VSS),
    .IN1(n145),
    .IN2(n148),
    .VDD(VDD));
 AND301 u139 (.OUT1(n154),
    .VSS(VSS),
    .IN1(n146),
    .IN2(n149),
    .IN3(n152),
    .VDD(VDD));
 INVR05 u14 (.OUT1(n19),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 AND301 u140 (.OUT1(n155),
    .VSS(VSS),
    .IN1(n150),
    .IN2(n153),
    .IN3(in0),
    .VDD(VDD));
 DFCL11 u141 (.Q(n156),
    .C(clknet_1_0__leaf_clk),
    .D(n154),
    .QB(n157),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u142 (.Q(n158),
    .C(clknet_1_0__leaf_clk),
    .D(n147),
    .QB(n159),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u143 (.Q(n160),
    .C(clknet_1_0__leaf_clk),
    .D(n140),
    .QB(n161),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 u144 (.Q(n162),
    .C(n133),
    .D(n136),
    .QB(n163),
    .PRB(n134),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 u145 (.Q(n164),
    .C(n132),
    .D(n135),
    .QB(n165),
    .PRB(n133),
    .VSS(VSS),
    .VDD(VDD));
 INVR01 u146 (.OUT1(n166),
    .VSS(VSS),
    .IN1(n131),
    .VDD(VDD));
 INVR01 u147 (.OUT1(n167),
    .VSS(VSS),
    .IN1(n129),
    .VDD(VDD));
 INVR05 u148 (.OUT1(n168),
    .VSS(VSS),
    .IN1(n127),
    .VDD(VDD));
 INVR05 u149 (.OUT1(n169),
    .VSS(VSS),
    .IN1(n125),
    .VDD(VDD));
 MX2101 u15 (.D0(n3),
    .OUT1(n20),
    .A0(n3),
    .D1(n6),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 u150 (.D0(n128),
    .OUT1(n170),
    .A0(n126),
    .D1(n129),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 u151 (.D0(n132),
    .OUT1(n171),
    .A0(n130),
    .D1(n133),
    .VSS(VSS),
    .VDD(VDD));
 NND201 u152 (.OUT1(n172),
    .VSS(VSS),
    .IN1(n131),
    .IN2(n134),
    .VDD(VDD));
 NND201 u153 (.OUT1(n173),
    .VSS(VSS),
    .IN1(n132),
    .IN2(n135),
    .VDD(VDD));
 NND401 u154 (.OUT1(n174),
    .VSS(VSS),
    .IN1(n133),
    .IN2(n136),
    .IN3(n139),
    .IN4(n142),
    .VDD(VDD));
 NND401 u155 (.OUT1(n175),
    .VSS(VSS),
    .IN1(n140),
    .IN2(n143),
    .IN3(n146),
    .IN4(n149),
    .VDD(VDD));
 NND601 u156 (.OUT1(n176),
    .VSS(VSS),
    .IN1(n147),
    .IN2(n150),
    .IN3(n153),
    .IN4(n156),
    .IN5(n159),
    .IN6(n162),
    .VDD(VDD));
 NND601 u157 (.OUT1(n177),
    .VSS(VSS),
    .IN1(n160),
    .IN2(n163),
    .IN3(n166),
    .IN4(n169),
    .IN5(n172),
    .IN6(n175),
    .VDD(VDD));
 NOR200 u158 (.OUT1(n178),
    .VSS(VSS),
    .IN1(n173),
    .IN2(n176),
    .VDD(VDD));
 NOR200 u159 (.OUT1(n179),
    .VSS(VSS),
    .IN1(n174),
    .IN2(n177),
    .VDD(VDD));
 MX2101 u16 (.D0(n9),
    .OUT1(n21),
    .A0(n9),
    .D1(n12),
    .VSS(VSS),
    .VDD(VDD));
 NOR300 u160 (.OUT1(n180),
    .VSS(VSS),
    .IN1(n175),
    .IN2(n178),
    .IN3(in0),
    .VDD(VDD));
 NOR300 u161 (.OUT1(n181),
    .VSS(VSS),
    .IN1(n179),
    .IN2(in0),
    .IN3(in3),
    .VDD(VDD));
 NOR401 u162 (.OUT1(n182),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .IN3(n0),
    .IN4(n3),
    .VDD(VDD));
 NOR401 u163 (.OUT1(n183),
    .VSS(VSS),
    .IN1(n0),
    .IN2(n3),
    .IN3(n6),
    .IN4(n9),
    .VDD(VDD));
 OR2101 u164 (.OUT1(n184),
    .VSS(VSS),
    .IN1(n6),
    .IN2(n9),
    .VDD(VDD));
 OR2101 u165 (.OUT1(n185),
    .VSS(VSS),
    .IN1(n6),
    .IN2(n9),
    .VDD(VDD));
 ORND01 u166 (.A(n12),
    .B(n15),
    .C(n18),
    .OUT1(n186),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 u167 (.A(n15),
    .B(n18),
    .C(n21),
    .OUT1(n187),
    .VSS(VSS),
    .VDD(VDD));
 XNR201 u168 (.OUT1(n188),
    .VSS(VSS),
    .IN1(n12),
    .IN2(n15),
    .VDD(VDD));
 XNR201 u169 (.OUT1(n189),
    .VSS(VSS),
    .IN1(n12),
    .IN2(n15),
    .VDD(VDD));
 NND201 u17 (.OUT1(n22),
    .VSS(VSS),
    .IN1(n12),
    .IN2(n15),
    .VDD(VDD));
 XOR201 u170 (.OUT1(n190),
    .VSS(VSS),
    .IN1(n12),
    .IN2(n15),
    .VDD(VDD));
 XOR201 u171 (.OUT1(n191),
    .VSS(VSS),
    .IN1(n12),
    .IN2(n15),
    .VDD(VDD));
 CDRI01 u172 (.Q(out0),
    .VSS(VSS),
    .IN1(n12),
    .VDD(VDD));
 CDRI01 u173 (.Q(out1),
    .VSS(VSS),
    .IN1(n9),
    .VDD(VDD));
 INVR02 u174 (.OUT1(out2),
    .VSS(VSS),
    .IN1(n6),
    .VDD(VDD));
 INVR02 u175 (.OUT1(out3),
    .VSS(VSS),
    .IN1(n3),
    .VDD(VDD));
 INVR04 u176 (.OUT1(out4),
    .VSS(VSS),
    .IN1(n0),
    .VDD(VDD));
 INVR04 u177 (.OUT1(out5),
    .VSS(VSS),
    .IN1(in3),
    .VDD(VDD));
 INVR06 u178 (.OUT1(out6),
    .VSS(VSS),
    .IN1(in0),
    .VDD(VDD));
 INVR06 u179 (.OUT1(out7),
    .VSS(VSS),
    .IN1(out5),
    .VDD(VDD));
 NND201 u18 (.OUT1(n23),
    .VSS(VSS),
    .IN1(n15),
    .IN2(n18),
    .VDD(VDD));
 NND401 u19 (.OUT1(n24),
    .VSS(VSS),
    .IN1(n18),
    .IN2(n21),
    .IN3(n24),
    .IN4(in2),
    .VDD(VDD));
 AND201 u2 (.OUT1(n2),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .VDD(VDD));
 NND401 u20 (.OUT1(n25),
    .VSS(VSS),
    .IN1(in1),
    .IN2(in4),
    .IN3(n1),
    .IN4(n4),
    .VDD(VDD));
 NND601 u21 (.OUT1(n26),
    .VSS(VSS),
    .IN1(n3),
    .IN2(n6),
    .IN3(n9),
    .IN4(n12),
    .IN5(n15),
    .IN6(n18),
    .VDD(VDD));
 NND601 u22 (.OUT1(n27),
    .VSS(VSS),
    .IN1(n17),
    .IN2(n20),
    .IN3(n23),
    .IN4(n26),
    .IN5(in1),
    .IN6(in4),
    .VDD(VDD));
 NOR200 u23 (.OUT1(n28),
    .VSS(VSS),
    .IN1(in2),
    .IN2(in5),
    .VDD(VDD));
 NOR200 u24 (.OUT1(n29),
    .VSS(VSS),
    .IN1(in3),
    .IN2(n0),
    .VDD(VDD));
 NOR300 u25 (.OUT1(n30),
    .VSS(VSS),
    .IN1(in4),
    .IN2(n1),
    .IN3(n4),
    .VDD(VDD));
 NOR300 u26 (.OUT1(n31),
    .VSS(VSS),
    .IN1(n2),
    .IN2(n5),
    .IN3(n8),
    .VDD(VDD));
 NOR401 u27 (.OUT1(n32),
    .VSS(VSS),
    .IN1(n6),
    .IN2(n9),
    .IN3(n12),
    .IN4(n15),
    .VDD(VDD));
 NOR401 u28 (.OUT1(n33),
    .VSS(VSS),
    .IN1(n13),
    .IN2(n16),
    .IN3(n19),
    .IN4(n22),
    .VDD(VDD));
 OR2101 u29 (.OUT1(n34),
    .VSS(VSS),
    .IN1(n20),
    .IN2(n23),
    .VDD(VDD));
 AND201 u3 (.OUT1(n3),
    .VSS(VSS),
    .IN1(in4),
    .IN2(n1),
    .VDD(VDD));
 OR2101 u30 (.OUT1(n35),
    .VSS(VSS),
    .IN1(n21),
    .IN2(n24),
    .VDD(VDD));
 ORND01 u31 (.A(n27),
    .B(n30),
    .C(n33),
    .OUT1(n36),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 u32 (.A(n31),
    .B(n34),
    .C(in0),
    .OUT1(n37),
    .VSS(VSS),
    .VDD(VDD));
 XNR201 u33 (.OUT1(n38),
    .VSS(VSS),
    .IN1(n30),
    .IN2(n33),
    .VDD(VDD));
 XNR201 u34 (.OUT1(n39),
    .VSS(VSS),
    .IN1(n31),
    .IN2(n34),
    .VDD(VDD));
 XOR201 u35 (.OUT1(n40),
    .VSS(VSS),
    .IN1(n32),
    .IN2(n35),
    .VDD(VDD));
 XOR201 u36 (.OUT1(n41),
    .VSS(VSS),
    .IN1(n33),
    .IN2(n36),
    .VDD(VDD));
 CDRI01 u37 (.Q(n42),
    .VSS(VSS),
    .IN1(n34),
    .VDD(VDD));
 CDRI01 u38 (.Q(n43),
    .VSS(VSS),
    .IN1(n32),
    .VDD(VDD));
 INVR02 u39 (.OUT1(n44),
    .VSS(VSS),
    .IN1(n30),
    .VDD(VDD));
 AND301 u4 (.OUT1(n4),
    .VSS(VSS),
    .IN1(n2),
    .IN2(in0),
    .IN3(in3),
    .VDD(VDD));
 INVR02 u40 (.OUT1(n45),
    .VSS(VSS),
    .IN1(n28),
    .VDD(VDD));
 INVR04 u41 (.OUT1(n46),
    .VSS(VSS),
    .IN1(n26),
    .VDD(VDD));
 INVR04 u42 (.OUT1(n47),
    .VSS(VSS),
    .IN1(n24),
    .VDD(VDD));
 INVR06 u43 (.OUT1(n48),
    .VSS(VSS),
    .IN1(n22),
    .VDD(VDD));
 INVR06 u44 (.OUT1(n49),
    .VSS(VSS),
    .IN1(n20),
    .VDD(VDD));
 ADNR01 u45 (.A(n23),
    .B(n26),
    .C(n29),
    .OUT1(n50),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 u46 (.A(n27),
    .B(n30),
    .C(n33),
    .OUT1(n51),
    .VSS(VSS),
    .VDD(VDD));
 AND201 u47 (.OUT1(n52),
    .VSS(VSS),
    .IN1(n26),
    .IN2(n29),
    .VDD(VDD));
 AND201 u48 (.OUT1(n53),
    .VSS(VSS),
    .IN1(n27),
    .IN2(n30),
    .VDD(VDD));
 AND301 u49 (.OUT1(n54),
    .VSS(VSS),
    .IN1(n28),
    .IN2(n31),
    .IN3(n34),
    .VDD(VDD));
 AND301 u5 (.OUT1(n5),
    .VSS(VSS),
    .IN1(in3),
    .IN2(n0),
    .IN3(n3),
    .VDD(VDD));
 AND301 u50 (.OUT1(n55),
    .VSS(VSS),
    .IN1(n32),
    .IN2(n35),
    .IN3(n38),
    .VDD(VDD));
 DFCL11 u51 (.Q(n56),
    .C(clknet_1_1__leaf_clk),
    .D(n36),
    .QB(n57),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u52 (.Q(n58),
    .C(clknet_1_1__leaf_clk),
    .D(n29),
    .QB(n59),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u53 (.Q(n60),
    .C(clknet_1_1__leaf_clk),
    .D(n22),
    .QB(n61),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 u54 (.Q(n62),
    .C(n15),
    .D(n18),
    .QB(n63),
    .PRB(n16),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 u55 (.Q(n64),
    .C(n14),
    .D(n17),
    .QB(n65),
    .PRB(n15),
    .VSS(VSS),
    .VDD(VDD));
 INVR01 u56 (.OUT1(n66),
    .VSS(VSS),
    .IN1(n13),
    .VDD(VDD));
 INVR01 u57 (.OUT1(n67),
    .VSS(VSS),
    .IN1(n11),
    .VDD(VDD));
 INVR05 u58 (.OUT1(n68),
    .VSS(VSS),
    .IN1(n9),
    .VDD(VDD));
 INVR05 u59 (.OUT1(n69),
    .VSS(VSS),
    .IN1(n7),
    .VDD(VDD));
 DFCL11 u6 (.Q(n6),
    .C(clknet_1_0__leaf_clk),
    .D(n3),
    .QB(n7),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 MX2101 u60 (.D0(n10),
    .OUT1(n70),
    .A0(n8),
    .D1(n11),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 u61 (.D0(n14),
    .OUT1(n71),
    .A0(n12),
    .D1(n15),
    .VSS(VSS),
    .VDD(VDD));
 NND201 u62 (.OUT1(n72),
    .VSS(VSS),
    .IN1(n13),
    .IN2(n16),
    .VDD(VDD));
 NND201 u63 (.OUT1(n73),
    .VSS(VSS),
    .IN1(n14),
    .IN2(n17),
    .VDD(VDD));
 NND401 u64 (.OUT1(n74),
    .VSS(VSS),
    .IN1(n15),
    .IN2(n18),
    .IN3(n21),
    .IN4(n24),
    .VDD(VDD));
 NND401 u65 (.OUT1(n75),
    .VSS(VSS),
    .IN1(n22),
    .IN2(n25),
    .IN3(n28),
    .IN4(n31),
    .VDD(VDD));
 NND601 u66 (.OUT1(n76),
    .VSS(VSS),
    .IN1(n29),
    .IN2(n32),
    .IN3(n35),
    .IN4(n38),
    .IN5(n41),
    .IN6(n44),
    .VDD(VDD));
 NND601 u67 (.OUT1(n77),
    .VSS(VSS),
    .IN1(n42),
    .IN2(n45),
    .IN3(n48),
    .IN4(n51),
    .IN5(n54),
    .IN6(n57),
    .VDD(VDD));
 NOR200 u68 (.OUT1(n78),
    .VSS(VSS),
    .IN1(n55),
    .IN2(n58),
    .VDD(VDD));
 NOR200 u69 (.OUT1(n79),
    .VSS(VSS),
    .IN1(n56),
    .IN2(n59),
    .VDD(VDD));
 DFCL11 u7 (.Q(n8),
    .C(clknet_1_0__leaf_clk),
    .D(n0),
    .QB(n9),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 NOR300 u70 (.OUT1(n80),
    .VSS(VSS),
    .IN1(n57),
    .IN2(n60),
    .IN3(n63),
    .VDD(VDD));
 NOR300 u71 (.OUT1(n81),
    .VSS(VSS),
    .IN1(n61),
    .IN2(n64),
    .IN3(n67),
    .VDD(VDD));
 NOR401 u72 (.OUT1(n82),
    .VSS(VSS),
    .IN1(n65),
    .IN2(n68),
    .IN3(n71),
    .IN4(n74),
    .VDD(VDD));
 NOR401 u73 (.OUT1(n83),
    .VSS(VSS),
    .IN1(n72),
    .IN2(n75),
    .IN3(n78),
    .IN4(n81),
    .VDD(VDD));
 OR2101 u74 (.OUT1(n84),
    .VSS(VSS),
    .IN1(n79),
    .IN2(n82),
    .VDD(VDD));
 OR2101 u75 (.OUT1(n85),
    .VSS(VSS),
    .IN1(n80),
    .IN2(n83),
    .VDD(VDD));
 ORND01 u76 (.A(in0),
    .B(in3),
    .C(n0),
    .OUT1(n86),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 u77 (.A(in3),
    .B(n0),
    .C(n3),
    .OUT1(n87),
    .VSS(VSS),
    .VDD(VDD));
 XNR201 u78 (.OUT1(n88),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .VDD(VDD));
 XNR201 u79 (.OUT1(n89),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .VDD(VDD));
 DFCL11 u8 (.Q(n10),
    .C(clknet_1_0__leaf_clk),
    .D(in3),
    .QB(n11),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 XOR201 u80 (.OUT1(n90),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .VDD(VDD));
 XOR201 u81 (.OUT1(n91),
    .VSS(VSS),
    .IN1(in0),
    .IN2(in3),
    .VDD(VDD));
 CDRI01 u82 (.Q(n92),
    .VSS(VSS),
    .IN1(in0),
    .VDD(VDD));
 CDRI01 u83 (.Q(n93),
    .VSS(VSS),
    .IN1(n91),
    .VDD(VDD));
 INVR02 u84 (.OUT1(n94),
    .VSS(VSS),
    .IN1(n89),
    .VDD(VDD));
 INVR02 u85 (.OUT1(n95),
    .VSS(VSS),
    .IN1(n87),
    .VDD(VDD));
 INVR04 u86 (.OUT1(n96),
    .VSS(VSS),
    .IN1(n85),
    .VDD(VDD));
 INVR04 u87 (.OUT1(n97),
    .VSS(VSS),
    .IN1(n83),
    .VDD(VDD));
 INVR06 u88 (.OUT1(n98),
    .VSS(VSS),
    .IN1(n81),
    .VDD(VDD));
 INVR06 u89 (.OUT1(n99),
    .VSS(VSS),
    .IN1(n79),
    .VDD(VDD));
 DFPR11 u9 (.Q(n12),
    .C(in0),
    .D(in3),
    .QB(n13),
    .PRB(in3),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 u90 (.A(n82),
    .B(n85),
    .C(n88),
    .OUT1(n100),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 u91 (.A(n86),
    .B(n89),
    .C(n92),
    .OUT1(n101),
    .VSS(VSS),
    .VDD(VDD));
 AND201 u92 (.OUT1(n102),
    .VSS(VSS),
    .IN1(n85),
    .IN2(n88),
    .VDD(VDD));
 AND201 u93 (.OUT1(n103),
    .VSS(VSS),
    .IN1(n86),
    .IN2(n89),
    .VDD(VDD));
 AND301 u94 (.OUT1(n104),
    .VSS(VSS),
    .IN1(n87),
    .IN2(n90),
    .IN3(n93),
    .VDD(VDD));
 AND301 u95 (.OUT1(n105),
    .VSS(VSS),
    .IN1(n91),
    .IN2(n94),
    .IN3(n97),
    .VDD(VDD));
 DFCL11 u96 (.Q(n106),
    .C(clknet_1_1__leaf_clk),
    .D(n95),
    .QB(n107),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u97 (.Q(n108),
    .C(clknet_1_1__leaf_clk),
    .D(n88),
    .QB(n109),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 u98 (.Q(n110),
    .C(clknet_1_1__leaf_clk),
    .D(n81),
    .QB(n111),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 u99 (.Q(n112),
    .C(n74),
    .D(n77),
    .QB(n113),
    .PRB(n75),
    .VSS(VSS),
    .VDD(VDD));
 CDRI01 clkbuf_0_clk (.Q(clknet_0_clk),
    .IN1(clk));
 CDRI01 clkbuf_1_0__f_clk (.Q(clknet_1_0__leaf_clk),
    .IN1(clknet_0_clk));
 CDRI01 clkbuf_1_1__f_clk (.Q(clknet_1_1__leaf_clk),
    .IN1(clknet_0_clk));
endmodule
