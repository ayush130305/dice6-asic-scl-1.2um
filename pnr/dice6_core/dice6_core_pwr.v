module dice6_core (clk,
    roll,
    rolling_pn,
    rst_n,
    face_pn,
    led_pn);
 input clk;
 input roll;
 output rolling_pn;
 input rst_n;
 output [2:0] face_pn;
 output [6:0] led_pn;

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
 wire rolling;
 wire \u_dice.btn_prev ;
 wire \u_dice.pending ;
 wire \u_dice.u_btn.s1 ;
 wire \u_dice.u_btn.s2 ;
 wire \u_dice.u_btn.samp ;
 wire \u_dice.u_lfsr.fb ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire clknet_0_clk;
 wire clknet_2_0__leaf_clk;
 wire clknet_2_1__leaf_clk;
 wire clknet_2_2__leaf_clk;
 wire clknet_2_3__leaf_clk;
 wire [0:0] _077_;
 wire [15:0] _078_;
 wire [2:0] face;
 wire [6:0] led;
 wire [15:0] \u_dice.lfsr ;
 wire [15:0] \u_dice.presc ;

 INVR01 _116_ (.OUT1(_050_),
    .VSS(VSS),
    .IN1(\u_dice.pending ),
    .VDD(VDD));
 INVR01 _117_ (.OUT1(_051_),
    .VSS(VSS),
    .IN1(\u_dice.presc [10]),
    .VDD(VDD));
 INVR01 _118_ (.OUT1(_052_),
    .VSS(VSS),
    .IN1(\u_dice.presc [4]),
    .VDD(VDD));
 INVR01 _119_ (.OUT1(_053_),
    .VSS(VSS),
    .IN1(\u_dice.presc [7]),
    .VDD(VDD));
 INVR01 _120_ (.OUT1(_054_),
    .VSS(VSS),
    .IN1(\u_dice.presc [6]),
    .VDD(VDD));
 INVR01 _121_ (.OUT1(_055_),
    .VSS(VSS),
    .IN1(_003_),
    .VDD(VDD));
 INVR01 _122_ (.OUT1(_056_),
    .VSS(VSS),
    .IN1(face[2]),
    .VDD(VDD));
 NND201 _123_ (.OUT1(_057_),
    .VSS(VSS),
    .IN1(face[1]),
    .IN2(face[2]),
    .VDD(VDD));
 NOR201 _124_ (.OUT1(led[4]),
    .VSS(VSS),
    .IN1(face[0]),
    .IN2(_057_),
    .VDD(VDD));
 AND201 _125_ (.OUT1(_058_),
    .VSS(VSS),
    .IN1(face[1]),
    .IN2(face[0]),
    .VDD(VDD));
 NOR201 _126_ (.OUT1(led[5]),
    .VSS(VSS),
    .IN1(_056_),
    .IN2(_058_),
    .VDD(VDD));
 NOR200 _127_ (.OUT1(_059_),
    .VSS(VSS),
    .IN1(face[0]),
    .IN2(_002_),
    .VDD(VDD));
 NND201 _128_ (.OUT1(_060_),
    .VSS(VSS),
    .IN1(face[1]),
    .IN2(_056_),
    .VDD(VDD));
 NOR200 _129_ (.OUT1(_061_),
    .VSS(VSS),
    .IN1(_059_),
    .IN2(_060_),
    .VDD(VDD));
 NOR200 _130_ (.OUT1(_062_),
    .VSS(VSS),
    .IN1(led[5]),
    .IN2(_061_),
    .VDD(VDD));
 INVR02 _131_ (.OUT1(led[6]),
    .VSS(VSS),
    .IN1(_062_),
    .VDD(VDD));
 NOR300 _132_ (.OUT1(_063_),
    .VSS(VSS),
    .IN1(face[2]),
    .IN2(_002_),
    .IN3(_058_),
    .VDD(VDD));
 NND201 _133_ (.OUT1(_064_),
    .VSS(VSS),
    .IN1(face[0]),
    .IN2(_057_),
    .VDD(VDD));
 NOR200 _134_ (.OUT1(led[3]),
    .VSS(VSS),
    .IN1(_063_),
    .IN2(_064_),
    .VDD(VDD));
 NND201 _135_ (.OUT1(_065_),
    .VSS(VSS),
    .IN1(\u_dice.lfsr [15]),
    .IN2(\u_dice.lfsr [10]),
    .VDD(VDD));
 XNR201 _136_ (.OUT1(_066_),
    .VSS(VSS),
    .IN1(\u_dice.lfsr [15]),
    .IN2(\u_dice.lfsr [10]),
    .VDD(VDD));
 XOR201 _137_ (.OUT1(_067_),
    .VSS(VSS),
    .IN1(\u_dice.lfsr [13]),
    .IN2(\u_dice.lfsr [12]),
    .VDD(VDD));
 XNR201 _138_ (.OUT1(\u_dice.u_lfsr.fb ),
    .VSS(VSS),
    .IN1(_066_),
    .IN2(_067_),
    .VDD(VDD));
 XOR201 _139_ (.OUT1(_078_[1]),
    .VSS(VSS),
    .IN1(\u_dice.presc [1]),
    .IN2(\u_dice.presc [0]),
    .VDD(VDD));
 AND301 _140_ (.OUT1(_068_),
    .VSS(VSS),
    .IN1(\u_dice.presc [1]),
    .IN2(\u_dice.presc [0]),
    .IN3(\u_dice.presc [2]),
    .VDD(VDD));
 ADNR01 _141_ (.A(\u_dice.presc [1]),
    .B(\u_dice.presc [0]),
    .C(\u_dice.presc [2]),
    .OUT1(_069_),
    .VSS(VSS),
    .VDD(VDD));
 NOR200 _142_ (.OUT1(_078_[2]),
    .VSS(VSS),
    .IN1(_068_),
    .IN2(_069_),
    .VDD(VDD));
 NND201 _143_ (.OUT1(_070_),
    .VSS(VSS),
    .IN1(\u_dice.presc [3]),
    .IN2(_068_),
    .VDD(VDD));
 XOR201 _144_ (.OUT1(_078_[3]),
    .VSS(VSS),
    .IN1(\u_dice.presc [3]),
    .IN2(_068_),
    .VDD(VDD));
 NOR200 _145_ (.OUT1(_071_),
    .VSS(VSS),
    .IN1(_052_),
    .IN2(_070_),
    .VDD(VDD));
 XNR201 _146_ (.OUT1(_078_[4]),
    .VSS(VSS),
    .IN1(\u_dice.presc [4]),
    .IN2(_070_),
    .VDD(VDD));
 NND601 _147_ (.OUT1(_072_),
    .VSS(VSS),
    .IN1(\u_dice.presc [1]),
    .IN2(\u_dice.presc [0]),
    .IN3(\u_dice.presc [3]),
    .IN4(\u_dice.presc [2]),
    .IN5(\u_dice.presc [5]),
    .IN6(\u_dice.presc [4]),
    .VDD(VDD));
 XOR201 _148_ (.OUT1(_078_[5]),
    .VSS(VSS),
    .IN1(\u_dice.presc [5]),
    .IN2(_071_),
    .VDD(VDD));
 NOR200 _149_ (.OUT1(_073_),
    .VSS(VSS),
    .IN1(_054_),
    .IN2(_072_),
    .VDD(VDD));
 XNR201 _150_ (.OUT1(_078_[6]),
    .VSS(VSS),
    .IN1(\u_dice.presc [6]),
    .IN2(_072_),
    .VDD(VDD));
 NOR300 _151_ (.OUT1(_074_),
    .VSS(VSS),
    .IN1(_053_),
    .IN2(_054_),
    .IN3(_072_),
    .VDD(VDD));
 NOR200 _152_ (.OUT1(_075_),
    .VSS(VSS),
    .IN1(\u_dice.presc [7]),
    .IN2(_073_),
    .VDD(VDD));
 NOR200 _153_ (.OUT1(_078_[7]),
    .VSS(VSS),
    .IN1(_074_),
    .IN2(_075_),
    .VDD(VDD));
 NND201 _154_ (.OUT1(_076_),
    .VSS(VSS),
    .IN1(\u_dice.presc [8]),
    .IN2(_074_),
    .VDD(VDD));
 XOR201 _155_ (.OUT1(_078_[8]),
    .VSS(VSS),
    .IN1(\u_dice.presc [8]),
    .IN2(_074_),
    .VDD(VDD));
 AND301 _156_ (.OUT1(_000_),
    .VSS(VSS),
    .IN1(\u_dice.presc [9]),
    .IN2(\u_dice.presc [8]),
    .IN3(_074_),
    .VDD(VDD));
 INVR01 _157_ (.OUT1(_010_),
    .VSS(VSS),
    .IN1(_000_),
    .VDD(VDD));
 XNR201 _158_ (.OUT1(_078_[9]),
    .VSS(VSS),
    .IN1(\u_dice.presc [9]),
    .IN2(_076_),
    .VDD(VDD));
 OR2101 _159_ (.OUT1(_011_),
    .VSS(VSS),
    .IN1(_051_),
    .IN2(_010_),
    .VDD(VDD));
 XNR201 _160_ (.OUT1(_078_[10]),
    .VSS(VSS),
    .IN1(\u_dice.presc [10]),
    .IN2(_010_),
    .VDD(VDD));
 NND401 _161_ (.OUT1(_012_),
    .VSS(VSS),
    .IN1(\u_dice.presc [9]),
    .IN2(\u_dice.presc [8]),
    .IN3(\u_dice.presc [11]),
    .IN4(\u_dice.presc [10]),
    .VDD(VDD));
 NOR401 _162_ (.OUT1(_013_),
    .VSS(VSS),
    .IN1(_053_),
    .IN2(_054_),
    .IN3(_072_),
    .IN4(_012_),
    .VDD(VDD));
 XNR201 _163_ (.OUT1(_078_[11]),
    .VSS(VSS),
    .IN1(\u_dice.presc [11]),
    .IN2(_011_),
    .VDD(VDD));
 XOR201 _164_ (.OUT1(_078_[12]),
    .VSS(VSS),
    .IN1(\u_dice.presc [12]),
    .IN2(_013_),
    .VDD(VDD));
 ADNR01 _165_ (.A(\u_dice.presc [12]),
    .B(_013_),
    .C(\u_dice.presc [13]),
    .OUT1(_014_),
    .VSS(VSS),
    .VDD(VDD));
 NND201 _166_ (.OUT1(_015_),
    .VSS(VSS),
    .IN1(\u_dice.presc [13]),
    .IN2(\u_dice.presc [12]),
    .VDD(VDD));
 AND301 _167_ (.OUT1(_016_),
    .VSS(VSS),
    .IN1(\u_dice.presc [13]),
    .IN2(\u_dice.presc [12]),
    .IN3(_013_),
    .VDD(VDD));
 NOR200 _168_ (.OUT1(_078_[13]),
    .VSS(VSS),
    .IN1(_014_),
    .IN2(_016_),
    .VDD(VDD));
 XOR201 _169_ (.OUT1(_078_[14]),
    .VSS(VSS),
    .IN1(\u_dice.presc [14]),
    .IN2(_016_),
    .VDD(VDD));
 ADNR01 _170_ (.A(\u_dice.presc [14]),
    .B(_016_),
    .C(\u_dice.presc [15]),
    .OUT1(_017_),
    .VSS(VSS),
    .VDD(VDD));
 NND201 _171_ (.OUT1(_018_),
    .VSS(VSS),
    .IN1(\u_dice.presc [15]),
    .IN2(\u_dice.presc [14]),
    .VDD(VDD));
 NOR200 _172_ (.OUT1(_019_),
    .VSS(VSS),
    .IN1(_015_),
    .IN2(_018_),
    .VDD(VDD));
 NOR300 _173_ (.OUT1(_020_),
    .VSS(VSS),
    .IN1(_012_),
    .IN2(_015_),
    .IN3(_018_),
    .VDD(VDD));
 AND201 _174_ (.OUT1(_021_),
    .VSS(VSS),
    .IN1(_013_),
    .IN2(_019_),
    .VDD(VDD));
 NOR200 _175_ (.OUT1(_078_[15]),
    .VSS(VSS),
    .IN1(_017_),
    .IN2(net2),
    .VDD(VDD));
 MX2101 _176_ (.D0(\u_dice.u_btn.samp ),
    .OUT1(_004_),
    .A0(_021_),
    .D1(net10),
    .VSS(VSS),
    .VDD(VDD));
 NND201 _177_ (.OUT1(_022_),
    .VSS(VSS),
    .IN1(\u_dice.presc [4]),
    .IN2(\u_dice.presc [7]),
    .VDD(VDD));
 NOR300 _178_ (.OUT1(_023_),
    .VSS(VSS),
    .IN1(_054_),
    .IN2(_077_[0]),
    .IN3(_022_),
    .VDD(VDD));
 NND201 _179_ (.OUT1(_024_),
    .VSS(VSS),
    .IN1(\u_dice.presc [1]),
    .IN2(\u_dice.presc [3]),
    .VDD(VDD));
 NND201 _180_ (.OUT1(_025_),
    .VSS(VSS),
    .IN1(\u_dice.presc [2]),
    .IN2(\u_dice.presc [5]),
    .VDD(VDD));
 XOR201 _181_ (.OUT1(_026_),
    .VSS(VSS),
    .IN1(\u_dice.u_btn.samp ),
    .IN2(net9),
    .VDD(VDD));
 NOR300 _182_ (.OUT1(_027_),
    .VSS(VSS),
    .IN1(_024_),
    .IN2(_025_),
    .IN3(_026_),
    .VDD(VDD));
 AND301 _183_ (.OUT1(_028_),
    .VSS(VSS),
    .IN1(_020_),
    .IN2(_023_),
    .IN3(_027_),
    .VDD(VDD));
 MX2101 _184_ (.D0(net13),
    .OUT1(_005_),
    .A0(_028_),
    .D1(net9),
    .VSS(VSS),
    .VDD(VDD));
 NOR200 _185_ (.OUT1(_029_),
    .VSS(VSS),
    .IN1(_050_),
    .IN2(_065_),
    .VDD(VDD));
 NOR200 _186_ (.OUT1(_030_),
    .VSS(VSS),
    .IN1(\u_dice.btn_prev ),
    .IN2(_029_),
    .VDD(VDD));
 NOR200 _187_ (.OUT1(_006_),
    .VSS(VSS),
    .IN1(net11),
    .IN2(_030_),
    .VDD(VDD));
 ADNR01 _188_ (.A(\u_dice.pending ),
    .B(_065_),
    .C(\u_dice.btn_prev ),
    .OUT1(_031_),
    .VSS(VSS),
    .VDD(VDD));
 NOR201 _189_ (.OUT1(_032_),
    .VSS(VSS),
    .IN1(_055_),
    .IN2(_031_),
    .VDD(VDD));
 MX2101 _190_ (.D0(_032_),
    .OUT1(_033_),
    .A0(net12),
    .D1(net2),
    .VSS(VSS),
    .VDD(VDD));
 NND201 _191_ (.OUT1(_034_),
    .VSS(VSS),
    .IN1(net12),
    .IN2(_057_),
    .VDD(VDD));
 INVR01 _192_ (.OUT1(_035_),
    .VSS(VSS),
    .IN1(_034_),
    .VDD(VDD));
 NOR200 _193_ (.OUT1(_036_),
    .VSS(VSS),
    .IN1(net12),
    .IN2(_001_),
    .VDD(VDD));
 ADNR01 _194_ (.A(net8),
    .B(_035_),
    .C(_036_),
    .OUT1(_037_),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 _195_ (.D0(net7),
    .OUT1(_007_),
    .A0(_033_),
    .D1(_037_),
    .VSS(VSS),
    .VDD(VDD));
 AND201 _196_ (.OUT1(_038_),
    .VSS(VSS),
    .IN1(\u_dice.lfsr [10]),
    .IN2(\u_dice.lfsr [5]),
    .VDD(VDD));
 NOR200 _197_ (.OUT1(_039_),
    .VSS(VSS),
    .IN1(\u_dice.lfsr [10]),
    .IN2(\u_dice.lfsr [5]),
    .VDD(VDD));
 NOR300 _198_ (.OUT1(_040_),
    .VSS(VSS),
    .IN1(net12),
    .IN2(_038_),
    .IN3(_039_),
    .VDD(VDD));
 NOR200 _199_ (.OUT1(_041_),
    .VSS(VSS),
    .IN1(net6),
    .IN2(net8),
    .VDD(VDD));
 NOR300 _200_ (.OUT1(_042_),
    .VSS(VSS),
    .IN1(_058_),
    .IN2(_034_),
    .IN3(_041_),
    .VDD(VDD));
 OR2101 _201_ (.OUT1(_043_),
    .VSS(VSS),
    .IN1(_040_),
    .IN2(_042_),
    .VDD(VDD));
 MX2101 _202_ (.D0(net5),
    .OUT1(_008_),
    .A0(_033_),
    .D1(_043_),
    .VSS(VSS),
    .VDD(VDD));
 NOR300 _203_ (.OUT1(_044_),
    .VSS(VSS),
    .IN1(face[1]),
    .IN2(face[0]),
    .IN3(face[2]),
    .VDD(VDD));
 NOR300 _204_ (.OUT1(_045_),
    .VSS(VSS),
    .IN1(_002_),
    .IN2(_058_),
    .IN3(_044_),
    .VDD(VDD));
 ADNR01 _205_ (.A(_002_),
    .B(_058_),
    .C(_045_),
    .OUT1(_046_),
    .VSS(VSS),
    .VDD(VDD));
 ADNR01 _206_ (.A(\u_dice.lfsr [15]),
    .B(_038_),
    .C(net12),
    .OUT1(_047_),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 _207_ (.A(\u_dice.lfsr [15]),
    .B(_038_),
    .C(_047_),
    .OUT1(_048_),
    .VSS(VSS),
    .VDD(VDD));
 ORND01 _208_ (.A(_034_),
    .B(_046_),
    .C(_048_),
    .OUT1(_049_),
    .VSS(VSS),
    .VDD(VDD));
 MX2101 _209_ (.D0(net3),
    .OUT1(_009_),
    .A0(_033_),
    .D1(_049_),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _210_ (.Q(\u_dice.u_btn.samp ),
    .C(clknet_2_2__leaf_clk),
    .D(_004_),
    .QB(_080_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _211_ (.Q(rolling),
    .C(clknet_2_2__leaf_clk),
    .D(_005_),
    .QB(_079_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _212_ (.Q(\u_dice.pending ),
    .C(clknet_2_1__leaf_clk),
    .D(_006_),
    .QB(_081_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _213_ (.Q(\u_dice.u_btn.s2 ),
    .C(clknet_2_2__leaf_clk),
    .D(\u_dice.u_btn.s1 ),
    .QB(_082_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _214_ (.Q(\u_dice.u_btn.s1 ),
    .C(clknet_2_2__leaf_clk),
    .D(roll),
    .QB(_083_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 _215_ (.Q(\u_dice.lfsr [0]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.u_lfsr.fb ),
    .QB(_084_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _216_ (.Q(\u_dice.lfsr [1]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [0]),
    .QB(_085_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _217_ (.Q(\u_dice.lfsr [2]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [1]),
    .QB(_086_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _218_ (.Q(\u_dice.lfsr [3]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [2]),
    .QB(_087_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _219_ (.Q(\u_dice.lfsr [4]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [3]),
    .QB(_088_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 _220_ (.Q(\u_dice.lfsr [5]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [4]),
    .QB(_001_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 _221_ (.Q(\u_dice.lfsr [6]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [5]),
    .QB(_089_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 _222_ (.Q(\u_dice.lfsr [7]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [6]),
    .QB(_090_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _223_ (.Q(\u_dice.lfsr [8]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [7]),
    .QB(_091_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _224_ (.Q(\u_dice.lfsr [9]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [8]),
    .QB(_092_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 _225_ (.Q(\u_dice.lfsr [10]),
    .C(clknet_2_3__leaf_clk),
    .D(\u_dice.lfsr [9]),
    .QB(_093_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFPR11 _226_ (.Q(\u_dice.lfsr [11]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [10]),
    .QB(_094_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _227_ (.Q(\u_dice.lfsr [12]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [11]),
    .QB(_095_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 _228_ (.Q(\u_dice.lfsr [13]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [12]),
    .QB(_096_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _229_ (.Q(\u_dice.lfsr [14]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [13]),
    .QB(_097_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFPR11 _230_ (.Q(\u_dice.lfsr [15]),
    .C(clknet_2_1__leaf_clk),
    .D(\u_dice.lfsr [14]),
    .QB(_098_),
    .PRB(rst_n),
    .VSS(VSS),
    .VDD(VDD));
 DFCL11 _231_ (.Q(\u_dice.presc [0]),
    .C(clknet_2_0__leaf_clk),
    .D(_077_[0]),
    .QB(_077_[0]),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _232_ (.Q(\u_dice.presc [1]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[1]),
    .QB(_099_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _233_ (.Q(\u_dice.presc [2]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[2]),
    .QB(_100_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _234_ (.Q(\u_dice.presc [3]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[3]),
    .QB(_101_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _235_ (.Q(\u_dice.presc [4]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[4]),
    .QB(_102_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _236_ (.Q(\u_dice.presc [5]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[5]),
    .QB(_103_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _237_ (.Q(\u_dice.presc [6]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[6]),
    .QB(_104_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _238_ (.Q(\u_dice.presc [7]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[7]),
    .QB(_105_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _239_ (.Q(\u_dice.presc [8]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[8]),
    .QB(_106_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _240_ (.Q(\u_dice.presc [9]),
    .C(clknet_2_0__leaf_clk),
    .D(_078_[9]),
    .QB(_107_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _241_ (.Q(\u_dice.presc [10]),
    .C(clknet_2_1__leaf_clk),
    .D(_078_[10]),
    .QB(_108_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _242_ (.Q(\u_dice.presc [11]),
    .C(clknet_2_1__leaf_clk),
    .D(_078_[11]),
    .QB(_109_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _243_ (.Q(\u_dice.presc [12]),
    .C(clknet_2_2__leaf_clk),
    .D(_078_[12]),
    .QB(_110_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _244_ (.Q(\u_dice.presc [13]),
    .C(clknet_2_2__leaf_clk),
    .D(_078_[13]),
    .QB(_111_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _245_ (.Q(\u_dice.presc [14]),
    .C(clknet_2_2__leaf_clk),
    .D(_078_[14]),
    .QB(_112_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _246_ (.Q(\u_dice.presc [15]),
    .C(clknet_2_2__leaf_clk),
    .D(_078_[15]),
    .QB(_113_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _247_ (.Q(\u_dice.btn_prev ),
    .C(clknet_2_2__leaf_clk),
    .D(net11),
    .QB(_003_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _248_ (.Q(face[0]),
    .C(clknet_2_3__leaf_clk),
    .D(_007_),
    .QB(_115_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _249_ (.Q(face[1]),
    .C(clknet_2_3__leaf_clk),
    .D(_008_),
    .QB(_114_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 DFCL11 _250_ (.Q(face[2]),
    .C(clknet_2_2__leaf_clk),
    .D(_009_),
    .QB(_002_),
    .VSS(VSS),
    .CLRB(rst_n),
    .VDD(VDD));
 INVR05 \drv_face[0].u_drv  (.OUT1(face_pn[0]),
    .VSS(VSS),
    .IN1(net8),
    .VDD(VDD));
 INVR05 \drv_face[1].u_drv  (.OUT1(face_pn[1]),
    .VSS(VSS),
    .IN1(net6),
    .VDD(VDD));
 INVR05 \drv_face[2].u_drv  (.OUT1(face_pn[2]),
    .VSS(VSS),
    .IN1(net4),
    .VDD(VDD));
 INVR05 \drv_led[0].u_drv  (.OUT1(led_pn[0]),
    .VSS(VSS),
    .IN1(net1),
    .VDD(VDD));
 INVR05 \drv_led[1].u_drv  (.OUT1(led_pn[1]),
    .VSS(VSS),
    .IN1(led[5]),
    .VDD(VDD));
 INVR05 \drv_led[2].u_drv  (.OUT1(led_pn[2]),
    .VSS(VSS),
    .IN1(led[4]),
    .VDD(VDD));
 INVR05 \drv_led[3].u_drv  (.OUT1(led_pn[3]),
    .VSS(VSS),
    .IN1(led[3]),
    .VDD(VDD));
 INVR05 \drv_led[4].u_drv  (.OUT1(led_pn[4]),
    .VSS(VSS),
    .IN1(led[4]),
    .VDD(VDD));
 INVR05 \drv_led[5].u_drv  (.OUT1(led_pn[5]),
    .VSS(VSS),
    .IN1(led[5]),
    .VDD(VDD));
 INVR05 \drv_led[6].u_drv  (.OUT1(led_pn[6]),
    .VSS(VSS),
    .IN1(led[6]),
    .VDD(VDD));
 INVR05 u_drv_rolling (.OUT1(rolling_pn),
    .VSS(VSS),
    .IN1(net11),
    .VDD(VDD));
 CDRI01 max_cap1 (.Q(net1),
    .IN1(led[6]));
 CDRI01 max_cap2 (.Q(net2),
    .IN1(_021_));
 CDRI01 max_cap3 (.Q(net3),
    .IN1(net4));
 CDRI01 max_cap4 (.Q(net4),
    .IN1(face[2]));
 CDRI01 max_cap5 (.Q(net5),
    .IN1(net6));
 CDRI01 max_cap6 (.Q(net6),
    .IN1(face[1]));
 CDRI01 max_cap7 (.Q(net7),
    .IN1(net8));
 CDRI01 max_cap8 (.Q(net8),
    .IN1(face[0]));
 CDRI01 max_cap9 (.Q(net9),
    .IN1(net10));
 CDRI01 wire10 (.Q(net10),
    .IN1(\u_dice.u_btn.s2 ));
 CDRI01 max_cap11 (.Q(net11),
    .IN1(net12));
 CDRI01 wire12 (.Q(net12),
    .IN1(rolling));
 CDRI01 max_cap13 (.Q(net13),
    .IN1(rolling));
 CDRI01 clkbuf_0_clk (.Q(clknet_0_clk),
    .IN1(clk));
 CDRI01 clkbuf_2_0__f_clk (.Q(clknet_2_0__leaf_clk),
    .IN1(clknet_0_clk));
 CDRI01 clkbuf_2_1__f_clk (.Q(clknet_2_1__leaf_clk),
    .IN1(clknet_0_clk));
 CDRI01 clkbuf_2_2__f_clk (.Q(clknet_2_2__leaf_clk),
    .IN1(clknet_0_clk));
 CDRI01 clkbuf_2_3__f_clk (.Q(clknet_2_3__leaf_clk),
    .IN1(clknet_0_clk));
endmodule
