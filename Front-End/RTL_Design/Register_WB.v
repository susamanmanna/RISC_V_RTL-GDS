 `ifndef register_WB_V
`define  register_WB_V
`include "adder32.v"
`include"Alu_barrel_shifter.v"
module mux16(
input [3:0]val1 ,val2 ,
input sel ,
output [3:0] val_out  );
assign val_out = sel ? val2 : val1 ;
endmodule
//module register_r(

module reg_WB(
input [31:0] pc_M, //save the next address , should use later 
input [31:0] ldResult ,// comes from memory
input [31:0] aluResul_M , // comes by alu 
input  isLd ,
output wrt_R , 
output wire [3:0] writ_add , 
output wire [31:0] write_val ,
//output wire [31:0] pc_add_4 ,
input [3:0] rd_M ,
input  isStall ,iscall ,
input write_M );// here clk not used
wire [3:0 ] returnA ;
assign returnA =4'b1111;// input 
wire [31:0] wa ,wb;
 wire [31:0] pc_add_4 ;
wire  gnd ; 
assign gnd = 1'b0;
wire [27:0] gnd_28 ;
assign gnd_28 = 28'h0;
wire hign ;
assign high = 1'b1 ;
//assign writ_add = rd_M ;
assign wrt_R = (write_M & ~(isStall)); // can be model diff
CarryLookAhead_adder PC_add (.A(pc_M),.B({gnd_28,gnd,high,gnd,gnd}),.sum(pc_add_4),.carry_out(),.carry_in(gnd));
mux_2to_1_32 M(.in0(aluResul_M),.in1(ldResult),.sel(isLd),.out(wa));
mux_2to_1_32 Mt(.in0(pc_add_4),.in1(32'h00000000),.sel(isLd),.out(wb));
 mux_2to_1_32 Mk(.in0(wa),.in1(wb),.sel(iscall),.out(write_val));
mux16 mn (.val1(rd_M),.val2(returnA),.sel(iscall),.val_out(writ_add)) ;
//register_r r(.clk(clk),.w_e(wrt_e),.wrt_add(writ_add),.wrt_val(write_val));
    endmodule //writ_add
    `endif 