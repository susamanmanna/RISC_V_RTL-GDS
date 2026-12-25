 `ifndef Alu32_bits_V
`define Alu32_bits_V
`include "multiplier32W32.v"
`include "Alu_divis32_withcla.v"
`include "Alu_and32.v"
`include "Alu_or32.v"
`include "Alu_xor32.v"
`include "Alu_barrel_shifter.v" 
`include "adder32.v"   
`include "sub32.v" 
`include "comaparator.v" 
`include "inverter.v"
`include "arithmetic_shft_R.v"
/*module mux_9_to1(ad_s,sb_s,mul_s,div_s,and_s,or_s,xr_s,rgt_s,lft_s,sel,outp) ;
input [63:0] ad_s,sb_s,mul_s,div_s,and_s,or_s,xr_s,rgt_s,lft_s ;
input [3:0] sel ;
output [63:0] outp ;

endmodule */

module buffer( input wire [31:0] A ,
output wire [31:0] y
);
   genvar t;
generate for (t=0;t<32;t=t+1)
    begin 
buf  (y[t],A[t]) ; // here i used div to generate  to evaluate ,but no divider will generate   
end 
endgenerate 
   // buf  (y[],A[]) ;
    
endmodule
module buffer10 (
  input wire [31:0] A, output wire [31:0] y0 ,output wire [31:0] y1 , output wire [31:0] y2 , output wire [31:0] y3 , output wire [31:0] y4 ,
output wire [31:0] y5 ,output wire [31:0] y6 ,output wire [31:0] y7 ,output wire [31:0] y8 , output wire [31:0] y9 
);
wire [31:0] w11,w12 ,w21,w22, w23 ,w24 , w31 ,w32 ;
//buffer b0 (.A(A),.y(w0)) ;
buffer b1 (.A(A),.y(w11)) ; 
buffer b2 (.A(A),.y(w12)) ;
buffer b3 (.A(w11),.y(w21)) ;
buffer b4 (.A(w11),.y(w22)) ;
buffer b5 (.A(w12),.y(w23)) ;
buffer b6 (.A(w12),.y(w24)) ;
buffer b7 (.A(w21),.y(y0)) ;
buffer b8 (.A(w21),.y(y1)) ;
buffer b9 (.A(w22),.y(y2)) ;
buffer b10 (.A(w22),.y(w31)) ;
buffer b11 (.A(w31),.y(y3)) ;
buffer b12(.A(w31),.y(y4)) ;
buffer b13 (.A(w23),.y(y5)) ;
buffer b14 (.A(w23),.y(y6)) ;
buffer b15 (.A(w24),.y(w32)) ;
buffer b16 (.A(w32),.y(y7)) ;
buffer b17 (.A(w32),.y(y8)) ;
buffer b18 (.A(w24),.y(y9)) ;
endmodule
module mux_2to_1(in0,in1,sel,out);
input[31:0] in0,in1;
input sel;
output[31:0] out;
assign out=(sel==1'b1) ?in1 :in0;
endmodule

module mux_16to_1_64 (in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,sel,y);
input [31:0]in0,in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15;
input [3:0] sel ;
output [31:0] y ;
wire [31:0] w1_0,w1_1,w1_2,w1_3,w1_4,w1_5,w1_6,w1_7;
wire [31:0] w2_0,w2_1,w2_2,w2_3 ;
wire [31:0]w3_0 ,w3_1 ;
mux_2to_1 l1 (.in0(in0),.in1(in1),.sel(sel[0]),.out(w1_0)); 
  mux_2to_1    l2(.in0(in2),.in1(in3),.sel(sel[0]),.out(w1_1));
mux_2to_1 l3(.in0(in4),.in1(in5),.sel(sel[0]),.out(w1_2));  
mux_2to_1 l4(.in0(in6),.in1(in7),.sel(sel[0]),.out(w1_3)); 
mux_2to_1 r1(.in0(in8),.in1(in9),.sel(sel[0]),.out(w1_4)); 
mux_2to_1 r2(.in0(in10),.in1(in11),.sel(sel[0]),.out(w1_5)); 
mux_2to_1 r3(.in0(in12),.in1(in13),.sel(sel[0]),.out(w1_6)); 
mux_2to_1 r4(.in0(in14),.in1(in7),.sel(sel[0]),.out(w1_7)); 

 mux_2to_1 l5(.in0(w1_0),.in1(w1_1),.sel(sel[1]),.out(w2_0)); 
 mux_2to_1 l6(.in0(w1_2),.in1(w1_3),.sel(sel[1]),.out(w2_1));
 mux_2to_1 r5(.in0(w1_4),.in1(w1_5),.sel(sel[1]),.out(w2_2));  
 mux_2to_1 r6(.in0(w1_6),.in1(w1_7),.sel(sel[1]),.out(w2_3)); 
 
  mux_2to_1 l7(.in0(w2_0),.in1(w2_1),.sel(sel[2]),.out(w3_0));
  mux_2to_1 r7(.in0(w2_2),.in1(w2_3),.sel(sel[2]),.out(w3_1)); 

  mux_2to_1 l(.in0(w3_0),.in1(w3_1),.sel(sel[3]),.out(y)); 
endmodule

module alu(value1,value2,result,oper_sel,donex,clk,w_g,w_eq,delay_to,ne); //(val1,val2,oper_sel,result,start,clk,done);
input [31:0] value1 ,value2 ;
input[4:0] oper_sel ; 
input clk; // start 
 output wire donex ;
 output wire delay_to ;
output wire [31:0]result ;
// output t ;
wire carr_i ,gnd;
assign carr_i = 1'b0 ;
assign gnd = 1'b0 ;
wire clk2 ;
assign clk2=  ~clk ;
// wire w_long ;
//output reg eq_flag ,gt_flag ;
output wire w_g,w_eq , ne ;
wire w_l ;
wire w_start ,w_done ;
wire w_overhed ;
wire ti ;
 wire [5:0] w_si ;
wire [31:0] w_ad,w_su,w_mul_l,w_muluh ,w_div,w_remain ,w_an,w_or,w_xo,w_s,w_asr,w_inv;
assign w_g =( (~ w_l) & ne);//2,3 ,4,5 0010 0011 0100 0101 001 010
//assign w_long= (~(oper_sel[4]) & ~(oper_sel[3]) & ((oper_sel[2]) ^ (oper_sel[1]))); //0100 0010 0101 0011 4 2 5 3 
//assign w_long = (w_f & oper_sel[1]);
wire [31:0] add_in ,sub_in ,mul_in ,div_in , bar_in ,art_in , and_in ,or_in ,xr_in ;
wire [31:0]add_in2 ,sub_in2 ,mul_in2 ,div_in2 , bar_in2 ,art_in2 , and_in2 ,or_in2 ,xr_in2 , inv_in2 ;
buffer10 b10 (.A(value1), .y0(add_in), .y1(div_in),.y2(bar_in),.y3(),.y4(xr_in),.y5(sub_in),.y6(mul_in),.y7(and_in),.y8(or_in),.y9(art_in)) ;
buffer10 b102(.A(value2), .y0(add_in2), .y1(div_in2),.y2(bar_in2),.y3(inv_in2),.y4(xr_in2),.y5(sub_in2),.y6(mul_in2),.y7(and_in2),.y8(or_in2),.y9(art_in2)) ;

CarryLookAhead_adder Addr (.A(add_in),.B(add_in2),.sum(w_ad[31:0]),.carry_out(w_overhead),.carry_in(carr_i));
subtractor subb (.val1(sub_in),.val2(sub_in2),.result({w_l,w_su}));
multipler multi (.clk(clk),.clk2(clk2),.start(w_start),.comp( ),.by_mul(mul_in2),.mul_to(mul_in),.resul({w_muluh,w_mul_l}),.mul_holy(  ),.sti(w_si),.ti(ti));
divider div (.clk(clk),.clk2(clk2),.start(w_start),.done(w_done),.div_to(div_in),.div_by(div_in2),.dv_remainder(w_remain),.dv_quotient(w_div));
And32 and3 (.a(and_in),.b(and_in2),.c(w_an));
or32 orr (.a(or_in),.b(or_in2),.c(w_or));
xor32 xr (.a(xr_in),.b(xr_in2),.c(w_xo));
barrel_shifter Bshift (.data_in(bar_in),.shift(bar_in2[4:0]),.dir(oper_sel[0]),.data_out(w_s));//
comarator_eq comp (.val(w_xo),.isEq(w_eq),.nteq(ne)); // nt needed 
arithmetic_shft Ar(.data_in(art_in),.shift(art_in2[4:0]),.shift_res(w_asr));
inv32 inver(.a(inv_in2),.y(w_inv)) ;
mux_16to_1_64 mux16_1 (.in0(w_ad),.in1(w_su),.in2(w_mul_l),.in3(w_muluh),.in4(w_div),.in5(w_remain),.in6(w_an),.in7(w_or),.in8(w_inv),.in9(w_xo),.in10(value2),.in11(w_s),.in12(w_s),.in13(w_asr),.in14(w_ad),.in15(w_ad),.sel(oper_sel[3:0]),.y(result));
//
wire st_comp ;
wire st_comp_mu ;
wire high ;  
wire muld = ((~oper_sel[4])&(~oper_sel[3])& (~oper_sel[2]) & oper_sel[1]) ; 
wire divd = ((~oper_sel[4])& (~oper_sel[3])&(oper_sel[2])& (~oper_sel[1])) ; 
assign delay_to = (muld | divd ) ;
assign high = 1'b1;
//assign delay_to = w_long ;
assign st_comp_mu = (w_si[5] & ti) ; 
//assign t = ti;
assign st_comp = muld ? st_comp_mu : w_done ; 
assign donex = delay_to ? st_comp : high ;
assign w_start = delay_to ? high : gnd ; // to save powers 
/*always @(posedge clk ) begin
  donex <= w_long ? w_done : high ;
end */
endmodule 
`endif 
