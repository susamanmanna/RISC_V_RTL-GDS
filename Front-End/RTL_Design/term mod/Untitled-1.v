`include "adder32.v"
module instruction_memory
 
 (
input [31:0] instrc_add_pc ,
output [31:0] instruction ,
reg [7:0] ins_b [512:0] 
);
   // instruction logic access here 
endmodule
module program_counter(
   input [31:0] new_pc,
    input clk ,
    output reg [31:0] pc 
);
always @(negedge clk ) begin
    pc<= new_pc ;
end
endmodule
module mux_if
( input [31:0]branchPC , newPC ;
    input is_B_taken;
    output [31:0] final_pc
);
endmodule
module instrucion_fetch(
input isb ,clk ,
input [31:0] branchPC,
output [31:0]instr  ) ;
wire [31:0]pc_w ;
wire[31:0] pc_incr ;
wire [31:0]new_pc ;
wire  gnd ;
assign gnd = 1'b0;
wire hign ;
assign high =1'b1;
 instruction_memory IM (.instrc_add_pc(pc_w) .instruction(instr) );
mux_if Mux
( .branchPC(branchPC) , .newPC(pc_incr) ,
     .is_B_taken(ins_b) , .final_pc(new_pc)

);

program_counter PC(.new_pc(new_pc) , .clk(clk) ,.pc(pc_w) );
CarryLookAhead_adder PC_add (.A(pc_w),.B({(29{gnd}),high,gnd,gnd}),.sum(pc_incr),.carry_out( ),.carry_in(gnd));
endmodule