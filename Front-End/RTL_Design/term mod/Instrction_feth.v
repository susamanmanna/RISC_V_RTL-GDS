  `ifndef Instrction_feth_V
`define Instrction_feth_V
`include "adder32.v"
module instruction_memory
( 
input [31:0] instrc_add_pc ,
output [31:0] instruction ,
input [7:0] wrt_ins , 
input Wrt_En , 
input [8:0] inst_add );
wire [8:0] add ; 
assign add = instrc_add_pc;
   reg [7:0] ins_b [511:0] ; 
    // 511 ta achhe 8:0
   // instruction logic access here 
  
  assign    instruction[7:0] = ins_b[add]; 
  assign   instruction[15:8] = ins_b[add+1] ; 
  assign   instruction[23:16] = ins_b[add+2] ; 
assign  instruction[31:24] = ins_b[add+3] ; 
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

always @(posedge clk or posedge clr ) begin 
    //count<=count+1 ;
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
   
    else if (count)
    begin
   if (~ isStall) 
    pc<= new_pc ;
    end
end
endmodule
module mux_if
( input [31:0]branchPC , newPC ,
    input is_B_taken,
    output [31:0] final_pc 
);
assign final_pc = is_B_taken ? branchPC : newPC ;
endmodule

module instrucion_fetch(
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
program_counter PC(.new_pc(new_pc) , .clk(clk) ,.pc(pc_w) ,.isStall(isStall),.clr(clr));
CarryLookAhead_adder PC_add (.A(pc_w),.B({gnd,gnd_28,high,gnd,gnd}),.sum(pc_incr),.carry_out( ),.carry_in(gnd));
  always @(posedge clr) 
    begin
        pc_f <= 0 ;
        instr_f <= 0 ;
    end
always @(negedge clk ) begin 
  
    if(~isStall) 
    begin
   pc_f<= pc_w ; 
instr_f <= inst ;
end
end
endmodule
`endif 