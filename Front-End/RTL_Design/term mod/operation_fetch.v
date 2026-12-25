 `ifndef operand_fetch_V
`define operand_fetch_V
`include "adder32.v" 
/*module register_file(
input [3:0] r_addA ,r_addB ,
output [31:0] operandA ,operandB ) ;
reg [31:0] reg_file [15:0];
assign operandA = reg_file[r_addA]  ;
assign operandB = reg_file[r_addB]  ;
 endmodule */
module mux_of(r1,r2,r_add,isR);
input [3:0] r1 , r2 ;
output [3:0] r_add ;
input isR ;
assign r_add = isR ? r2 : r1 ;
endmodule 
   module mux_sh (mov1 ,mov2,mov_sel,mov_out);
   input [31:0] mov1 ,mov2 ;
   input mov_sel ;
   output [31:0] mov_out ;
   assign mov_out = mov_sel ? mov2 : mov1 ; 
   endmodule
   
module operand_fetch(
input [31:0] instruction ,
input[31:0] pc_val ,
output [31:0] immed , brach_target ,
//output [31:0]operandA, operandB  ,
output [3:0] rde ,
output [4:0] control_unit_o , //[31:27] ope
output is_imm ,isRET , // where old adress remain 
 isSt ,isLd  ,isWrite , isComp ,
  output wire[3:0] rA1 , rA2 

);
//wire isNop ,isReturn , isCompare ;
wire  [4:0] control_unit;
assign control_unit  = instruction[31:27];
assign control_unit_o = control_unit ;
//assign isNop =  (control_unit[4]& ~(control_unit[3])& ~(control_unit[2]) & ~(control_unit[1]) & (control_unit[0])) ;
assign isRET =  (control_unit[4]& ~(control_unit[3])& control_unit[2] & control_unit[1] & ~(control_unit[0])) ;
assign isSt =  ((control_unit[3])& control_unit[2] & control_unit[1] & control_unit[0]) ;
assign isComp  = ( control_unit[4] & ~control_unit[3] & ~control_unit [2] & ~control_unit [1] & ~control_unit[0]);
assign isLd =((control_unit[3])& control_unit[2] & control_unit[1] & ~control_unit[0]);
//wire Bge =(control_unit[4] &(~control_unit[3])&(~ control_unit[2]) & control_unit[1] ) ; 
wire Iscall = ( control_unit[4] & (~ control_unit[3]) & control_unit[2] & (~control_unit[1]) & control_unit[1]);
wire bc = ((control_unit[4])) ;
assign isWrite = ~(~(Iscall)&(bc)) ; 
//assign isRET = isReturn;
assign is_imm = instruction[26];
wire gnd ;
assign gnd = 1'b0 ;
 
 //assign isComp = isCompare ;

wire [3:0] returnA;
assign returnA = 4'b1111 ; 
wire[31:0] sel0 ,sel1 ;
  wire [26:0]imm_forB ;
 assign imm_forB = instruction[26:0] ;
 /*wire [28:0] shift_imm ;
 assign shift_imm = (imm , gnd ,gnd ); */
 wire [31:0] exte_imm ; 
 wire [3:0] rs1,rs2 ,rd ;
 assign rs1 = instruction[21:18] ;
 assign rs2 = instruction[17:14] ;
 assign rd = instruction [25:22] ;

 assign rde = rd;
// assign exte_imm = (shift_imm[28],shift_imm[28],shift_imm[28],shift_imm ); 
 assign exte_imm = ({imm_forB[26],imm_forB[26],imm_forB[26],imm_forB,gnd,gnd});

wire [17:0]imme_orRs2 ;
assign imme_orRS2 = instruction[17:0] ; 
wire [31:0]wimme_defa ,wimme_movu,wimme_movh,wimme_zero;
assign wimme_defa = {{16{instruction[15]}},instruction[15:0]} ;
assign wimme_movu = {{16{gnd}},imme_orRs2[15:0]} ;
assign wimme_movh = {imme_orRs2[15:0],{16{gnd}}} ;
assign wimme_zero = { 32{gnd} };
mux_sh Ml (.mov1(wimme_defa) ,.mov2(wimme_movh),.mov_sel(instruction[16]),.mov_out(sel0));
mux_sh Mh (.mov1(wimme_movh) ,.mov2(wimme_zero),.mov_sel(imme_orRs2[16]),.mov_out(sel1));// dont know why .mov_sel(imme_orRs2[16]), don't work 
mux_sh M (.mov1(sel0) ,.mov2(sel1),.mov_sel(instruction[17]),.mov_out(immed));
CarryLookAhead_adder add_BT (.A(exte_imm),.B(pc_val),.sum(brach_target),.carry_out(),.carry_in(gnd));

mux_of mux_rs2_rt(.r1(rs1),.r2(returnA),.r_add(rA1),.isR(isRET));

mux_of mux_rs1_rd(.r1(rs2),.r2(rd),.r_add(rA2),.isR(isSt));
//register_file R_Of (.r_addA(rA1) ,.r_addB(rA2) ,.operandA(operandA) ,.operandB(operandB) ) ;
endmodule 
`endif  