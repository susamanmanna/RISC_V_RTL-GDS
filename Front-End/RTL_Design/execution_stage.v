`include "ALU32___bits.v"
`include"reg_comp.v" 
`include "adder32.v" 
module st_out (
   input stall , output wire st0 ,st1 ,st2 ,st3 
);
  wire stW0 ,stW1  ;
buf b (stW0 , stall) ;
buf bt (stW1 , stall) ;
buf b2 (st0 ,stW0 ) ;
buf b3 (st1 , stW0 ) ;
buf b4 (st2 , stW1) ;
buf b5 (st3 ,stW1) ;
endmodule
module ex_branch_units (

output wire [31:0]branchPC , // finaliziation of branch unit may taken here evaluated from branch(to go) and return (back)
input [31:0]branch_target , input [31:0] pc_d ,
input is_ret, 
input imm_is ,
input isComp , input [3:0] raE ,rbE ,
input [31:0]operandA ,operandB ,output reg [31:0] operandB_E ,
input [31:0]imm ,
output reg[31:0] correct_pc , output wire bEX , input bpID ,
input [4:0]operation_sel , input [3:0] rd_d , output reg not_tk ,
//output done ; 
input clk ,clr, 
 isSt_d ,isLd_d  ,isWrite_d , iscall_d ,
//output isCall ;
output reg [31:0]Alu_result_e ,pc_e , // decrement to 32 bits
//output [31:0] operand2_ex_st ;  
output reg isB_taken , stall , isB_posEX ,
output wire e , 
//output reg mu_dis ,
//output reg isRET_e , // where old adress remain 
output reg isSt_e ,isLd_e ,isWrite_e , is_callE ,
 output reg [3:0] rd_e ) ; // output wire is_skip 
//input is_B ,is_bgt ,is_Beq ;

wire is_B ,is_bgt ,is_Beq ,isA_EM , isB_EM ; 
wire [31:0] opEA , opEB ; wire WB ,WA ;
reg_com comp_opA (.val1(raE),.val2(rd_e),.isEq(isA_EM)); //
reg_com comp_opB (.val1(rbE),.val2(rd_e),.isEq(isB_EM)); //
assign WA = (isA_EM & stt & ~ not_tk) ;
assign WB = (isB_EM & stt & ~ not_tk) ; 
assign opEA = WA ? Alu_result_e : operandA ;
assign opEB = WB ? Alu_result_e : operandB ;
assign  is_B = (operation_sel[4] & ~operation_sel[3] & operation_sel [2] & ~operation_sel [1] & ~operation_sel[0]);
assign is_bgt =(operation_sel[4] & ~operation_sel[3] & ~operation_sel [2] & operation_sel [1] & operation_sel[0]);
assign is_Beq = (operation_sel[4] & ~operation_sel[3] & ~operation_sel [2] & operation_sel [1] & ~operation_sel[0]); 
//assign isB_taken = ( is_B | isbgt | is_Beq ) ;
//assign operand2_ex_st = operandB ; 
 wire is_branch ,stal ;
reg gt_flag ; 
reg eq_flag ; 
wire gt ,eq;  
wire gt_o ,eq_o; 
wire  w_less ,w_eq ; 
//wire wgt ; 
wire [31:0] Alu_r ; 
 wire gt_eq;
wire [31:0]val2; 
// actually wgt is not grater it not lesser 
//wire weq ;
//assign weq = ~ w_eq ;
//and A_grt  (wgt , w_less ,weq );// not 1 msb  not zeo 
wire nt_eql ;
//assign nt_eql = ~eq_o ;
//not u (nt_eql,eq_o) ;
wire b_ge ; 
and A_eq (eq,is_Beq,eq_o); 
//assign is_skip = (is_branch | is_ret_d) ; 
and A_gt(gt,is_bgt,gt_o); 
//and A_b(gt,wgt,nt_eql) ;
or Orr(gt_eq,gt,eq); 
or O_b(b_ge,gt_eq,is_B); 
or O_bcr(is_branch,iscall_d,b_ge) ;  

//assign branchPC = is_ret ? operandA : branch_target ;
assign val2 = imm_is ? imm : opEB  ; 

wire donet ; 
wire isB_w , f ;
wire [31:0] pc_add4 ;
wire [31:0] add4 = 32'h00000004 ; // can be directly
CarryLookAhead_adder add_B (.A(pc_d),.B(add4),.sum(pc_add4),.carry_out(),.carry_in(1'b0));
alu AU (.value1(opEA),.value2(val2),.oper_sel(operation_sel),.result(Alu_r),.clk(clk),.donex(donet),.w_g(w_less),.w_eq(w_eq),.delay_to( ),.ne(nt_eql)); 

always @(posedge clr ) begin // at very first call,beq, will give gt ,eq zero as before no compre
   // if(clr)
    gt_flag <=0  ;
    eq_flag <= 0 ;
isB_taken <= 1'b0 ;   

end
//reg nt_tk ;
reg b_pre ;

parameter start = 3'b000 ,decod = 3'b001 ,cont = 3'b011 ,lst = 3'b010 , en =3'b110 ; 
reg [2:0] state ;
always @(negedge clk)
begin 
  case(state)
  start :
  state <= decod ; 
  decod :
state <= cont ;
cont:
state <= lst ;
lst :
state<= en ;
en : state <= en ;
  default :
  state <= start ;

  endcase
end 
assign branchPC = is_ret ? operandA : branch_target ; 

always @(posedge clk ) begin
 stall <= ((~donet) & state[1] ) ;   //  alu(value1,value2,result,oper_sel,donex,clk,w_g,w_eq,delay_to,ne);
end
//reg l ; // extra reg , but should not 
wire stt = (state[1] & (~ state[0] )) ;
assign e = state[2] ;
wire xl = bEX^b_pre ;
wire ty = xl & state[2] ;
always @(posedge clk)begin
 
 ///bpIDP<= bpID ;
 // nt_tk <= ~ f ; // state 7 after it take 7 and that enabled during 1 and value 0 = & 0 = ~ 1
    if(isComp) begin
 gt_flag <= w_less ;
 eq_flag <= w_eq ; 
    end 
 if(~stall) begin
    isB_posEX <= ty  ;
 end
end
 
assign isB_w = isB_taken ; // can be avoided
assign gt_o = gt_flag ;
assign eq_o = eq_flag ;
assign bEX = ((is_branch | is_ret ) & state[1] ) ;
/*wire[1:0] staw , [3:0] stal_f ;
buf bo (.) ; */
wire stl , stl1 ,stl2 ,stl3 ;
wire stl_inv = ~stall ;
st_out sti (.stall(stl_inv),.st0(stl) , .st1(stl1) , .st2(stl2) ,.st3(stl3));
always @(negedge clk ) begin 
   
    if(stl) begin 

    isB_taken <= (bEX^b_pre)& state[2] ; 
    not_tk <= operation_sel[4] ; // i just keep it out of on1 if co
    b_pre <= bpID ; 
    end
end
    wire bw = ~ isB_w ;
always @(negedge clk ) begin 
   if(stl1 & bw)
   begin
    correct_pc <= bEX ? branchPC : pc_add4 ;
 Alu_result_e <= Alu_r ;
  operandB_E <= operandB ;   
   end
end

always @(negedge clk ) begin
   if(stl2 & bw) begin
      pc_e <= pc_d ; 
rd_e <= rd_d ; 
//isRET <= is_ret_d ; // where old adress remain 
 isSt_e <= isSt_d; 
   end
end
always @(negedge clk ) begin
   if(stl3 & bw)
   begin
      isLd_e <= isLd_d ; 
 isWrite_e <= isWrite_d ; 
 is_callE <= iscall_d ; 
   end
end
 
endmodule 
//alu(value1,value2,result,oper_sel,done,clk,w_g,w_eq)