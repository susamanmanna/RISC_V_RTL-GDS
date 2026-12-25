ut[25])
  );
  MUX2_X1 _26_ (
    .I0(mov1[26]),
    .I1(mov2[26]),
    .S(mov_sel),
    .Z(mov_out[26])
  );
  MUX2_X1 _27_ (
    .I0(mov1[27]),
    .I1(mov2[27]),
    .S(mov_sel),
    .Z(mov_out[27])
  );
  MUX2_X1 _28_ (
    .I0(mov1[28]),
    .I1(mov2[28]),
    .S(mov_sel),
    .Z(mov_out[28])
  );
  MUX2_X1 _29_ (
    .I0(mov1[29]),
    .I1(mov2[29]),
    .S(mov_sel),
    .Z(mov_out[29])
  );
  MUX2_X1 _30_ (
    .I0(mov1[30]),
    .I1(mov2[30]),
    .S(mov_sel),
    .Z(mov_out[30])
  );
  MUX2_X1 _31_ (
    .I0(mov1[31]),
    .I1(mov2[31]),
    .S(mov_sel),
    .Z(mov_out[31])
  );
endmodule

module operand_decode(clk, isB_pos, instruction, pc_f, imme_d, branch_target, is_branch, ISstall, rd_d, pc_d, control_unit_d, is_imm, isRET_d, isSt_d, isLd_d, isWrite_d, isComp, iscall_d, rA1, rA2, raE
, rbE, is_bran_op);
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
  input ISstall;
  wire ISstall;
  wire [31:0] b_target;
  output [31:0] branch_target;
  wire [31:0] branch_target;
  input clk;
  wire clk;
  output [4:0] control_unit_d;
  wire [4:0] control_unit_d;
  wire [31:0] exte_imm;
  wire gnd;
  wire [26:0] imm_forB;
  output [31:0] imme_d;
  wire [31:0] imme_d;
  wire [31:0] immedi;
  input [31:0] instruction;
  wire [31:0] instruction;
  input isB_pos;
  wire isB_pos;
  output isComp;
  wire isComp;
  output isLd_d;
  wire isLd_d;
  wire isRET;
  output isRET_d;
  wire isRET_d;
  wire isSt;
  output isSt_d;
  wire isSt_d;
  output isWrite_d;
  wire isWrite_d;
  output is_bran_op;
  wire is_bran_op;
  input is_branch;
  wire is_branch;
  output is_imm;
  wire is_imm;
  output iscall_d;
  wire iscall_d;
  output [31:0] pc_d;
  wire [31:0] pc_d;
  input [31:0] pc_f;
  wire [31:0] pc_f;
  output [3:0] rA1;
  wire [3:0] rA1;
  output [3:0] rA2;
  wire [3:0] rA2;
  output [3:0] raE;
  wire [3:0] raE;
  output [3:0] rbE;
  wire [3:0] rbE;
  wire [3:0] rd;
  output [3:0] rd_d;
  wire [3:0] rd_d;
  wire [3:0] returnA;
  wire [3:0] rs1;
  wire [3:0] rs2;
  wire [31:0] sel0;
  wire [31:0] sel1;
  wire [31:0] wimme_defa;
  wire [31:0] wimme_movh;
  wire [31:0] wimme_movu;
  wire [31:0] wimme_zero;
  INV_X1 _267_ (
    .I(isWrite_d),
    .ZN(_240_)
  );
  INV_X1 _268_ (
    .I(control_unit_d[0]),
    .ZN(_241_)
  );
  INV_X1 _269_ (
    .I(clk),
    .ZN(_000_)
  );
  INV_X1 _270_ (
    .I(instruction[30]),
    .ZN(_242_)
  );
  MUX2_X1 _271_ (
    .I0(rA1[3]),
    .I1(raE[3]),
    .S(ISstall),
    .Z(_239_)
  );
  MUX2_X1 _272_ (
    .I0(rA1[2]),
    .I1(raE[2]),
    .S(ISstall),
    .Z(_238_)
  );
  MUX2_X1 _273_ (
    .I0(rA1[1]),
    .I1(raE[1]),
    .S(ISstall),
    .Z(_237_)
  );
  MUX2_X1 _274_ (
    .I0(rA1[0]),
    .I1(raE[0]),
    .S(ISstall),
    .Z(_236_)
  );
  NOR2_X1 _275_ (
    .A1(is_branch),
    .A2(isB_pos),
    .ZN(_243_)
  );
  NOR3_X1 _276_ (
    .A1(instruction[31]),
    .A2(is_branch),
    .A3(isB_pos),
    .ZN(_244_)
  );
  NAND2_X1 _277_ (
    .A1(instruction[30]),
    .A2(_243_),
    .ZN(_245_)
  );
  AOI21_X1 _278_ (
    .A1(instruction[30]),
    .A2(_243_),
    .B(_244_),
    .ZN(_246_)
  );
  NAND2_X1 _279_ (
    .A1(instruction[29]),
    .A2(_243_),
    .ZN(_247_)
  );
  AND4_X1 _280_ (
    .A1(instruction[29]),
    .A2(_242_),
    .A3(instruction[31]),
    .A4(_243_),
    .Z(_248_)
  );
  NOR3_X1 _281_ (
    .A1(instruction[27]),
    .A2(is_branch),
    .A3(isB_pos),
    .ZN(_249_)
  );
  OR3_X1 _282_ (
    .A1(instruction[27]),
    .A2(is_branch),
    .A3(isB_pos),
    .Z(_250_)
  );
  NAND2_X1 _283_ (
    .A1(instruction[28]),
    .A2(_243_),
    .ZN(_251_)
  );
  NAND3_X1 _284_ (
    .A1(_248_),
    .A2(_250_),
    .A3(_251_),
    .ZN(_252_)
  );
  NAND2_X1 _285_ (
    .A1(ISstall),
    .A2(iscall_d),
    .ZN(_253_)
  );
  OAI21_X1 _286_ (
    .A1(ISstall),
    .A2(_252_),
    .B(_253_),
    .ZN(_235_)
  );
  NAND2_X1 _287_ (
    .A1(ISstall),
    .A2(isComp),
    .ZN(_254_)
  );
  OAI21_X1 _288_ (
    .A1(instruction[28]),
    .A2(instruction[29]),
    .B(_243_),
    .ZN(_255_)
  );
  NOR2_X1 _289_ (
    .A1(ISstall),
    .A2(_250_),
    .ZN(_256_)
  );
  INV_X1 _290_ (
    .I(_256_),
    .ZN(_257_)
  );
  NAND3_X1 _291_ (
    .A1(_246_),
    .A2(_255_),
    .A3(_256_),
    .ZN(_258_)
  );
  NAND2_X1 _292_ (
    .A1(_254_),
    .A2(_258_),
    .ZN(_234_)
  );
  NOR2_X1 _293_ (
    .A1(ISstall),
    .A2(_244_),
    .ZN(_259_)
  );
  AOI22_X1 _294_ (
    .A1(ISstall),
    .A2(_240_),
    .B1(_252_),
    .B2(_259_),
    .ZN(_233_)
  );
  NAND4_X1 _295_ (
    .A1(instruction[28]),
    .A2(instruction[29]),
    .A3(instruction[30]),
    .A4(_243_),
    .ZN(_260_)
  );
  NAND2_X1 _296_ (
    .A1(ISstall),
    .A2(isLd_d),
    .ZN(_261_)
  );
  OAI21_X1 _297_ (
    .A1(_257_),
    .A2(_260_),
    .B(_261_),
    .ZN(_232_)
  );
  NOR2_X1 _298_ (
    .A1(_249_),
    .A2(_260_),
    .ZN(isSt)
  );
  MUX2_X1 _299_ (
    .I0(isSt),
    .I1(isSt_d),
    .S(ISstall),
    .Z(_231_)
  );
  AND4_X1 _300_ (
    .A1(instruction[28]),
    .A2(_243_),
    .A3(_248_),
    .A4(_249_),
    .Z(isRET)
  );
  MUX2_X1 _301_ (
    .I0(isRET),
    .I1(isRET_d),
    .S(ISstall),
    .Z(_230_)
  );
  MUX2_X1 _302_ (
    .I0(instruction[26]),
    .I1(is_imm),
    .S(ISstall),
    .Z(_229_)
  );
  NAND2_X1 _303_ (
    .A1(ISstall),
    .A2(control_unit_d[4]),
    .ZN(_262_)
  );
  OAI21_X1 _304_ (
    .A1(ISstall),
    .A2(_244_),
    .B(_262_),
    .ZN(_228_)
  );
  NAND2_X1 _305_ (
    .A1(ISstall),
    .A2(control_unit_d[3]),
    .ZN(_263_)
  );
  OAI21_X1 _306_ (
    .A1(ISstall),
    .A2(_245_),
    .B(_263_),
    .ZN(_227_)
  );
  NAND2_X1 _307_ (
    .A1(ISstall),
    .A2(control_unit_d[2]),
    .ZN(_264_)
  );
  OAI21_X1 _308_ (
    .A1(ISstall),
    .A2(_247_),
    .B(_264_),
    .ZN(_226_)
  );
  NAND2_X1 _309_ (
    .A1(ISstall),
    .A2(control_unit_d[1]),
    .ZN(_265_)
  );
  OAI21_X1 _310_ (
    .A1(ISstall),
    .A2(_251_),
    .B(_265_),
    .ZN(_225_)
  );
  AOI21_X1 _311_ (
    .A1(ISstall),
    .A2(_241_),
    .B(_256_),
    .ZN(_224_)
  );
  MUX2_X1 _312_ (
    .I0(pc_f[31]),
    .I1(pc_d[31]),
    .S(ISstall),
    .Z(_223_)
  );
  MUX2_X1 _313_ (
    .I0(pc_f[30]),
    .I1(pc_d[30]),
    .S(ISstall),
    .Z(_222_)
  );
  MUX2_X1 _314_ (
    .I0(pc_f[29]),
    .I1(pc_d[29]),
    .S(ISstall),
    .Z(_221_)
  );
  MUX2_X1 _315_ (
    .I0(pc_f[28]),
    .I1(pc_d[28]),
    .S(ISstall),
    .Z(_220_)
  );
  MUX2_X1 _316_ (
    .I0(pc_f[27]),
    .I1(pc_d[27]),
    .S(ISstall),
    .Z(_219_)
  );
  MUX2_X1 _317_ (
    .I0(pc_f[26]),
    .I1(pc_d[26]),
    .S(ISstall),
    .Z(_218_)
  );
  MUX2_X1 _318_ (
    .I0(pc_f[25]),
    .I1(pc_d[25]),
    .S(ISstall),
    .Z(_217_)
  );
  MUX2_X1 _319_ (
    .I0(pc_f[24]),
    .I1(pc_d[24]),
    .S(ISstall),
    .Z(_216_)
  );
  MUX2_X1 _320_ (
    .I0(pc_f[23]),
    .I1(pc_d[23]),
    .S(ISstall),
    .Z(_215_)
  );
  MUX2_X1 _321_ (
    .I0(pc_f[22]),
    .I1(pc_d[22]),
    .S(ISstall),
    .Z(_214_)
  );
  MUX2_X1 _322_ (
    .I0(pc_f[21]),
    .I1(pc_d[21]),
    .S(ISstall),
    .Z(_213_)
  );
  MUX2_X1 _323_ (
    .I0(pc_f[20]),
    .I1(pc_d[20]),
    .S(ISstall),
    .Z(_212_)
  );
  MUX2_X1 _324_ (
    .I0(pc_f[19]),
    .I1(pc_d[19]),
    .S(ISstall),
    .Z(_211_)
  );
  MUX2_X1 _325_ (
    .I0(pc_f[18]),
    .I1(pc_d[18]),
    .S(ISstall),
    .Z(_210_)
  );
  MUX2_X1 _326_ (
    .I0(pc_f[17]),
    .I1(pc_d[17]),
    .S(ISstall),
    .Z(_209_)
  );
  MUX2_X1 _327_ (
    .I0(pc_f[16]),
    .I1(pc_d[16]),
    .S(ISstall),
    .Z(_208_)
  );
  MUX2_X1 _328_ (
    .I0(pc_f[15]),
    .I1(pc_d[15]),
    .S(ISstall),
    .Z(_207_)
  );
  MUX2_X1 _329_ (
    .I0(pc_f[14]),
    .I1(pc_d[14]),
    .S(ISstall),
    .Z(_206_)
  );
  MUX2_X1 _330_ (
    .I0(pc_f[13]),
    .I1(pc_d[13]),
    .S(ISstall),
    .Z(_205_)
  );
  MUX2_X1 _331_ (
    .I0(pc_f[12]),
    .I1(pc_d[12]),
    .S(ISstall),
    .Z(_204_)
  );
  MUX2_X1 _332_ (
    .I0(pc_f[11]),
    .I1(pc_d[11]),
    .S(ISstall),
    .Z(_203_)
  );
  MUX2_X1 _333_ (
    .I0(pc_f[10]),
    .I1(pc_d[10]),
    .S(ISstall),
    .Z(_202_)
  );
  MUX2_X1 _334_ (
    .I0(pc_f[9]),
    .I1(pc_d[9]),
    .S(ISstall),
    .Z(_201_)
  );
  MUX2_X1 _335_ (
    .I0(pc_f[8]),
    .I1(pc_d[8]),
    .S(ISstall),
    .Z(_200_)
  );
  MUX2_X1 _336_ (
    .I0(pc_f[7]),
    .I1(pc_d[7]),
    .S(ISstall),
    .Z(_199_)
  );
  MUX2_X1 _337_ (
    .I0(pc_f[6]),
    .I1(pc_d[6]),
    .S(ISstall),
    .Z(_198_)
  );
  MUX2_X1 _338_ (
    .I0(pc_f[5]),
    .I1(pc_d[5]),
    .S(ISstall),
    .Z(_197_)
  );
  MUX2_X1 _339_ (
    .I0(pc_f[4]),
    .I1(pc_d[4]),
    .S(ISstall),
    .Z(_196_)
  );
  MUX2_X1 _340_ (
    .I0(pc_f[3]),
    .I1(pc_d[3]),
    .S(ISstall),
    .Z(_195_)
  );
  MUX2_X1 _341_ (
    .I0(pc_f[2]),
    .I1(pc_d[2]),
    .S(ISstall),
    .Z(_194_)
  );
  MUX2_X1 _342_ (
    .I0(pc_f[1]),
    .I1(pc_d[1]),
    .S(ISstall),
    .Z(_193_)
  );
  MUX2_X1 _343_ (
    .I0(pc_f[0]),
    .I1(pc_d[0]),
    .S(ISstall),
    .Z(_192_)
  );
  MUX2_X1 _344_ (
    .I0(instruction[25]),
    .I1(rd_d[3]),
    .S(ISstall),
    .Z(_191_)
  );
  MUX2_X1 _345_ (
    .I0(instruction[24]),
    .I1(rd_d[2]),
    .S(ISstall),
    .Z(_190_)
  );
  MUX2_X1 _346_ (
    .I0(instruction[23]),
    .I1(rd_d[1]),
    .S(ISstall),
    .Z(_189_)
  );
  MUX2_X1 _347_ (
    .I0(instruction[22]),
    .I1(rd_d[0]),
    .S(ISstall),
    .Z(_188_)
  );
  MUX2_X1 _348_ (
    .I0(b_target[31]),
    .I1(branch_target[31]),
    .S(ISstall),
    .Z(_187_)
  );
  MUX2_X1 _349_ (
    .I0(b_target[30]),
    .I1(branch_target[30]),
    .S(ISstall),
    .Z(_186_)
  );
  MUX2_X1 _350_ (
    .I0(b_target[29]),
    .I1(branch_target[29]),
    .S(ISstall),
    .Z(_185_)
  );
  MUX2_X1 _351_ (
    .I0(b_target[28]),
    .I1(branch_target[28]),
    .S(ISstall),
    .Z(_184_)
  );
  MUX2_X1 _352_ (
    .I0(b_target[27]),
    .I1(branch_target[27]),
    .S(ISstall),
    .Z(_183_)
  );
  MUX2_X1 _353_ (
    .I0(b_target[26]),
    .I1(branch_target[26]),
    .S(ISstall),
    .Z(_182_)
  );
  MUX2_X1 _354_ (
    .I0(b_target[25]),
    .I1(branch_target[25]),
    .S(ISstall),
    .Z(_181_)
  );
  MUX2_X1 _355_ (
    .I0(b_target[24]),
    .I1(branch_target[24]),
    .S(ISstall),
    .Z(_180_)
  );
  MUX2_X1 _356_ (
    .I0(b_target[23]),
    .I1(branch_target[23]),
    .S(ISstall),
    .Z(_179_)
  );
  MUX2_X1 _357_ (
    .I0(b_target[22]),
    .I1(branch_target[22]),
    .S(ISstall),
    .Z(_178_)
  );
  MUX2_X1 _358_ (
    .I0(b_target[21]),
    .I1(branch_target[21]),
    .S(ISstall),
    .Z(_177_)
  );
  MUX2_X1 _359_ (
    .I0(b_target[20]),
    .I1(branch_target[20]),
    .S(ISstall),
    .Z(_176_)
  );
  MUX2_X1 _360_ (
    .I0(b_target[19]),
    .I1(branch_target[19]),
    .S(ISstall),
    .Z(_175_)
  );
  MUX2_X1 _361_ (
    .I0(b_target[18]),
    .I1(branch_target[18]),
    .S(ISstall),
    .Z(_174_)
  );
  MUX2_X1 _362_ (
    .I0(b_target[17]),
    .I1(branch_target[17]),
    .S(ISstall),
    .Z(_173_)
  );
  MUX2_X1 _363_ (
    .I0(b_target[16]),
    .I1(branch_target[16]),
    .S(ISstall),
    .Z(_172_)
  );
  MUX2_X1 _364_ (
    .I0(b_target[15]),
    .I1(branch_target[15]),
    .S(ISstall),
    .Z(_171_)
  );
  MUX2_X1 _365_ (
    .I0(b_target[14]),
    .I1(branch_target[14]),
    .S(ISstall),
    .Z(_170_)
  );
  MUX2_X1 _366_ (
    .I0(b_target[13]),
    .I1(branch_target[13]),
    .S(ISstall),
    .Z(_169_)
  );
  MUX2_X1 _367_ (
    .I0(b_target[12]),
    .I1(branch_target[12]),
    .S(ISstall),
    .Z(_168_)
  );
  MUX2_X1 _368_ (
    .I0(b_target[11]),
    .I1(branch_target[11]),
    .S(ISstall),
    .Z(_167_)
  );
  MUX2_X1 _369_ (
    .I0(b_target[10]),
    .I1(branch_target[10]),
    .S(ISstall),
    .Z(_166_)
  );
  MUX2_X1 _370_ (
    .I0(b_target[9]),
    .I1(branch_target[9]),
    .S(ISstall),
    .Z(_165_)
  );
  MUX2_X1 _371_ (
    .I0(b_target[8]),
    .I1(branch_target[8]),
    .S(ISstall),
    .Z(_164_)
  );
  MUX2_X1 _372_ (
    .I0(b_target[7]),
    .I1(branch_target[7]),
    .S(ISstall),
    .Z(_163_)
  );
  MUX2_X1 _373_ (
    .I0(b_target[6]),
    .I1(branch_target[6]),
    .S(ISstall),
    .Z(_162_)
  );
  MUX2_X1 _374_ (
    .I0(b_target[5]),
    .I1(branch_target[5]),
    .S(ISstall),
    .Z(_161_)
  );
  MUX2_X1 _375_ (
    .I0(b_target[4]),
    .I1(branch_target[4]),
    .S(ISstall),
    .Z(_160_)
  );
  MUX2_X1 _376_ (
    .I0(b_target[3]),
    .I1(branch_target[3]),
    .S(ISstall),
    .Z(_159_)
  );
  MUX2_X1 _377_ (
    .I0(b_target[2]),
    .I1(branch_target[2]),
    .S(ISstall),
    .Z(_158_)
  );
  MUX2_X1 _378_ (
    .I0(b_target[1]),
    .I1(branch_target[1]),
    .S(ISstall),
    .Z(_157_)
  );
  MUX2_X1 _379_ (
    .I0(b_target[0]),
    .I1(branch_target[0]),
    .S(ISstall),
    .Z(_156_)
  );
  MUX2_X1 _380_ (
    .I0(immedi[31]),
    .I1(imme_d[31]),
    .S(ISstall),
    .Z(_155_)
  );
  MUX2_X1 _381_ (
    .I0(immedi[30]),
    .I1(imme_d[30]),
    .S(ISstall),
    .Z(_154_)
  );
  MUX2_X1 _382_ (
    .I0(immedi[29]),
    .I1(imme_d[29]),
    .S(ISstall),
    .Z(_153_)
  );
  MUX2_X1 _383_ (
    .I0(immedi[28]),
    .I1(imme_d[28]),
    .S(ISstall),
    .Z(_152_)
  );
  MUX2_X1 _384_ (
    .I0(immedi[27]),
    .I1(imme_d[27]),
    .S(ISstall),
    .Z(_151_)
  );
  MUX2_X1 _385_ (
    .I0(immedi[26]),
    .I1(imme_d[26]),
    .S(ISstall),
    .Z(_150_)
  );
  MUX2_X1 _386_ (
    .I0(immedi[25]),
    .I1(imme_d[25]),
    .S(ISstall),
    .Z(_149_)
  );
  MUX2_X1 _387_ (
    .I0(immedi[24]),
    .I1(imme_d[24]),
    .S(ISstall),
    .Z(_148_)
  );
  MUX2_X1 _388_ (
    .I0(immedi[23]),
    .I1(imme_d[23]),
    .S(ISstall),
    .Z(_147_)
  );
  MUX2_X1 _389_ (
    .I0(immedi[22]),
    .I1(imme_d[22]),
    .S(ISstall),
    .Z(_146_)
  );
  MUX2_X1 _390_ (
    .I0(immedi[21]),
    .I1(imme_d[21]),
    .S(ISstall),
    .Z(_145_)
  );
  MUX2_X1 _391_ (
    .I0(immedi[20]),
    .I1(imme_d[20]),
    .S(ISstall),
    .Z(_144_)
  );
  MUX2_X1 _392_ (
    .I0(immedi[19]),
    .I1(imme_d[19]),
    .S(ISstall),
    .Z(_143_)
  );
  MUX2_X1 _393_ (
    .I0(immedi[18]),
    .I1(imme_d[18]),
    .S(ISstall),
    .Z(_142_)
  );
  MUX2_X1 _394_ (
    .I0(immedi[17]),
    .I1(imme_d[17]),
    .S(ISstall),
    .Z(_141_)
  );
  MUX2_X1 _395_ (
    .I0(immedi[16]),
    .I1(imme_d[16]),
    .S(ISstall),
    .Z(_140_)
  );
  MUX2_X1 _396_ (
    .I0(immedi[15]),
    .I1(imme_d[15]),
    .S(ISstall),
    .Z(_139_)
  );
  MUX2_X1 _397_ (
    .I0(immedi[14]),
    .I1(imme_d[14]),
    .S(ISstall),
    .Z(_138_)
  );
  MUX2_X1 _398_ (
    .I0(immedi[13]),
    .I1(imme_d[13]),
    .S(ISstall),
    .Z(_137_)
  );
  MUX2_X1 _399_ (
    .I0(immedi[12]),
    .I1(imme_d[12]),
    .S(ISstall),
    .Z(_136_)
  );
  MUX2_X1 _400_ (
    .I0(immedi[11]),
    .I1(imme_d[11]),
    .S(ISstall),
    .Z(_135_)
  );
  MUX2_X1 _401_ (
    .I0(immedi[10]),
    .I1(imme_d[10]),
    .S(ISstall),
    .Z(_134_)
  );
  MUX2_X1 _402_ (
    .I0(immedi[9]),
    .I1(imme_d[9]),
    .S(ISstall),
    .Z(_133_)
  );
  MUX2_X1 _403_ (
    .I0(immedi[8]),
    .I1(imme_d[8]),
    .S(ISstall),
    .Z(_132_)
  );
  MUX2_X1 _404_ (
    .I0(immedi[7]),
    .I1(imme_d[7]),
    .S(ISstall),
    .Z(_131_)
  );
  MUX2_X1 _405_ (
    .I0(immedi[6]),
    .I1(imme_d[6]),
    .S(ISstall),
    .Z(_130_)
  );
  MUX2_X1 _406_ (
    .I0(immedi[5]),
    .I1(imme_d[5]),
    .S(ISstall),
    .Z(_129_)
  );
  MUX2_X1 _407_ (
    .I0(immedi[4]),
    .I1(imme_d[4]),
    .S(ISstall),
    .Z(_128_)
  );
  MUX2_X1 _408_ (
    .I0(immedi[3]),
    .I1(imme_d[3]),
    .S(ISstall),
    .Z(_127_)
  );
  MUX2_X1 _409_ (
    .I0(immedi[2]),
    .I1(imme_d[2]),
    .S(ISstall),
    .Z(_126_)
  );
  MUX2_X1 _410_ (
    .I0(immedi[1]),
    .I1(imme_d[1]),
    .S(ISstall),
    .Z(_125_)
  );
  MUX2_X1 _411_ (
    .I0(immedi[0]),
    .I1(imme_d[0]),
    .S(ISstall),
    .Z(_124_)
  );
  MUX2_X1 _412_ (
    .I0(rA2[3]),
    .I1(rbE[3]),
    .S(ISstall),
    .Z(_123_)
  );
  MUX2_X1 _413_ (
    .I0(rA2[2]),
    .I1(rbE[2]),
    .S(ISstall),
    .Z(_122_)
  );
  MUX2_X1 _414_ (
    .I0(rA2[1]),
    .I1(rbE[1]),
    .S(ISstall),
    .Z(_121_)
  );
  MUX2_X1 _415_ (
    .I0(rA2[0]),
    .I1(rbE[0]),
    .S(ISstall),
    .Z(_120_)
  );
  NOR3_X1 _416_ (
    .A1(_247_),
    .A2(_249_),
    .A3(_251_),
    .ZN(_266_)
  );
  NOR3_X1 _417_ (
    .A1(_244_),
    .A2(_255_),
    .A3(_266_),
    .ZN(is_bran_op)
  );
  INV_X1 _418_ (
    .I(clk),
    .ZN(_001_)
  );
  INV_X1 _419_ (
    .I(clk),
    .ZN(_002_)
  );
  INV_X1 _420_ (
    .I(clk),
    .ZN(_003_)
  );
  INV_X1 _421_ (
    .I(clk),
    .ZN(_004_)
  );
  INV_X1 _422_ (
    .I(clk),
    .ZN(_005_)
  );
  INV_X1 _423_ (
    .I(clk),
    .ZN(_006_)
  );
  INV_X1 _424_ (
    .I(clk),
    .ZN(_007_)
  );
  INV_X1 _425_ (
    .I(clk),
    .ZN(_008_)
  );
  INV_X1 _426_ (
    .I(clk),
    .ZN(_009_)
  );
  INV_X1 _427_ (
    .I(clk),
    .ZN(_010_)
  );
  INV_X1 _428_ (
    .I(clk),
    .ZN(_011_)
  );
  INV_X1 _429_ (
    .I(clk),
    .ZN(_012_)
  );
  INV_X1 _430_ (
    .I(clk),
    .ZN(_013_)
  );
  INV_X1 _431_ (
    .I(clk),
    .ZN(_014_)
  );
  INV_X1 _432_ (
    .I(clk),
    .ZN(_015_)
  );
  INV_X1 _433_ (
    .I(clk),
    .ZN(_016_)
  );
  INV_X1 _434_ (
    .I(clk),
    .ZN(_017_)
  );
  INV_X1 _435_ (
    .I(clk),
    .ZN(_018_)
  );
  INV_X1 _436_ (
    .I(clk),
    .ZN(_019_)
  );
  INV_X1 _437_ (
    .I(clk),
    .ZN(_020_)
  );
  INV_X1 _438_ (
    .I(clk),
    .ZN(_021_)
  );
  INV_X1 _439_ (
    .I(clk),
    .ZN(_022_)
  );
  INV_X1 _440_ (
    .I(clk),
    .ZN(_023_)
  );
  INV_X1 _441_ (
    .I(clk),
    .ZN(_024_)
  );
  INV_X1 _442_ (
    .I(clk),
    .ZN(_025_)
  );
  INV_X1 _443_ (
    .I(clk),
    .ZN(_026_)
  );
  INV_X1 _444_ (
    .I(clk),
    .ZN(_027_)
  );
  INV_X1 _445_ (
    .I(clk),
    .ZN(_028_)
  );
  INV_X1 _446_ (
    .I(clk),
    .ZN(_029_)
  );
  INV_X1 _447_ (
    .I(clk),
    .ZN(_030_)
  );
  INV_X1 _448_ (
    .I(clk),
    .ZN(_031_)
  );
  INV_X1 _449_ (
    .I(clk),
    .ZN(_032_)
  );
  INV_X1 _450_ (
    .I(clk),
    .ZN(_033_)
  );
  INV_X1 _451_ (
    .I(clk),
    .ZN(_034_)
  );
  INV_X1 _452_ (
    .I(clk),
    .ZN(_035_)
  );
  INV_X1 _453_ (
    .I(clk),
    .ZN(_036_)
  );
  INV_X1 _454_ (
    .I(clk),
    .ZN(_037_)
  );
  INV_X1 _455_ (
    .I(clk),
    .ZN(_038_)
  );
  INV_X1 _456_ (
    .I(clk),
    .ZN(_039_)
  );
  INV_X1 _457_ (
    .I(clk),
    .ZN(_040_)
  );
  INV_X1 _458_ (
    .I(clk),
    .ZN(_041_)
  );
  INV_X1 _459_ (
    .I(clk),
    .ZN(_042_)
  );
  INV_X1 _460_ (
    .I(clk),
    .ZN(_043_)
  );
  INV_X1 _461_ (
    .I(clk),
    .ZN(_044_)
  );
  INV_X1 _462_ (
    .I(clk),
    .ZN(_045_)
  );
  INV_X1 _463_ (
    .I(clk),
    .ZN(_046_)
  );
  INV_X1 _464_ (
    .I(clk),
    .ZN(_047_)
  );
  INV_X1 _465_ (
    .I(clk),
    .ZN(_048_)
  );
  INV_X1 _466_ (
    .I(clk),
    .ZN(_049_)
  );
  INV_X1 _467_ (
    .I(clk),
    .ZN(_050_)
  );
  INV_X1 _468_ (
    .I(clk),
    .ZN(_051_)
  );
  INV_X1 _469_ (
    .I(clk),
    .ZN(_052_)
  );
  INV_X1 _470_ (
    .I(clk),
    .ZN(_053_)
  );
  INV_X1 _471_ (
    .I(clk),
    .ZN(_054_)
  );
  INV_X1 _472_ (
    .I(clk),
    .ZN(_055_)
  );
  INV_X1 _473_ (
    .I(clk),
    .ZN(_056_)
  );
  INV_X1 _474_ (
    .I(clk),
    .ZN(_057_)
  );
  INV_X1 _475_ (
    .I(clk),
    .ZN(_058_)
  );
  INV_X1 _476_ (
    .I(clk),
    .ZN(_059_)
  );
  INV_X1 _477_ (
    .I(clk),
    .ZN(_060_)
  );
  INV_X1 _478_ (
    .I(clk),
    .ZN(_061_)
  );
  INV_X1 _479_ (
    .I(clk),
    .ZN(_062_)
  );
  INV_X1 _480_ (
    .I(clk),
    .ZN(_063_)
  );
  INV_X1 _481_ (
    .I(clk),
    .ZN(_064_)
  );
  INV_X1 _482_ (
    .I(clk),
    .ZN(_065_)
  );
  INV_X1 _483_ (
    .I(clk),
    .ZN(_066_)
  );
  INV_X1 _484_ (
    .I(clk),
    .ZN(_067_)
  );
  INV_X1 _485_ (
    .I(clk),
    .ZN(_068_)
  );
  INV_X1 _486_ (
    .I(clk),
    .ZN(_069_)
  );
  INV_X1 _487_ (
    .I(clk),
    .ZN(_070_)
  );
  INV_X1 _488_ (
    .I(clk),
    .ZN(_071_)
  );
  INV_X1 _489_ (
    .I(clk),
    .ZN(_072_)
  );
  INV_X1 _490_ (
    .I(clk),
    .ZN(_073_)
  );
  INV_X1 _491_ (
    .I(clk),
    .ZN(_074_)
  );
  INV_X1 _492_ (
    .I(clk),
    .ZN(_075_)
  );
  INV_X1 _493_ (
    .I(clk),
    .ZN(_076_)
  );
  INV_X1 _494_ (
    .I(clk),
    .ZN(_077_)
  );
  INV_X1 _495_ (
    .I(clk),
    .ZN(_078_)
  );
  INV_X1 _496_ (
    .I(clk),
    .ZN(_079_)
  );
  INV_X1 _497_ (
    .I(clk),
    .ZN(_080_)
  );
  INV_X1 _498_ (
    .I(clk),
    .ZN(_081_)
  );
  INV_X1 _499_ (
    .I(clk),
    .ZN(_082_)
  );
  INV_X1 _500_ (
    .I(clk),
    .ZN(_083_)
  );
  INV_X1 _501_ (
    .I(clk),
    .ZN(_084_)
  );
  INV_X1 _502_ (
    .I(clk),
    .ZN(_085_)
  );
  INV_X1 _503_ (
    .I(clk),
    .ZN(_086_)
  );
  INV_X1 _504_ (
    .I(clk),
    .ZN(_087_)
  );
  INV_X1 _505_ (
    .I(clk),
    .ZN(_088_)
  );
  INV_X1 _506_ (
    .I(clk),
    .ZN(_089_)
  );
  INV_X1 _507_ (
    .I(clk),
    .ZN(_090_)
  );
  INV_X1 _508_ (
    .I(clk),
    .ZN(_091_)
  );
  INV_X1 _509_ (
    .I(clk),
    .ZN(_092_)
  );
  INV_X1 _510_ (
    .I(clk),
    .ZN(_093_)
  );
  INV_X1 _511_ (
    .I(clk),
    .ZN(_094_)
  );
  INV_X1 _512_ (
    .I(clk),
    .ZN(_095_)
  );
  INV_X1 _513_ (
    .I(clk),
    .ZN(_096_)
  );
  INV_X1 _514_ (
    .I(clk),
    .ZN(_097_)
  );
  INV_X1 _515_ (
    .I(clk),
    .ZN(_098_)
  );
  INV_X1 _516_ (
    .I(clk),
    .ZN(_099_)
  );
  INV_X1 _517_ (
    .I(clk),
    .ZN(_100_)
  );
  INV_X1 _518_ (
    .I(clk),
    .ZN(_101_)
  );
  INV_X1 _519_ (
    .I(clk),
    .ZN(_102_)
  );
  INV_X1 _520_ (
    .I(clk),
    .ZN(_103_)
  );
  INV_X1 _521_ (
    .I(clk),
    .ZN(_104_)
  );
  INV_X1 _522_ (
    .I(clk),
    .ZN(_105_)
  );
  INV_X1 _523_ (
    .I(clk),
    .ZN(_106_)
  );
  INV_X1 _524_ (
    .I(clk),
    .ZN(_107_)
  );
  INV_X1 _525_ (
    .I(clk),
    .ZN(_108_)
  );
  INV_X1 _526_ (
    .I(clk),
    .ZN(_109_)
  );
  INV_X1 _527_ (
    .I(clk),
    .ZN(_110_)
  );
  INV_X1 _528_ (
    .I(clk),
    .ZN(_111_)
  );
  INV_X1 _529_ (
    .I(clk),
    .ZN(_112_)
  );
  INV_X1 _530_ (
    .I(clk),
    .ZN(_113_)
  );
  INV_X1 _531_ (
    .I(clk),
    .ZN(_114_)
  );
  INV_X1 _532_ (
    .I(clk),
    .ZN(_115_)
  );
  INV_X1 _533_ (
    .I(clk),
    .ZN(_116_)
  );
  INV_X1 _534_ (
    .I(clk),
    .ZN(_117_)
  );
  INV_X1 _535_ (
    .I(clk),
    .ZN(_118_)
  );
  INV_X1 _536_ (
    .I(clk),
    .ZN(_119_)
  );
  DFFRNQ_X1 _537_ (
    .CLK(_000_),
    .D(_120_),
    .Q(rbE[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _538_ (
    .CLK(_001_),
    .D(_121_),
    .Q(rbE[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _539_ (
    .CLK(_002_),
    .D(_122_),
    .Q(rbE[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _540_ (
    .CLK(_003_),
    .D(_123_),
    .Q(rbE[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _541_ (
    .CLK(_004_),
    .D(_124_),
    .Q(imme_d[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _542_ (
    .CLK(_005_),
    .D(_125_),
    .Q(imme_d[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _543_ (
    .CLK(_006_),
    .D(_126_),
    .Q(imme_d[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _544_ (
    .CLK(_007_),
    .D(_127_),
    .Q(imme_d[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _545_ (
    .CLK(_008_),
    .D(_128_),
    .Q(imme_d[4]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _546_ (
    .CLK(_009_),
    .D(_129_),
    .Q(imme_d[5]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _547_ (
    .CLK(_010_),
    .D(_130_),
    .Q(imme_d[6]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _548_ (
    .CLK(_011_),
    .D(_131_),
    .Q(imme_d[7]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _549_ (
    .CLK(_012_),
    .D(_132_),
    .Q(imme_d[8]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _550_ (
    .CLK(_013_),
    .D(_133_),
    .Q(imme_d[9]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _551_ (
    .CLK(_014_),
    .D(_134_),
    .Q(imme_d[10]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _552_ (
    .CLK(_015_),
    .D(_135_),
    .Q(imme_d[11]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _553_ (
    .CLK(_016_),
    .D(_136_),
    .Q(imme_d[12]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _554_ (
    .CLK(_017_),
    .D(_137_),
    .Q(imme_d[13]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _555_ (
    .CLK(_018_),
    .D(_138_),
    .Q(imme_d[14]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _556_ (
    .CLK(_019_),
    .D(_139_),
    .Q(imme_d[15]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _557_ (
    .CLK(_020_),
    .D(_140_),
    .Q(imme_d[16]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _558_ (
    .CLK(_021_),
    .D(_141_),
    .Q(imme_d[17]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _559_ (
    .CLK(_022_),
    .D(_142_),
    .Q(imme_d[18]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _560_ (
    .CLK(_023_),
    .D(_143_),
    .Q(imme_d[19]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _561_ (
    .CLK(_024_),
    .D(_144_),
    .Q(imme_d[20]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _562_ (
    .CLK(_025_),
    .D(_145_),
    .Q(imme_d[21]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _563_ (
    .CLK(_026_),
    .D(_146_),
    .Q(imme_d[22]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _564_ (
    .CLK(_027_),
    .D(_147_),
    .Q(imme_d[23]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _565_ (
    .CLK(_028_),
    .D(_148_),
    .Q(imme_d[24]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _566_ (
    .CLK(_029_),
    .D(_149_),
    .Q(imme_d[25]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _567_ (
    .CLK(_030_),
    .D(_150_),
    .Q(imme_d[26]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _568_ (
    .CLK(_031_),
    .D(_151_),
    .Q(imme_d[27]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _569_ (
    .CLK(_032_),
    .D(_152_),
    .Q(imme_d[28]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _570_ (
    .CLK(_033_),
    .D(_153_),
    .Q(imme_d[29]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _571_ (
    .CLK(_034_),
    .D(_154_),
    .Q(imme_d[30]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _572_ (
    .CLK(_035_),
    .D(_155_),
    .Q(imme_d[31]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _573_ (
    .CLK(_036_),
    .D(_156_),
    .Q(branch_target[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _574_ (
    .CLK(_037_),
    .D(_157_),
    .Q(branch_target[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _575_ (
    .CLK(_038_),
    .D(_158_),
    .Q(branch_target[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _576_ (
    .CLK(_039_),
    .D(_159_),
    .Q(branch_target[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _577_ (
    .CLK(_040_),
    .D(_160_),
    .Q(branch_target[4]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _578_ (
    .CLK(_041_),
    .D(_161_),
    .Q(branch_target[5]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _579_ (
    .CLK(_042_),
    .D(_162_),
    .Q(branch_target[6]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _580_ (
    .CLK(_043_),
    .D(_163_),
    .Q(branch_target[7]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _581_ (
    .CLK(_044_),
    .D(_164_),
    .Q(branch_target[8]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _582_ (
    .CLK(_045_),
    .D(_165_),
    .Q(branch_target[9]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _583_ (
    .CLK(_046_),
    .D(_166_),
    .Q(branch_target[10]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _584_ (
    .CLK(_047_),
    .D(_167_),
    .Q(branch_target[11]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _585_ (
    .CLK(_048_),
    .D(_168_),
    .Q(branch_target[12]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _586_ (
    .CLK(_049_),
    .D(_169_),
    .Q(branch_target[13]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _587_ (
    .CLK(_050_),
    .D(_170_),
    .Q(branch_target[14]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _588_ (
    .CLK(_051_),
    .D(_171_),
    .Q(branch_target[15]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _589_ (
    .CLK(_052_),
    .D(_172_),
    .Q(branch_target[16]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _590_ (
    .CLK(_053_),
    .D(_173_),
    .Q(branch_target[17]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _591_ (
    .CLK(_054_),
    .D(_174_),
    .Q(branch_target[18]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _592_ (
    .CLK(_055_),
    .D(_175_),
    .Q(branch_target[19]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _593_ (
    .CLK(_056_),
    .D(_176_),
    .Q(branch_target[20]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _594_ (
    .CLK(_057_),
    .D(_177_),
    .Q(branch_target[21]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _595_ (
    .CLK(_058_),
    .D(_178_),
    .Q(branch_target[22]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _596_ (
    .CLK(_059_),
    .D(_179_),
    .Q(branch_target[23]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _597_ (
    .CLK(_060_),
    .D(_180_),
    .Q(branch_target[24]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _598_ (
    .CLK(_061_),
    .D(_181_),
    .Q(branch_target[25]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _599_ (
    .CLK(_062_),
    .D(_182_),
    .Q(branch_target[26]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _600_ (
    .CLK(_063_),
    .D(_183_),
    .Q(branch_target[27]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _601_ (
    .CLK(_064_),
    .D(_184_),
    .Q(branch_target[28]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _602_ (
    .CLK(_065_),
    .D(_185_),
    .Q(branch_target[29]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _603_ (
    .CLK(_066_),
    .D(_186_),
    .Q(branch_target[30]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _604_ (
    .CLK(_067_),
    .D(_187_),
    .Q(branch_target[31]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _605_ (
    .CLK(_068_),
    .D(_188_),
    .Q(rd_d[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _606_ (
    .CLK(_069_),
    .D(_189_),
    .Q(rd_d[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _607_ (
    .CLK(_070_),
    .D(_190_),
    .Q(rd_d[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _608_ (
    .CLK(_071_),
    .D(_191_),
    .Q(rd_d[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _609_ (
    .CLK(_072_),
    .D(_192_),
    .Q(pc_d[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _610_ (
    .CLK(_073_),
    .D(_193_),
    .Q(pc_d[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _611_ (
    .CLK(_074_),
    .D(_194_),
    .Q(pc_d[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _612_ (
    .CLK(_075_),
    .D(_195_),
    .Q(pc_d[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _613_ (
    .CLK(_076_),
    .D(_196_),
    .Q(pc_d[4]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _614_ (
    .CLK(_077_),
    .D(_197_),
    .Q(pc_d[5]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _615_ (
    .CLK(_078_),
    .D(_198_),
    .Q(pc_d[6]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _616_ (
    .CLK(_079_),
    .D(_199_),
    .Q(pc_d[7]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _617_ (
    .CLK(_080_),
    .D(_200_),
    .Q(pc_d[8]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _618_ (
    .CLK(_081_),
    .D(_201_),
    .Q(pc_d[9]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _619_ (
    .CLK(_082_),
    .D(_202_),
    .Q(pc_d[10]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _620_ (
    .CLK(_083_),
    .D(_203_),
    .Q(pc_d[11]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _621_ (
    .CLK(_084_),
    .D(_204_),
    .Q(pc_d[12]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _622_ (
    .CLK(_085_),
    .D(_205_),
    .Q(pc_d[13]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _623_ (
    .CLK(_086_),
    .D(_206_),
    .Q(pc_d[14]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _624_ (
    .CLK(_087_),
    .D(_207_),
    .Q(pc_d[15]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _625_ (
    .CLK(_088_),
    .D(_208_),
    .Q(pc_d[16]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _626_ (
    .CLK(_089_),
    .D(_209_),
    .Q(pc_d[17]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _627_ (
    .CLK(_090_),
    .D(_210_),
    .Q(pc_d[18]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _628_ (
    .CLK(_091_),
    .D(_211_),
    .Q(pc_d[19]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _629_ (
    .CLK(_092_),
    .D(_212_),
    .Q(pc_d[20]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _630_ (
    .CLK(_093_),
    .D(_213_),
    .Q(pc_d[21]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _631_ (
    .CLK(_094_),
    .D(_214_),
    .Q(pc_d[22]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _632_ (
    .CLK(_095_),
    .D(_215_),
    .Q(pc_d[23]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _633_ (
    .CLK(_096_),
    .D(_216_),
    .Q(pc_d[24]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _634_ (
    .CLK(_097_),
    .D(_217_),
    .Q(pc_d[25]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _635_ (
    .CLK(_098_),
    .D(_218_),
    .Q(pc_d[26]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _636_ (
    .CLK(_099_),
    .D(_219_),
    .Q(pc_d[27]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _637_ (
    .CLK(_100_),
    .D(_220_),
    .Q(pc_d[28]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _638_ (
    .CLK(_101_),
    .D(_221_),
    .Q(pc_d[29]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _639_ (
    .CLK(_102_),
    .D(_222_),
    .Q(pc_d[30]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _640_ (
    .CLK(_103_),
    .D(_223_),
    .Q(pc_d[31]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _641_ (
    .CLK(_104_),
    .D(_224_),
    .Q(control_unit_d[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _642_ (
    .CLK(_105_),
    .D(_225_),
    .Q(control_unit_d[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _643_ (
    .CLK(_106_),
    .D(_226_),
    .Q(control_unit_d[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _644_ (
    .CLK(_107_),
    .D(_227_),
    .Q(control_unit_d[3]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _645_ (
    .CLK(_108_),
    .D(_228_),
    .Q(control_unit_d[4]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _646_ (
    .CLK(_109_),
    .D(_229_),
    .Q(is_imm),
    .RN(1'b1)
  );
  DFFRNQ_X1 _647_ (
    .CLK(_110_),
    .D(_230_),
    .Q(isRET_d),
    .RN(1'b1)
  );
  DFFRNQ_X1 _648_ (
    .CLK(_111_),
    .D(_231_),
    .Q(isSt_d),
    .RN(1'b1)
  );
  DFFRNQ_X1 _649_ (
    .CLK(_112_),
    .D(_232_),
    .Q(isLd_d),
    .RN(1'b1)
  );
  DFFRNQ_X1 _650_ (
    .CLK(_113_),
    .D(_233_),
    .Q(isWrite_d),
    .RN(1'b1)
  );
  DFFRNQ_X1 _651_ (
    .CLK(_114_),
    .D(_234_),
    .Q(isComp),
    .RN(1'b1)
  );
  DFFRNQ_X1 _652_ (
    .CLK(_115_),
    .D(_235_),
    .Q(iscall_d),
    .RN(1'b1)
  );
  DFFRNQ_X1 _653_ (
    .CLK(_116_),
    .D(_236_),
    .Q(raE[0]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _654_ (
    .CLK(_117_),
    .D(_237_),
    .Q(raE[1]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _655_ (
    .CLK(_118_),
    .D(_238_),
    .Q(raE[2]),
    .RN(1'b1)
  );
  DFFRNQ_X1 _656_ (
    .CLK(_119_),
    .D(_239_),
    .Q(raE[3]),
    .RN(1'b1)
  );
  mux_sh M (
    .mov1(sel0),
    .mov2(sel1),
    .mov_out(immedi),
    .mov_sel(instruction[17])
  );
  mux_sh Mh (
    .mov1({ instruction[15:0], 16'b0000000000000000 }),
    .mov2(32'b00000000000000000000000000000000),
    .mov_out(sel1),
    .mov_sel(instruction[16])
  );
  mux_sh Ml (
    .mov1({ instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15:0] }),
    .mov2({ instruction[15:0], 16'b0000000000000000 }),
    .mov_out(sel0),
    .mov_sel(instruction[16])
  );
  CarryLookAhead_adder add_BT (
    .A(exte_imm),
    .B(pc_f),
    .carry_in(1'b0),
    .sum(b_target)
  );
  mux_of mux_rs1_rd (
    .isR(isSt),
    .r1(instruction[17:14]),
    .r2(rd),
    .r_add(rA2)
  );
  mux_of mux_rs2_rt (
    .isR(isRET),
    .r1(instruction[21:18]),
    .r2(4'b1111),
    .r_add(rA1)
  );
  assign exte_imm = { instruction[26], instruction[26], instruction[26], instruction[26:0], 2'b00 };
  assign gnd = 1'b0;
  assign imm_forB = instruction[26:0];
  assign returnA = 4'b1111;
  assign rs1 = instruction[21:18];
  assign rs2 = instruction[17:14];
  assign wimme_defa = { instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15], instruction[15:0] };
  assign wimme_movh = { instruction[15:0], 16'b0000000000000000 };
  assign wimme_movu = { 16'b0000000000000000, instruction[15:0] };
  assign wimme_zero = 32'b00000000000000000000000000000000;
endmodule