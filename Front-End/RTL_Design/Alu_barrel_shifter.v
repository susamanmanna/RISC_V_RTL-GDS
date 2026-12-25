 `ifndef Alu_barrel_shifter_V
`define Alu_barrel_shifter_V
`include "ALU32___bits.v"


module buff_barrelx(
  input [31:0] data_in,output wire [31:0] bf_O0 , bf_O1 , bf_O2 , bf_O3 , bf_O4 ,bf_O5 ,bf_O6 ,bf_O7 ,bf_O8 ,bf_O9 ,bf_O10 ,bf_O11,bf_O12, bf_O13 ,bf_O14 ,bf_O15 );
wire [31:0] bWr00 ,bWr01 , bWr10 ,bWr11 ,bWr12 ,bWr13, bWr20,bWr21,bWr22 ,bWr23, bWr24 ,bWr25 , bWr26 , bWr27  ;
  buffer b00 ( .A(data_in) , .y(bWr00));
    buffer b01 ( .A(data_in) , .y(bWr01));

  buffer b10 ( .A(bWr00) , .y(bWr10));
    buffer b11 ( .A(bWr00) , .y(bWr11));
  buffer b12 ( .A(bWr01) , .y(bWr12));
  buffer b13 ( .A(bWr01) , .y(bWr13));

buffer b20 ( .A(bWr10) , .y(bWr20));
buffer b21 ( .A(bWr10) , .y(bWr21));
buffer b22 ( .A(bWr11) , .y(bWr22));
buffer b23 ( .A(bWr11) , .y(bWr23));
buffer b24 ( .A(bWr12) , .y(bWr24));
buffer b25 ( .A(bWr12) , .y(bWr25));
buffer b26 ( .A(bWr13) , .y(bWr26));
buffer b27 ( .A(bWr13) , .y(bWr27));

buffer b30 ( .A(bWr20) , .y(bf_O0));
buffer b31 ( .A(bWr20) , .y(bf_O1));
buffer b32 ( .A(bWr21) , .y(bf_O2));
buffer b33 ( .A(bWr21) , .y(bf_O3));
buffer b34 ( .A(bWr22) , .y(bf_O4));
buffer b35 ( .A(bWr22) , .y(bf_O5));
buffer b36 ( .A(bWr23) , .y(bf_O6));
buffer b37 ( .A(bWr23) , .y(bf_O7));
buffer b38 ( .A(bWr24) , .y(bf_O8));
buffer b39 ( .A(bWr24) , .y(bf_O9));
buffer b310 ( .A(bWr25) , .y(bf_O10));
buffer b311 ( .A(bWr25) , .y(bf_O11));
buffer b312 ( .A(bWr26) , .y(bf_O12));
buffer b313 ( .A(bWr26) , .y(bf_O13));
buffer b314 ( .A(bWr27) , .y(bf_O14));
buffer b315 ( .A(bWr27) , .y(bf_O15));
endmodule

  module mux_2to_1_32(in0,in1,sel,out);
input[31:0] in0,in1;
input sel;
output[31:0] out;
assign out=(sel==1'b1) ?in1 :in0;
endmodule

module Mux_8_to1 (in0,in1,in2,in3,in4,in5,in6,in7, sel,y);
input [31:0] in0,in1,in2,in3,in4,in5,in6,in7;
input [2:0] sel;
  output [31:0] y;
 wire sw0 ; wire sW10 ,sW11 ; 
 wire swt ;
//buf b0 (sw0 ,sel[0]);
buf bA (sW10 , sel[0]) ;
buf bB (sW11 ,sel[0]) ;
buf bt (swt ,sel[1]) ;
wire [31:0] w1_0,w1_1,w1_2,w1_3;
wire [31:0] w2_0,w2_1;
mux_2to_1_32 l1 (.in0(in0),.in1(in1),.sel(sW10),.out(w1_0));    
  mux_2to_1_32    l2(.in0(in2),.in1(in3),.sel(sW10),.out(w1_1));
mux_2to_1_32 l3(.in0(in4),.in1(in5),.sel(sW11),.out(w1_2)); 
 mux_2to_1_32 l4(.in0(in6),.in1(in7),.sel(sW11),.out(w1_3)); 
 mux_2to_1_32 l5(.in0(w1_0),.in1(w1_1),.sel(swt),.out(w2_0)); 
  mux_2to_1_32 l6(.in0(w1_2),.in1(w1_3),.sel(swt),.out(w2_1)); 
   mux_2to_1_32 l7(.in0(w2_0),.in1(w2_1),.sel(sel[2]),.out(y));
endmodule
module Mux_32to_1 (in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31,sel,y);
input [31:0] in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31 ; 
input [4:0] sel ;
output [31:0] y; 
wire [31:0] w1,w2,w3,w4,w5,w6;
wire [2:0] Sw0 ,Sw1 ; wire  S ;
buf Ba (Sw0[0],sel[0]);
buf Ba1 (Sw0[1],sel[1]);
buf Ba2 (Sw0[2],sel[2]);
buf Bb (Sw1[0],sel[0]) ; 
buf Bb1 (Sw1[1],sel[1]);
buf Bb2 (Sw1[2],sel[2]);
buf bb (S,sel[3]) ;
Mux_8_to1 i1 (.in0(in0),.in1(in1),.in2(in2),.in3(in3),.in4(in4),.in5(in5),.in6(in6),.in7(in7),.sel(Sw0),.y(w1));
Mux_8_to1 i2 (.in0(in8),.in1(in9),.in2(in10),.in3(in11),.in4(in12),.in5(in13),.in6(in14),.in7(in15),.sel(Sw0),.y(w2));
Mux_8_to1 i3 (.in0(in16),.in1(in17),.in2(in18),.in3(in19),.in4(in20),.in5(in21),.in6(in22),.in7(in23),.sel(Sw1),.y(w3));
Mux_8_to1 i4 (.in0(in24),.in1(in25),.in2(in26),.in3(in27),.in4(in28),.in5(in29),.in6(in30),.in7(in31),.sel(Sw1),.y(w4));
mux_2to_1_32 i5(.in0(w1),.in1(w2),.sel(S),.out(w5));
mux_2to_1_32 i6 (.in0(w3),.in1(w4),.sel(S),.out(w6));
mux_2to_1_32 i7 (.in0(w5),.in1(w6),.sel(sel[4]),.out(y));
endmodule

module barrel_shifter(data_in,shift,dir,data_out);
input [31:0] data_in;
input [4:0]shift;
input dir;
output [31:0] data_out;
wire[31:0]L_shift0,L_shift1,L_shift2,L_shift3,L_shift4,L_shift5,L_shift6,L_shift7,L_shift8,L_shift9,L_shift10,L_shift11,L_shift12,L_shift13,L_shift14,L_shift15,L_shift16,L_shift17,L_shift18,L_shift19,L_shift20,L_shift21,L_shift22,L_shift23,L_shift24,L_shift25,L_shift26,L_shift27,L_shift28,L_shift29,L_shift30,L_shift31;
wire[31:0]right_shift0, right_shift1,right_shift2,right_shift3,right_shift4,right_shift5,right_shift6,right_shift7,right_shift8,right_shift9,right_shift10,right_shift11,right_shift12,right_shift13,right_shift14,right_shift15,right_shift16,right_shift17,right_shift18,right_shift19,right_shift20,right_shift21,right_shift22,right_shift23,right_shift24,right_shift25,right_shift26,right_shift27,right_shift28,right_shift29,right_shift30,right_shift31;
wire[31:0] left_side;
wire [31:0]right_side;
wire gnd;
assign gnd= 1'b0;
 wire [31:0] bf_O0 , bf_O1 , bf_O2 , bf_O3 , bf_O4 ,bf_O5 ,bf_O6 ,bf_O7 ,bf_O8 ,bf_O9 ,bf_O10 ,bf_O11,bf_O12, bf_O13 ,bf_O14 ,bf_O15 ;
buff_barrelx bg (.data_in(data_in), .bf_O0(bf_O0) , .bf_O1(bf_O1) , .bf_O2(bf_O2) , .bf_O3(bf_O3) , .bf_O4(bf_O4) , .bf_O5(bf_O5) , .bf_O6(bf_O6) ,.bf_O7(bf_O7) ,.bf_O8(bf_O8) ,.bf_O9(bf_O9) ,.bf_O10(bf_O10) , .bf_O11(bf_O11),.bf_O12(bf_O12), .bf_O13(bf_O13) ,.bf_O14(bf_O14) ,.bf_O15(bf_O15) );


assign right_shift0 = bf_O0 ;

assign right_shift1 = {1'b0,bf_O0[31:1] } ;

assign right_shift2 ={2'b0 ,bf_O0[31:2]} ;

assign right_shift3 = {3'b000,bf_O0[31:3]} ;

assign right_shift4 = {4'b0,bf_O1[31:4]};

assign right_shift5={5'b0,bf_O1[31:5]};

assign right_shift6 = {6'b0,bf_O1[31:6]} ;

assign right_shift7 = {7'b0,bf_O1[31:7]} ;

assign right_shift8 = {8'b0,bf_O2[31:8]};
// right 9 
assign right_shift9 = {9'b0,bf_O2[31:9]};
// right 10
assign right_shift10 = {10'b0,bf_O2[31:10]};
// right 011
assign right_shift11 = {11'b0,bf_O2[31:11]};

assign right_shift12 = {12'b0,bf_O3[31:12]};
assign right_shift13 = {13'b0,bf_O3[31:13]};
assign right_shift14 = {14'b0,bf_O3[31:14]};
assign right_shift15 = {15'b0,bf_O3[31:15]};
assign right_shift16 = {16'b0,bf_O4[31:16]};
assign right_shift17 = {17'b0,bf_O4[31:17]};
assign right_shift18 = {18'b0,bf_O4[31:18]};
assign right_shift19 = {19'b0,bf_O4[31:19]};
assign right_shift20 = {20'b0,bf_O5[31:20]};
assign right_shift21 = {21'b0,bf_O5[31:21]};
assign right_shift22 = {22'b0,bf_O5[31:22]};
assign right_shift23 = {23'b0,bf_O5[31:23]};
assign right_shift24 = {24'b0,bf_O6[31:24]};
assign right_shift25 = {25'b0,bf_O6[31:25]};

assign right_shift26 = {26'b0,bf_O6[31:26]};
assign right_shift27 = {27'b0,bf_O6[31:27]};
assign right_shift28 = {28'b0,bf_O7[31:28]};
assign right_shift29 = {29'b0,bf_O7[31:29]};
assign right_shift30 = {30'b0,bf_O7[31:30]};
assign right_shift31 = {31'b0,bf_O7[31]};
// Left 0
assign L_shift0 = bf_O8 ;

assign L_shift1 = {bf_O8[30:0],1'b0};

assign L_shift2 = {bf_O8[29:0],2'b0};
//LEft 3

assign L_shift3 = {bf_O8[28:0],3'b0};
// Left 4
assign L_shift4 = {bf_O9[27:0],4'b0};


//** Left 5
assign L_shift5 = {bf_O9[26:0],5'b0};


//** left 6
assign L_shift6 = {bf_O9[25:0],6'b0};

//** left 7
assign L_shift7 = {bf_O9[24:0],7'b0};

//** left 8
assign L_shift8 = {bf_O10[23:0],8'b0};
assign L_shift9 = {bf_O10[22:0],9'b0};
assign L_shift10 = {bf_O10[21:0],10'b0};
assign L_shift11 = {bf_O10[20:0],11'b0};
assign L_shift12 = {bf_O11[19:0],12'b0};
assign L_shift13 = {bf_O11[18:0],13'b0};
assign L_shift14 = {bf_O11[17:0],14'b0};
assign L_shift15 = {bf_O11[16:0],15'b0};
assign L_shift16 = {bf_O12[15:0],16'b0};
assign L_shift17 = {bf_O12[14:0],17'b0};
assign L_shift18 = {bf_O12[13:0],18'b0};
assign L_shift19 = {bf_O12[12:0],19'b0};
assign L_shift20 = {bf_O13[11:0],20'b0};
assign L_shift21 = {bf_O13[10:0],21'b0};
assign L_shift22 = {bf_O13[9:0],22'b0};
assign L_shift23 = {bf_O13[8:0], 23'b0};
assign L_shift24 = {bf_O14[7:0],24'b0};
assign L_shift25 = {bf_O14[6:0],25'b0};
assign L_shift26 = {bf_O14[5:0],26'b0};
assign L_shift27 = {bf_O14[4:0],27'b0};
assign L_shift28 = {bf_O15[3:0],28'b0};
assign L_shift29 = {bf_O15[2:0],29'b0};
assign L_shift30 = {bf_O15[1:0],30'b0};
assign L_shift31 = {bf_O15[0],31'b0};

wire [4:0]sm ;
  (right_shift2),.in3(right_shift3),.in4(right_shift4),.in5(right_shift5),.in6(right_shift6),.in7(right_shift_7),.sel(shift), .y(right_side));

buf Bam (sm[0],shift[0]);
buf Ba1_ (sm[1],shift[1]);
buf Ba2m (sm[2],shift[2]);
buf B1n (sm[3],shift[3]);
buf B_ (sm[4],shift[4]);
Mux_32to_1 j1 (.in0(L_shift0),.in1(L_shift1), .in2(L_shift2),.in3(L_shift3),.in4(L_shift4),.in5(L_shift5),.in6(L_shift6),.in7(L_shift7),.in8(L_shift8),.in9(L_shift9),.in10(L_shift10),.in11(L_shift11),.in12(L_shift12),.in13(L_shift13),.in14(L_shift14),.in15(L_shift15),.in16(L_shift16),.in17(L_shift17),.in18(L_shift18),.in19(L_shift19),.in20(L_shift20),.in21(L_shift21),.in22(L_shift22),.in23(L_shift23),.in24(L_shift24),.in25(L_shift25),.in26(L_shift26),.in27(L_shift27),.in28(L_shift28),.in29(L_shift29),.in30(L_shift30),.in31(L_shift31),.sel(sm),.y(left_side));
Mux_32to_1 j2 (.in0(right_shift0),.in1(right_shift1), .in2(right_shift2),.in3(right_shift3),.in4(right_shift4),.in5(right_shift5),.in6(right_shift6),.in7(right_shift7),.in8(right_shift8),.in9(right_shift9),.in10(right_shift10),.in11(right_shift11),.in12(right_shift12),.in13(right_shift13),.in14(right_shift14),.in15(right_shift15),.in16(right_shift16),.in17(right_shift17),.in18(right_shift18),.in19(right_shift19),.in20(right_shift20),.in21(right_shift21),.in22(right_shift22),.in23(right_shift23),.in24(right_shift24),.in25(right_shift25),.in26(right_shift26),.in27(right_shift27),.in28(right_shift28),.in29(right_shift29),.in30(right_shift30),.in31(right_shift31),.sel(sm),.y(right_side));
mux_2to_1_32 g4(.in0(right_side),.in1(left_side),.sel(dir),.out(data_out));
endmodule 
`endif 

