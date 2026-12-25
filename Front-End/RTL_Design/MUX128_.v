module mux_2to_1_8(in0,in1,sel,out);
input[7:0] in0,in1;
input sel;
output[7:0] out;
assign out=(sel==1'b1) ?in1 :in0;
endmodule

module Mux_8_1by8 (in0,in1,in2,in3,in4,in5,in6,in7, sel,y);
input [7:0] in0,in1,in2,in3,in4,in5,in6,in7;
input [2:0] sel;
  output [7:0] y;
 
wire [7:0] w1_0,w1_1,w1_2,w1_3;
wire [7:0] w2_0,w2_1;
mux_2to_1_8 l1 (.in0(in0),.in1(in1),.sel(sel[0]),.out(w1_0));    
  mux_2to_1_8    l2(.in0(in2),.in1(in3),.sel(sel[0]),.out(w1_1));
mux_2to_1_8 l3(.in0(in4),.in1(in5),.sel(sel[0]),.out(w1_2)); 
 mux_2to_1_8 l4(.in0(in6),.in1(in7),.sel(sel[0]),.out(w1_3)); 
 mux_2to_1_8 l5(.in0(w1_0),.in1(w1_1),.sel(sel[1]),.out(w2_0)); 
  mux_2to_1_8 l6(.in0(w1_2),.in1(w1_3),.sel(sel[1]),.out(w2_1)); 
   mux_2to_1_8 l7(.in0(w2_0),.in1(w2_1),.sel(sel[2]),.out(y));
endmodule
module Mux_32_1by8 (in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31,sel,y);
input [7:0] in0,in1, in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16,in17,in18,in19,in20,in21,in22,in23,in24,in25,in26,in27,in28,in29,in30,in31 ; 
input [4:0] sel ;
output [7:0] y; 
wire [7:0] w1,w2,w3,w4,w5,w6;
Mux_8_1by8 i1 (.in0(in0),.in1(in1),.in2(in2),.in3(in3),.in4(in4),.in5(in5),.in6(in6),.in7(in7),.sel(sel[2:0]),.y(w1));
Mux_8_1by8 i2 (.in0(in8),.in1(in9),.in2(in10),.in3(in11),.in4(in12),.in5(in13),.in6(in14),.in7(in15),.sel(sel[2:0]),.y(w2));
Mux_8_1by8 i3 (.in0(in16),.in1(in17),.in2(in18),.in3(in19),.in4(in20),.in5(in21),.in6(in22),.in7(in23),.sel(sel[2:0]),.y(w3));
Mux_8_1by8 i4 (.in0(in24),.in1(in25),.in2(in26),.in3(in27),.in4(in28),.in5(in29),.in6(in30),.in7(in31),.sel(sel[2:0]),.y(w4));
mux_2to_1_8 i5(.in0(w1),.in1(w2),.sel(sel[3]),.out(w5));
mux_2to_1_8 i6 (.in0(w3),.in1(w4),.sel(sel[3]),.out(w6));
mux_2to_1_8 i7 (.in0(w5),.in1(w6),.sel(sel[4]),.out(y));
endmodule
module mux128_8 (in0, in1, in2, in3, in4, in5, in6, in7,
     in8, in9, in10, in11, in12, in13, in14, in15,
     in16, in17, in18, in19, in20, in21, in22, in23,
     in24, in25, in26, in27, in28, in29, in30, in31,
     in32, in33, in34, in35, in36, in37, in38, in39,
     in40, in41, in42, in43, in44, in45, in46, in47,
     in48, in49, in50, in51, in52, in53, in54, in55,
     in56, in57, in58, in59, in60, in61, in62, in63,
     in64, in65, in66, in67, in68, in69, in70, in71,
     in72, in73, in74, in75, in76, in77, in78, in79,
     in80, in81, in82, in83, in84, in85, in86, in87,
     in88, in89, in90, in91, in92, in93, in94, in95,
     in96, in97, in98, in99, in100, in101, in102, in103,
     in104, in105, in106, in107, in108, in109, in110, in111,
     in112, in113, in114, in115, in116, in117, in118, in119,
     in120, in121, in122, in123, in124, in125, in126, in127,sel,out );
input [7:0] in0, in1, in2, in3, in4, in5, in6, in7,
     in8, in9, in10, in11, in12, in13, in14, in15,
     in16, in17, in18, in19, in20, in21, in22, in23,
     in24, in25, in26, in27, in28, in29, in30, in31,
     in32, in33, in34, in35, in36, in37, in38, in39,
     in40, in41, in42, in43, in44, in45, in46, in47,
     in48, in49, in50, in51, in52, in53, in54, in55,
     in56, in57, in58, in59, in60, in61, in62, in63,
     in64, in65, in66, in67, in68, in69, in70, in71,
     in72, in73, in74, in75, in76, in77, in78, in79,
     in80, in81, in82, in83, in84, in85, in86, in87,
     in88, in89, in90, in91, in92, in93, in94, in95,
     in96, in97, in98, in99, in100, in101, in102, in103,
     in104, in105, in106, in107, in108, in109, in110, in111,
     in112, in113, in114, in115, in116, in117, in118, in119,
     in120, in121, in122, in123, in124, in125, in126, in127;
input [6:0]sel ;
output wire [7:0] out ;
wire [7:0] w0 ,w1,w2 ,w3 ;
wire [7:0] Wz ,Wo ;
Mux_32_1by8 m1 (
    .in0(in0),   .in1(in1),   .in2(in2),   .in3(in3),
    .in4(in4),   .in5(in5),   .in6(in6),   .in7(in7),
    .in8(in8),   .in9(in9),   .in10(in10), .in11(in11),
    .in12(in12), .in13(in13), .in14(in14), .in15(in15),
    .in16(in16), .in17(in17), .in18(in18), .in19(in19),
    .in20(in20), .in21(in21), .in22(in22), .in23(in23),
    .in24(in24), .in25(in25), .in26(in26), .in27(in27),
    .in28(in28), .in29(in29), .in30(in30), .in31(in31),
.sel(sel[4:0]),.y(w0));

Mux_32_1by8 m2 (
    .in0(in32),  .in1(in33),  .in2(in34),  .in3(in35),
    .in4(in36),  .in5(in37),  .in6(in38),  .in7(in39),
    .in8(in40),  .in9(in41),  .in10(in42), .in11(in43),
    .in12(in44), .in13(in45), .in14(in46), .in15(in47),
    .in16(in48), .in17(in49), .in18(in50), .in19(in51),
    .in20(in52), .in21(in53), .in22(in54), .in23(in55),
    .in24(in56), .in25(in57), .in26(in58), .in27(in59),
    .in28(in60), .in29(in61), .in30(in62), .in31(in63) ,.sel(sel[4:0]),
.y(w1));

Mux_32_1by8 m3 (
    .in0(in64),  .in1(in65),  .in2(in66),  .in3(in67),
    .in4(in68),  .in5(in69),  .in6(in70),  .in7(in71),
    .in8(in72),  .in9(in73),  .in10(in74), .in11(in75),
    .in12(in76), .in13(in77), .in14(in78), .in15(in79),
    .in16(in80), .in17(in81), .in18(in82), .in19(in83),
    .in20(in84), .in21(in85), .in22(in86), .in23(in87),
    .in24(in88), .in25(in89), .in26(in90), .in27(in91),
    .in28(in92), .in29(in93), .in30(in94), .in31(in95) ,.sel(sel[4:0]),
.y(w2));

Mux_32_1by8 m4 (
    .in0(in96),   .in1(in97),   .in2(in98),   .in3(in99),
    .in4(in100),  .in5(in101),  .in6(in102),  .in7(in103),
    .in8(in104),  .in9(in105),  .in10(in106), .in11(in107),
    .in12(in108), .in13(in109), .in14(in110), .in15(in111),
    .in16(in112), .in17(in113), .in18(in114), .in19(in115),
    .in20(in116), .in21(in117), .in22(in118), .in23(in119),
    .in24(in120), .in25(in121), .in26(in122), .in27(in123),
    .in28(in124), .in29(in125), .in30(in126), .in31(in127) ,.sel(sel[4:0]) ,
.y(w3));

mux_2to_1_8 m20 (.in0(w0),.in1(w1),.sel(sel[5]),.out(Wz));
mux_2to_1_8  m21 (.in0(w2),.in1(w3),.sel(sel[5]),.out(Wo));
mux_2to_1_8 m (.in0(Wz),.in1(Wo),.sel(sel[6]),.out(out));
endmodule 
// 00 01 10 11 
// 00 10 


