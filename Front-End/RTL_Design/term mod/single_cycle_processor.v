 `ifndef singlecycleprocessor_V
`define singlecycleprocessor_V
`include"Instrction_fetch.v"
`include"operation_decode.v"
`include"execution_stage.v"
`include"memory_access.v"
`include"Register_WB.v"
`include"register.v"
`include"reg_comp.v" 
`include"b_predictor.v"
//`endif 



module singlecycleprocessor(input clk , input [7:0] wrt_ins , input wrt_En ,input [8:0] inst_add , output [31:0] value,
input clr);
wire stall , isimm , isret , isst_d ,isld_d ,iswrite_d ,wrt_ena , isC,isb,iscall_d ,isT_e,iLd_e  ,iW_e,iC_e , iW_M,iLd_M, isCll_M , isA_MR , isB_MR , e , ntk,isbranch,bp,tr_p,isF, isbe,h,isbPos;//Wrt_E
wire [31:0] branchpc , pcF , imm , instruc , branchT , opeA , opeB , aluRe , ldR ,write_val,pc_D,pc_E, op2_e ,al_M, pcM , opAE, opBE ,true_PC;
wire [3:0] rd_d ,wrt_add ,rAA, rAB, rd_E,rdM ,raE ,rbE ;
wire [4:0]oper ;
reg [31:0] operand_forA , operand_forB ;
wire[8:0] predPC ;
wire gtw = 20'h00000;
wire [31:0] Pc_pred = {gtw,3'b000,predPC} ;

instrucion_fetch IF (
 .isb(isbe) ,.clk(clk) , .isStall(stall) , //input Wrt_En 
 .branchPC(Pc_pred), .clr(clr) ,
.instr_f(instruc) , .wrt_ins(wrt_ins) , .Wrt_E(wrt_En) , .inst_add(inst_add) ,.pc_f(pcF),.pred_f( isF),.pc_ex(true_PC) ) ;
// clr can be used for other reg also
operand_decode OD (.instruction(instruc) , .pc_f(pcF) , .imme_d(imm) , .branch_target(branchT) , .control_unit_d(oper) , .clk(clk) , .is_branch(isF) ,//[31:27] ope
 .is_imm(isimm) ,.isRET_d(isret) , // where old adress remain 
.isSt_d(isst_d) ,.isLd_d(isld_d)  ,.ISstall(stall) ,.isWrite_d(iswrite_d) , .rd_d(rd_d) , .rA1(rAA) , .rA2(rAB) ,.isComp(isC) , .pc_d(pc_D) , .iscall_d(iscall_d) , .raE(raE) , .rbE(rbE),.is_bran_op(isb) ,.isB_pos(isbPos));

ex_branch_units EX(
 .branchPC(branchpc) ,// finaliziation of branch unit may taken here evaluated from branch(to go) and return (back)
 .branch_target(branchT) , .pc_d(pc_D) ,
 .is_ret(isret),
 .imm_is(isimm) ,
 .isB_taken(isF ) ,//it x already become
 .isSt_d(isst_d) ,.isLd_d(isld_d), .isWrite_d(iswrite_d),.iscall_d(iscall_d),
 .imm(imm) ,
 .operation_sel(oper) ,
 .operandA(opAE) ,.operandB(opBE) , .Alu_result_e(aluRe) , .pc_e(pc_E) ,
// output done ;//
.isComp(isC) ,
 .clk(clk),.correct_pc(true_PC) ,  .bEX(tr_p) ,.bpID(isbe) 
//output isCall ;
,  .operandB_E(op2_e) , // decrement to 32 bits
//output [31:0] operand2_ex_st ;
 .stall(stall) ,.clr(clr),.rd_d(rd_d), .isSt_e(isT_e),.isLd_e(iLd_e),.isWrite_e(iW_e),.is_callE(iC_e),.rd_e(rd_E) , .raE(raE) , .rbE(rbE) , .e(e), .not_tk(ntk) , .isB_posEX(isbPos)) ;

memory_access MA ( 
 .operand2(op2_e) ,
.aluResult_e(aluRe) , .pc_E(pc_E) , .is_write_e(iW_e) , .is_write_M(iW_M), .isLdM(iLd_M) , .is_Call_M (iscll_M),
 .isLd_e(iLd_e) , .isSt_e(isT_e) , .clk(clk) , .stall(stall) ,.ld_result(ldR) ,.isCall_E(iC_e) ,.rd_e(rd_E),.alu_result_M(al_M),.pc_M(pcM),.rd_M(rdM)) ;

reg_WB WB (
 .pc_M(pcM ) , //save the next address , should use later 
.ldResult(ldR) ,// comes from memory 
 .aluResul_M(al_M) , // comes by alu 
 .iscall(iscll_M) , .isLd(iLd_M) ,
.rd_M(rdM) ,
 .isStall(stall) ,
 .write_M(iW_M) , .wrt_R(wrt_ena) ,
 .writ_add(wrt_add) ,
 .write_val(write_val) );  

 register_pro Re (.clk(clk) , .wr_r(wrt_ena), .wrt_add(wrt_add) , .stall(stall) , .r_addA(rAA) , .r_addB(rAB) , .wrt_val(write_val) , .operandA(opeA) , .operandB(opeB) );
 
 branch_prediction  bred( .pc_in(pcF[8:0]) ,.branchPC(branchpc[8:0]) ,
.clk(clk) ,.br_ins(isb) , .btkEX(tr_p) , .clr(clr) , .pred_PC(predPC) , .b_pred(bp),.h(h),.pc_inEx(pc_D[8:0]) );

reg_com comp_opeA (.val1(rAA),.val2(rd_E),.isEq(isA_MR)); //
reg_com comp_opeB (.val1(rAB),.val2(rd_E),.isEq(isB_MR)); //
wire wa = (isA_MR & e & ~ ntk) ;
wire wb = (isB_MR & e &  ~ ntk) ;
//reg bpID ;
always @(negedge clk ) begin
  if (~stall) begin
  operand_forA <= wa ? aluRe : opeA ; 
  operand_forB <= wb ? aluRe : opeB ; 
end
end
assign opAE =  operand_forA ;
assign opBE =  operand_forB ;

assign isbe = bp & e ; // dont need e i think


endmodule
`endif 
/*
instrucion_fetch IM (
input .isb(iscall) ,.clk(clk) , .isStall(stall) , 
input [31:0] .branchPC(branchpc),
output [31:0].instr(instruc)) ;

operand_fetch OF (
input [31:0] .instruction(instruc) ,
input[31:0] .pc_val(pcval) ,
output [31:0] .immed(imm) , .brach_target(branchT) ,
output [31:0].operandA(opeA), .operandB(opeB)  ,
output [4:0] .control_unit(oper) , //[31:27] ope
output .is_imm(isimm) ,.isRET(isret) , // where old adress remain 
 .isSt(isst) ,.isLd(isld)  , .isWrite(iswrite) ,output [3:0] .rde(rd) 
);

ex_branch_units E(
output [31:0] .branchPC(branchpc) ;// finaliziation of branch unit may taken here evaluated from branch(to go) and return (back)
input [31:0] .branch_target(branchT) ;
input .is_ret(isret);
input .imm_is(isimm) ; 
 output .isB_taken(iscall) ;
input [31:0].operandA(opeA) ,.operandB(opeB) ;
input [31:0] .imm(imm) ;
input [4:0].operation_sel(oper) ;
// output done ;
input .clk(clk);
//output isCall ;
output [31:0] .Alu_result(AluR) ; // decrement to 32 bits
//output [31:0] operand2_ex_st ;
output wire .stall(stall) ) ;

memory_access MA ();
input[31:0] .operand2(opeB) ;
input [31:0] .aluResult(AluR) ;
input .isLd(isld) , .isSt(isst) , .clk(clk) , .isStall(isstall) ;
output reg [31:0] .ld_result(ldR) ;

reg_WB WB (
input [31:0] .pc(pcval) ; //save the next address , should use later 
input [31:0] .ldResult(ldR) ;// comes from memory
input [31:0] .aluResul(AluR) ; // comes by alu 
input .iscall(iscall) , .isLd(isld) ;
input [3:0] .rd(rd) ;
input  .isStall(stall) ;
input .write_E(iswrite) , .clk(clk) );
*/