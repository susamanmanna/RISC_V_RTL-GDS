 `ifndef register_V
`define register_V
`include "Alu_barrel_shifter.v"
module regfs ( input clk ,wr_r ,  input [31:0] wrt_val ,
output wire [31:0] regf ) ;
//output reg [31:0] regf ) ;
reg [31:0] reg_r ;
 always @(posedge clk ) begin 
    if(wr_r) 
    reg_r <= wrt_val ;   
 end 
assign regf = reg_r;
endmodule
module decoder16 (
    input  wire [3:0] a,
    output wire [15:0] y
);

assign y[0]  =  ~a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[1]  = ~a[3] & ~a[2] & ~a[1] &  a[0];
assign y[2]  =  ~a[3] & ~a[2] &  a[1] & ~a[0];
assign y[3]  =  ~a[3] & ~a[2] &  a[1] &  a[0];
assign y[4]  =  ~a[3] &  a[2] & ~a[1] & ~a[0];
assign y[5]  =  ~a[3] &  a[2] & ~a[1] &  a[0];
assign y[6]  =  ~a[3] &  a[2] &  a[1] & ~a[0];
assign y[7]  =  ~a[3] &  a[2] &  a[1] &  a[0];

assign y[8]  =  a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[9]  =   a[3] & ~a[2] & ~a[1] &  a[0];
assign y[10] =   a[3] & ~a[2] &  a[1] & ~a[0];
assign y[11] =   a[3] & ~a[2] &  a[1] &  a[0];
assign y[12] =   a[3] &  a[2] & ~a[1] & ~a[0];
assign y[13] =   a[3] &  a[2] & ~a[1] &  a[0];
assign y[14] =  a[3] &  a[2] &  a[1] & ~a[0];
assign y[15] =  a[3] &  a[2] &  a[1] &  a[0];



endmodule
module Mux_16to_1 (in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,sel,y);
input [31:0] in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15 ; 
input [3:0] sel ;
output [31:0] y; 
wire [31:0] w1,w2 ;
wire [2:0] Sw0 ,Sw1 ; wire  S ;
buf Ba (Sw0[0],sel[0]);
buf Ba1 (Sw0[1],sel[1]);
buf Ba2 (Sw0[2],sel[2]);

buf bb (S,sel[3]) ;
Mux_8_to1 i1 (.in0(in0),.in1(in1),.in2(in2),.in3(in3),.in4(in4),.in5(in5),.in6(in6),.in7(in7),.sel(sel[2:0]),.y(w1));
Mux_8_to1 i2 (.in0(in8),.in1(in9),.in2(in10),.in3(in11),.in4(in12),.in5(in13),.in6(in14),.in7(in15),.sel(sel[2:0]),.y(w2));
mux_2to_1_32 i7 (.in0(w1),.in1(w2),.sel(sel[3]),.out(y));
endmodule

module register_pro2 ( input clk ,wr_r , stall,input [3:0] wrt_add ,r_addA ,r_addB , input [31:0] wrt_val ,output wire  [31:0] operandA ,operandB );
 reg [31:0] regf [15:0] ;
wire [3:0] ret_add = 4'b1111 ;
wire [15:0] dw ;
decoder16 d_16 (.a(wrt_add) , .y(dw));
wire [15:0] w_b = {16{wr_r}} ;
wire [15:0] wrt_en = dw & w_b ;
 wire [31:0]  rd_d0, rd_d1, rd_d2, rd_d3,
rd_d4, rd_d5, rd_d6, rd_d7,
rd_d8, rd_d9, rd_d10, rd_d11,
rd_d12, rd_d13, rd_d14, rd_d15 ;
regfs r1 (.clk(clk) , .wr_r(wrt_en[0]) , .wrt_val(wrt_val) , .regf(rd_d0)) ;

regfs r2 (.clk(clk) , .wr_r(wrt_en[1]) , .wrt_val(wrt_val) , .regf(rd_d1)) ;
regfs r3 (.clk(clk) , .wr_r(wrt_en[2]) , .wrt_val(wrt_val) , .regf(rd_d2)) ;
regfs r4 (.clk(clk) , .wr_r(wrt_en[3]) , .wrt_val(wrt_val) , .regf(rd_d3)) ;
regfs r5 (.clk(clk) , .wr_r(wrt_en[4]) , .wrt_val(wrt_val) , .regf(rd_d4)) ;
regfs r6 (.clk(clk) , .wr_r(wrt_en[5]) , .wrt_val(wrt_val) , .regf(rd_d5)) ;
regfs r7 (.clk(clk) , .wr_r(wrt_en[6]) , .wrt_val(wrt_val) , .regf(rd_d6)) ;
regfs r8 (.clk(clk) , .wr_r(wrt_en[7]) , .wrt_val(wrt_val) , .regf(rd_d7)) ;
regfs r9 (.clk(clk) , .wr_r(wrt_en[8]) , .wrt_val(wrt_val) , .regf(rd_d8)) ;
regfs r10 (.clk(clk) , .wr_r(wrt_en[9]) , .wrt_val(wrt_val) , .regf(rd_d9)) ;
regfs r11 (.clk(clk) , .wr_r(wrt_en[10]) , .wrt_val(wrt_val) , .regf(rd_d10)) ;
regfs r12 (.clk(clk) , .wr_r(wrt_en[11]) , .wrt_val(wrt_val) , .regf(rd_d11)) ;
regfs r13 (.clk(clk) , .wr_r(wrt_en[12]) , .wrt_val(wrt_val) , .regf(rd_d12)) ;
regfs r14 (.clk(clk) , .wr_r(wrt_en[13]) , .wrt_val(wrt_val) , .regf(rd_d13)) ;
regfs r15 (.clk(clk) , .wr_r(wrt_en[14]) , .wrt_val(wrt_val) , .regf(rd_d14)) ;
regfs r16 (.clk(clk) , .wr_r(wrt_en[15]) , .wrt_val(wrt_val) , .regf(rd_d15)) ;

Mux_16to_1 M16A (
.in0(rd_d0),.in1(rd_d1),.in2(rd_d2),.in3(rd_d3),
    .in4(rd_d4),.in5(rd_d5),.in6(rd_d6),
    .in7(rd_d7),.in8(rd_d8), .in9(rd_d9),.in10(rd_d10),
    .in11(rd_d11),.in12(rd_d12), .in13(rd_d13),.in14(rd_d14),.in15(rd_d15),
   .sel(r_addA) ,.y(operandA));

   Mux_16to_1 M16B (
.in0(rd_d0),.in1(rd_d1),.in2(rd_d2),.in3(rd_d3),
    .in4(rd_d4),.in5(rd_d5),.in6(rd_d6),
    .in7(rd_d7),.in8(rd_d8), .in9(rd_d9),.in10(rd_d10),
    .in11(rd_d11),.in12(rd_d12), .in13(rd_d13),.in14(rd_d14),.in15(rd_d15),
   .sel(r_addB) ,.y(operandB));


 /*always @(posedge clk ) begin
    if(iscall_E)
    regf [ret_add]<= pc_add_4 ;   // mul op
 end */
 //always @(negedge clk ) begin // can be done into posedge 
  //  if(~stall) begin
    
 //end 
 //end
endmodule   



module register_pro ( input clk ,wr_r , stall,input [3:0] wrt_add ,r_addA ,r_addB , input [31:0] wrt_val ,output wire  [31:0] operandA ,operandB );
 reg [31:0] regf [15:0] ;
wire [3:0] ret_add = 4'b1111 ;
 always @(posedge clk ) begin 
    if(wr_r) 
    regf [wrt_add]<= wrt_val ;   
 end 
 //always @(posedge clk ) begin
  //  if(iscall_E)
//regf [ret_add]<= pc_add_4 ;   // mul op
//  end 
 //always @(negedge clk ) begin // can be done into posedge 
  //  if(~stall) begin
    assign operandA = regf [r_addA]  ; 
 assign operandB = regf [r_addB]  ; 
 //end 
 //end
endmodule   
`endif 

