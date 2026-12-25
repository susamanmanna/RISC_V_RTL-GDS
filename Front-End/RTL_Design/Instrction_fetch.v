  `ifndef Instrction_fetch_V
`define Instrction_fetch_V
`include "adder32.v"
`include "MUX128_.v"


  

module instruction_memory
( 
input [31:0] instrc_add_pc ,
output wire [31:0] instruction ,
input [7:0] wrt_ins , 
input Wrt_En , 
input [8:0] inst_add );
wire [8:0] add ; 
assign add = instrc_add_pc;
   reg [7:0] ins_b [511:0] ; // for 
    // 511 ta achhe 8:0 
   // instruction logic access here 
 wire [127:0] [7:0] op1 , op2 , op3 , op4 ;
//integer p ;
  genvar t ;
  generate
    for (t=0;t<512 ;t= t+4)
    begin :
    gen_assign 
localparam integer IDx = t/4 ;
assign op1[IDx] = ins_b [t];
assign op2[IDx] = ins_b[t+1] ;
assign op3 [IDx] = ins_b[t+2];
assign op4[IDx] = ins_b[t+3];
    end
  endgenerate
 // wire [7:0] icheck ;
  mux128_8 m1 (
    .in0(op1[0]),   .in1(op1[1]),   .in2(op1[2]),   .in3(op1[3]),
    .in4(op1[4]),   .in5(op1[5]),   .in6(op1[6]),   .in7(op1[7]),
    .in8(op1[8]),   .in9(op1[9]),   .in10(op1[10]), .in11(op1[11]),
    .in12(op1[12]), .in13(op1[13]), .in14(op1[14]), .in15(op1[15]),
    .in16(op1[16]), .in17(op1[17]), .in18(op1[18]), .in19(op1[19]),
    .in20(op1[20]), .in21(op1[21]), .in22(op1[22]), .in23(op1[23]),
    .in24(op1[24]), .in25(op1[25]), .in26(op1[26]), .in27(op1[27]),
    .in28(op1[28]), .in29(op1[29]), .in30(op1[30]), .in31(op1[31]),
    .in32(op1[32]), .in33(op1[33]), .in34(op1[34]), .in35(op1[35]),
    .in36(op1[36]), .in37(op1[37]), .in38(op1[38]), .in39(op1[39]),
    .in40(op1[40]), .in41(op1[41]), .in42(op1[42]), .in43(op1[43]),
    .in44(op1[44]), .in45(op1[45]), .in46(op1[46]), .in47(op1[47]),
    .in48(op1[48]), .in49(op1[49]), .in50(op1[50]), .in51(op1[51]),
    .in52(op1[52]), .in53(op1[53]), .in54(op1[54]), .in55(op1[55]),
    .in56(op1[56]), .in57(op1[57]), .in58(op1[58]), .in59(op1[59]),
    .in60(op1[60]), .in61(op1[61]), .in62(op1[62]), .in63(op1[63]),
    .in64(op1[64]), .in65(op1[65]), .in66(op1[66]), .in67(op1[67]),
    .in68(op1[68]), .in69(op1[69]), .in70(op1[70]), .in71(op1[71]),
    .in72(op1[72]), .in73(op1[73]), .in74(op1[74]), .in75(op1[75]),
    .in76(op1[76]), .in77(op1[77]), .in78(op1[78]), .in79(op1[79]),
    .in80(op1[80]), .in81(op1[81]), .in82(op1[82]), .in83(op1[83]),
    .in84(op1[84]), .in85(op1[85]), .in86(op1[86]), .in87(op1[87]),
    .in88(op1[88]), .in89(op1[89]), .in90(op1[90]), .in91(op1[91]),
    .in92(op1[92]), .in93(op1[93]), .in94(op1[94]), .in95(op1[95]),
    .in96(op1[96]), .in97(op1[97]), .in98(op1[98]), .in99(op1[99]),
    .in100(op1[100]), .in101(op1[101]), .in102(op1[102]), .in103(op1[103]),
    .in104(op1[104]), .in105(op1[105]), .in106(op1[106]), .in107(op1[107]),
    .in108(op1[108]), .in109(op1[109]), .in110(op1[110]), .in111(op1[111]),
    .in112(op1[112]), .in113(op1[113]), .in114(op1[114]), .in115(op1[115]),
    .in116(op1[116]), .in117(op1[117]), .in118(op1[118]), .in119(op1[119]),
    .in120(op1[120]), .in121(op1[121]), .in122(op1[122]), .in123(op1[123]),
    .in124(op1[124]), .in125(op1[125]), .in126(op1[126]), .in127(op1[127]) , .sel(instrc_add_pc[8:2]) , .out(instruction[7:0])
);

mux128_8 m2 (
    .in0(op2[0]),   .in1(op2[1]),   .in2(op2[2]),   .in3(op2[3]),
    .in4(op2[4]),   .in5(op2[5]),   .in6(op2[6]),   .in7(op2[7]),
    .in8(op2[8]),   .in9(op2[9]),   .in10(op2[10]), .in11(op2[11]),
    .in12(op2[12]), .in13(op2[13]), .in14(op2[14]), .in15(op2[15]),
    .in16(op2[16]), .in17(op2[17]), .in18(op2[18]), .in19(op2[19]),
    .in20(op2[20]), .in21(op2[21]), .in22(op2[22]), .in23(op2[23]),
    .in24(op2[24]), .in25(op2[25]), .in26(op2[26]), .in27(op2[27]),
    .in28(op2[28]), .in29(op2[29]), .in30(op2[30]), .in31(op2[31]),
    .in32(op2[32]), .in33(op2[33]), .in34(op2[34]), .in35(op2[35]),
    .in36(op2[36]), .in37(op2[37]), .in38(op2[38]), .in39(op2[39]),
    .in40(op2[40]), .in41(op2[41]), .in42(op2[42]), .in43(op2[43]),
    .in44(op2[44]), .in45(op2[45]), .in46(op2[46]), .in47(op2[47]),
    .in48(op2[48]), .in49(op2[49]), .in50(op2[50]), .in51(op2[51]),
    .in52(op2[52]), .in53(op2[53]), .in54(op2[54]), .in55(op2[55]),
    .in56(op2[56]), .in57(op2[57]), .in58(op2[58]), .in59(op2[59]),
    .in60(op2[60]), .in61(op2[61]), .in62(op2[62]), .in63(op2[63]),
    .in64(op2[64]), .in65(op2[65]), .in66(op2[66]), .in67(op2[67]),
    .in68(op2[68]), .in69(op2[69]), .in70(op2[70]), .in71(op2[71]),
    .in72(op2[72]), .in73(op2[73]), .in74(op2[74]), .in75(op2[75]),
    .in76(op2[76]), .in77(op2[77]), .in78(op2[78]), .in79(op2[79]),
    .in80(op2[80]), .in81(op2[81]), .in82(op2[82]), .in83(op2[83]),
    .in84(op2[84]), .in85(op2[85]), .in86(op2[86]), .in87(op2[87]),
    .in88(op2[88]), .in89(op2[89]), .in90(op2[90]), .in91(op2[91]),
    .in92(op2[92]), .in93(op2[93]), .in94(op2[94]), .in95(op2[95]),
    .in96(op2[96]), .in97(op2[97]), .in98(op2[98]), .in99(op2[99]),
    .in100(op2[100]), .in101(op2[101]), .in102(op2[102]), .in103(op2[103]),
    .in104(op2[104]), .in105(op2[105]), .in106(op2[106]), .in107(op2[107]),
    .in108(op2[108]), .in109(op2[109]), .in110(op2[110]), .in111(op2[111]),
    .in112(op2[112]), .in113(op2[113]), .in114(op2[114]), .in115(op2[115]),
    .in116(op2[116]), .in117(op2[117]), .in118(op2[118]), .in119(op2[119]),
    .in120(op2[120]), .in121(op2[121]), .in122(op2[122]), .in123(op2[123]),
    .in124(op2[124]), .in125(op2[125]), .in126(op2[126]), .in127(op2[127]) ,
    .sel(instrc_add_pc[8:2]) , .out(instruction[15:8])
);

mux128_8 m3 (
    .in0(op3[0]),   .in1(op3[1]),   .in2(op3[2]),   .in3(op3[3]),.in4(op3[4]),   .in5(op3[5]),   .in6(op3[6]),   .in7(op3[7]),.in8(op3[8]),   .in9(op3[9]),   .in10(op3[10]), .in11(op3[11]),
    .in12(op3[12]), .in13(op3[13]), .in14(op3[14]), .in15(op3[15]),
    .in16(op3[16]), .in17(op3[17]), .in18(op3[18]), .in19(op3[19]),
    .in20(op3[20]), .in21(op3[21]), .in22(op3[22]), .in23(op3[23]),
    .in24(op3[24]), .in25(op3[25]), .in26(op3[26]), .in27(op3[27]),
    .in28(op3[28]), .in29(op3[29]), .in30(op3[30]), .in31(op3[31]),
    .in32(op3[32]), .in33(op3[33]), .in34(op3[34]), .in35(op3[35]),
    .in36(op3[36]), .in37(op3[37]), .in38(op3[38]), .in39(op3[39]),
    .in40(op3[40]), .in41(op3[41]), .in42(op3[42]), .in43(op3[43]),
    .in44(op3[44]), .in45(op3[45]), .in46(op3[46]), .in47(op3[47]),
    .in48(op3[48]), .in49(op3[49]), .in50(op3[50]), .in51(op3[51]),
    .in52(op3[52]), .in53(op3[53]), .in54(op3[54]), .in55(op3[55]),
    .in56(op3[56]), .in57(op3[57]), .in58(op3[58]), .in59(op3[59]),
    .in60(op3[60]), .in61(op3[61]), .in62(op3[62]), .in63(op3[63]),
    .in64(op3[64]), .in65(op3[65]), .in66(op3[66]), .in67(op3[67]),
    .in68(op3[68]), .in69(op3[69]), .in70(op3[70]), .in71(op3[71]),
    .in72(op3[72]), .in73(op3[73]), .in74(op3[74]), .in75(op3[75]),
    .in76(op3[76]), .in77(op3[77]), .in78(op3[78]), .in79(op3[79]),
    .in80(op3[80]), .in81(op3[81]), .in82(op3[82]), .in83(op3[83]),
    .in84(op3[84]), .in85(op3[85]), .in86(op3[86]), .in87(op3[87]),
    .in88(op3[88]), .in89(op3[89]), .in90(op3[90]), .in91(op3[91]),
    .in92(op3[92]), .in93(op3[93]), .in94(op3[94]), .in95(op3[95]),
    .in96(op3[96]), .in97(op3[97]), .in98(op3[98]), .in99(op3[99]),
    .in100(op3[100]), .in101(op3[101]), .in102(op3[102]), .in103(op3[103]),
    .in104(op3[104]), .in105(op3[105]), .in106(op3[106]), .in107(op3[107]),
    .in108(op3[108]), .in109(op3[109]), .in110(op3[110]), .in111(op3[111]),
    .in112(op3[112]), .in113(op3[113]), .in114(op3[114]), .in115(op3[115]),
    .in116(op3[116]), .in117(op3[117]), .in118(op3[118]), .in119(op3[119]),
    .in120(op3[120]), .in121(op3[121]), .in122(op3[122]), .in123(op3[123]),
    .in124(op3[124]), .in125(op3[125]), .in126(op3[126]), .in127(op3[127]) ,.sel(instrc_add_pc[8:2]) , .out (instruction[23:16])
);
wire \m ;
mux128_8 m4 (
    .in0(op4[0]),   .in1(op4[1]),   .in2(op4[2]),   .in3(op4[3]),
    .in4(op4[4]),   .in5(op4[5]),   .in6(op4[6]),   .in7(op4[7]),
    .in8(op4[8]),   .in9(op4[9]),   .in10(op4[10]), .in11(op4[11]),
    .in12(op4[12]), .in13(op4[13]), .in14(op4[14]), .in15(op4[15]),
    .in16(op4[16]), .in17(op4[17]), .in18(op4[18]), .in19(op4[19]),
    .in20(op4[20]), .in21(op4[21]), .in22(op4[22]), .in23(op4[23]),
    .in24(op4[24]), .in25(op4[25]), .in26(op4[26]), .in27(op4[27]),
    .in28(op4[28]), .in29(op4[29]), .in30(op4[30]), .in31(op4[31]),
    .in32(op4[32]), .in33(op4[33]), .in34(op4[34]), .in35(op4[35]),
    .in36(op4[36]), .in37(op4[37]), .in38(op4[38]), .in39(op4[39]),
    .in40(op4[40]), .in41(op4[41]), .in42(op4[42]), .in43(op4[43]),
    .in44(op4[44]), .in45(op4[45]), .in46(op4[46]), .in47(op4[47]),
    .in48(op4[48]), .in49(op4[49]), .in50(op4[50]), .in51(op4[51]),
    .in52(op4[52]), .in53(op4[53]), .in54(op4[54]), .in55(op4[55]),
    .in56(op4[56]), .in57(op4[57]), .in58(op4[58]), .in59(op4[59]),
    .in60(op4[60]), .in61(op4[61]), .in62(op4[62]), .in63(op4[63]),
    .in64(op4[64]), .in65(op4[65]), .in66(op4[66]), .in67(op4[67]),
    .in68(op4[68]), .in69(op4[69]), .in70(op4[70]), .in71(op4[71]),
    .in72(op4[72]), .in73(op4[73]), .in74(op4[74]), .in75(op4[75]),
    .in76(op4[76]), .in77(op4[77]), .in78(op4[78]), .in79(op4[79]),
    .in80(op4[80]), .in81(op4[81]), .in82(op4[82]), .in83(op4[83]),
    .in84(op4[84]), .in85(op4[85]), .in86(op4[86]), .in87(op4[87]),
    .in88(op4[88]), .in89(op4[89]), .in90(op4[90]), .in91(op4[91]),
    .in92(op4[92]), .in93(op4[93]), .in94(op4[94]), .in95(op4[95]),
    .in96(op4[96]), .in97(op4[97]), .in98(op4[98]), .in99(op4[99]),
    .in100(op4[100]), .in101(op4[101]), .in102(op4[102]), .in103(op4[103]),
    .in104(op4[104]), .in105(op4[105]), .in106(op4[106]), .in107(op4[107]),
    .in108(op4[108]), .in109(op4[109]), .in110(op4[110]), .in111(op4[111]),
    .in112(op4[112]), .in113(op4[113]), .in114(op4[114]), .in115(op4[115]),
    .in116(op4[116]), .in117(op4[117]), .in118(op4[118]), .in119(op4[119]),
    .in120(op4[120]), .in121(op4[121]), .in122(op4[122]), .in123(op4[123]),
    .in124(op4[124]), .in125(op4[125]), .in126(op4[126]), .in127(op4[127]) , .sel(instrc_add_pc[8:2]) , .out(instruction[31:24])
 );
//   assign    instruction[7:0] = ins_b[add]; 
//   assign   instruction[15:8] = ins_b[add+1] ; 
//  assign   instruction[23:16] = ins_b[add+2] ; 
// assign  instruction[31:24] = ins_b[add+3] ; 
always @(*) begin 
    if(Wrt_En) begin 
    ins_b[inst_add] <= wrt_ins ; 
    end
end
endmodule
module program_counter(
   input [31:0] new_pc, input clr ,
    input clk , input isStall ,
    output reg [31:0] pc 
);
reg count ;
wire pc_upd ;
assign pc_upd = count && ~isStall ;
always @(posedge clk ) begin //  or posedge clr
    //count<=count+1 ;ins_b
    if(clr) 
   begin
 pc<=32'h00000000 ;
 count<= 0 ;
   end 
    else if(~count)
   begin
    pc<= new_pc ;
count<= 1 ;
   end
   // else if (pc_upd)
   else if (~isStall)
    begin
    pc<= new_pc ;
    end 
end
/*
 else if(~count)
   begin
    pc<= new_pc ;
count<= 1 ;
   end
   // else if (pc_upd)
   else if (~isStall)
    begin
    pc<= new_pc ;
    end 
     else if (count)
    begin
   if (~ isStall) 
    pc<= new_pc ;
    end */
endmodule
module mux_if
( input [31:0]branchPC , newPC ,
    input is_B_taken,
    output [31:0] final_pc 
);
assign final_pc = is_B_taken ? branchPC : newPC ;
endmodule

module instruction_fetch(
input isb ,clk , isStall , Wrt_E ,
input [31:0] branchPC,
output reg [31:0]instr_f ,input clr  ,input [7:0] wrt_ins  ,input [8:0] inst_add ,output reg [31:0] pc_f,input pred_f,input [31:0] pc_ex ) ;
wire [31:0] inst; 
wire [31:0]pc_w ;
wire[31:0] pc_incr ;
wire [31:0]pc_pred,new_pc ;
wire  gnd ;
wire [27:0] gnd_28 ;
wire hign ;
//wire [31:0]stall_upd ;

assign gnd_28 = 28'h0000000 ;
assign gnd = 1'b0;
assign high =1'b1;
//assign stall_upd = isStall
 instruction_memory IM (.instrc_add_pc(pc_w) ,.instruction(inst) , .wrt_ins(wrt_ins) ,.Wrt_En(Wrt_E),.inst_add(inst_add)
);//input Wrt_En 
mux_if Mux ( .branchPC(branchPC), .newPC(pc_incr), .is_B_taken(isb) , .final_pc(pc_pred) ) ; 
mux_if Mux2 ( .branchPC(pc_ex), .newPC(pc_pred), .is_B_taken(pred_f) , .final_pc(new_pc) ) ; 
program_counter PC (.new_pc(new_pc) , .clk(clk) ,.pc(pc_w) ,.isStall(isStall),.clr(clr));
CarryLookAhead_adder PC_add (.A(pc_w),.B({gnd,gnd_28,high,gnd,gnd}),.sum(pc_incr),.carry_out( ),.carry_in(gnd));
 /* always @(posedge clr) 
    begin 
        pc_f <= 0 ; 
        instr_f <= 0 ;
    end */
   // assign pc_f = pc_w ;
always @(negedge clk ) begin 
  if(clr)
  instr_f <= 0 ;
   else if(~isStall) 
    begin
  pc_f<= pc_w ; 
instr_f <= inst ;
end
end
endmodule
`endif 

