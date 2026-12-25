 `ifndef operand_fetch_V
`define operand_fetch_V
`include "adder32.v" 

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
   
module operand_decode( input clk , isB_pos ,
input [31:0] instruction ,
input[31:0] pc_f ,  
output reg [31:0] imme_d , branch_target , input is_branch , ISstall ,
//output [31:0]operandA, operandB  ,
output reg [3:0] rd_d , output reg [31:0] pc_d ,
output reg [4:0] control_unit_d , //[31:27] ope
output reg is_imm ,isRET_d , // where old adress remain 
 isSt_d ,isLd_d  , isWrite_d , isComp , iscall_d , 
  output wire [3:0] rA1 , rA2 , output reg [3:0] raE, rbE ,  output is_bran_op); //  output wire [31:0] b_targetID , : it can be taken for taking calculated value of branchtarget
wire isRET ,isSt ;
wire [31:0] immedi , b_target;
wire [3:0] rA , rB ;// wire IScall ;
//wire isNop ,isReturn , isCompare ;
wire  [4:0] control_unit;
assign control_unit  = (is_branch | isB_pos) ? 5'b10001 : instruction[31:27]; // nop insertion // 

wire iscl = ( control_unit[4] & (~ control_unit[3]) & control_unit[2] & (~control_unit[1]) & control_unit[0]); 
wire bc = ((control_unit[4])) ;
//assign isWrite = ~(~(Iscall)&(bc)) ; 
//assign isRET = isReturn;
//assign is_imm = instruction[26];
wire gnd ;
assign gnd = 1'b0 ;
 wire c01 ;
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

 //assign rde = rd;
// assign exte_imm = (shift_imm[28],shift_imm[28],shift_imm[28],shift_imm ); 
 assign exte_imm = ({imm_forB[26],imm_forB[26],imm_forB[26],imm_forB,gnd,gnd});

//wire [17:0]imme_orRs2 ;
//assign imme_orRS2 = instruction[17:0] ; 
wire [31:0]wimme_defa ,wimme_movu,wimme_movh,wimme_zero;
assign wimme_defa = {{16{instruction[15]}},instruction[15:0]} ;
assign wimme_movu = {{16{gnd}},instruction[15:0]} ;
assign wimme_movh = {instruction[15:0],{16{gnd}}} ;
assign wimme_zero = { 32{gnd} };
mux_sh Ml (.mov1(wimme_defa) ,.mov2(wimme_movh),.mov_sel(instruction[16]),.mov_out(sel0));
mux_sh Mh (.mov1(wimme_movh) ,.mov2(wimme_zero),.mov_sel(instruction[16]),.mov_out(sel1));// dont know why .mov_sel(imme_orRs2[16]), don't work 
mux_sh M (.mov1(sel0) ,.mov2(sel1),.mov_sel(instruction[17]),.mov_out(immedi));
CarryLookAhead_adder add_BT (.A(exte_imm),.B(pc_f),.sum(b_target),.carry_out(),.carry_in(gnd));

mux_of mux_rs2_rt(.r1(rs1),.r2(returnA),.r_add(rA1),.isR(isRET));

mux_of mux_rs1_rd(.r1(rs2),.r2(rd),.r_add(rA2),.isR(isSt));
assign isRET =  (control_unit[4]& ~(control_unit[3])& control_unit[2] & control_unit[1] & ~(control_unit[0])) ;
assign  isSt =  ((control_unit[3])& control_unit[2] & control_unit[1] & control_unit[0]) ;
nand (c01,control_unit[0],control_unit[1]) ;
assign is_bran_op = ( control_unit[4] & ((~control_unit[2] &control_unit[1]) | (control_unit[2]& c01))) ; // till now total operation not over 22/23 , so control_unit[3] not = 1 , whole control_unit[4] =1
always @(negedge clk) begin 
  if(~ ISstall) begin
 isRET_d <=  isRET ;
 isSt_d <= isSt ;
 isComp  <= ( control_unit[4] & ~control_unit[3] & ~control_unit [2] & ~control_unit [1] & ~control_unit[0]);
 isLd_d <=((control_unit[3])& control_unit[2] & control_unit[1] & ~control_unit[0]); 
is_imm <= instruction[26]; 
isWrite_d <= (iscl | ~(bc)) ; // can be direct branch call // if  call or not other 
 //rA1 <= rA ;
 //rA2 <= rB;
 iscall_d <= iscl ;
 pc_d <= pc_f ;
 imme_d <= immedi ;
 branch_target <= b_target ;
 rd_d <=  instruction [25:22] ;
 control_unit_d <=  control_unit ;
 raE <= rA1 ;
 rbE <= rA2 ;
  end
end
//register_file R_Of (.r_addA(rA1) ,.r_addB(rA2) ,.operandA(operandA) ,.operandB(operandB) ) ;
endmodule 
`endif  
