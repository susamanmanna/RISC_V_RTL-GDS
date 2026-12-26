`include "Alu_barrel_shifter.v"
module arithmetic_shft ( input [31:0] data_in,
    input [4:0] shift ,
    output [31:0] shift_res 
);
wire[31:0]right_shift0, right_shift1,right_shift2,right_shift3,right_shift4,right_shift5,right_shift6,right_shift_7,right_shift8,right_shift9,right_shift10,right_shift11,right_shift12,right_shift13,right_shift14,right_shift15,right_shift16,right_shift17,right_shift18,right_shift19,right_shift20,right_shift21,right_shift22,right_shift23,right_shift24,right_shift25,right_shift26,right_shift27,right_shift28,right_shift29,right_shift30,right_shift31;
//** right 0
assign right_shift0[0]= data_in[0];
assign right_shift0[1]= data_in[1];
assign right_shift0[2]= data_in[2];
assign right_shift0[3]= data_in[3];
assign right_shift0[4]= data_in[4];
assign right_shift0[5]= data_in[5];
assign right_shift0[6]= data_in[6];
assign right_shift0[7]= data_in[7];
assign right_shift0[8]= data_in[8];
assign right_shift0[9]= data_in[9];
assign right_shift0[10]= data_in[ 10];
assign right_shift0[11]= data_in[ 11];
assign right_shift0[12]= data_in[ 12];
assign right_shift0[13]= data_in[ 13];
assign right_shift0[14]= data_in[ 14];
assign right_shift0[15]= data_in[15 ];
assign right_shift0[16]= data_in[16];
assign right_shift0[17]= data_in[ 17];
assign right_shift0[18]= data_in[ 18];
assign right_shift0[19]= data_in[ 19];
assign right_shift0[20]= data_in[ 20];
assign right_shift0[21]= data_in[ 21];
assign right_shift0[22]= data_in[22 ];
assign right_shift0[23]= data_in[ 23];
assign right_shift0[24]= data_in[ 24];
assign right_shift0[25]= data_in[ 25];
assign right_shift0[26]= data_in[26 ];
assign right_shift0[27]= data_in[ 27];
assign right_shift0[28]= data_in[ 28];
assign right_shift0[29]= data_in[ 29];
assign right_shift0[30]= data_in[ 30];
assign right_shift0[31]= data_in[ 31];


//** right 1 >>
assign right_shift1[0]= data_in[1];
assign right_shift1[1]= data_in[2];
assign right_shift1[2]= data_in[3];
assign right_shift1[3]= data_in[4];
assign right_shift1[4]= data_in[5];
assign right_shift1[5]= data_in[6];
assign right_shift1[6]= data_in[7];
assign right_shift1[7]= data_in[8];
assign right_shift1[31:8]={data_in[31],data_in[31:9]};
//** right 2
assign right_shift2[0]= data_in[2];
assign right_shift2[1]= data_in[3];
assign right_shift2[2]= data_in[4];
assign right_shift2[3]= data_in[5];
assign right_shift2[4]= data_in[6];
assign right_shift2[5]= data_in[7];
assign right_shift2[6]= data_in[8];
assign right_shift2[7]= data_in[9];
assign right_shift2[31:8] ={data_in[31],data_in[31],data_in[31:10]};

//** right 3
assign right_shift3[0]= data_in[3];
assign right_shift3[1]= data_in[4];
assign right_shift3[2]= data_in[5];
assign right_shift3[3]= data_in[6];
assign right_shift3[4]= data_in[7];
assign right_shift3[5]= data_in[8];
assign right_shift3[6]= data_in[9];
assign right_shift3[7]= data_in[10];
assign right_shift3[31:8]={({3{data_in[31]}}),data_in[31:11]};
//** right 4
assign right_shift4[0]= data_in[4];
assign right_shift4[1]= data_in[5];
assign right_shift4[2]= data_in[6];
assign right_shift4[3]= data_in[7];
assign right_shift4[4]= data_in[8];
assign right_shift4[5]= data_in[9];
assign right_shift4[6]= data_in[10];
    assign right_shift4[7]= data_in[11];
assign right_shift4[31:8]={({4{data_in[31]}}),data_in[31:12]};
//** right 5
assign right_shift5[0]= data_in[5];
assign right_shift5[1]= data_in[6];
assign right_shift5[2]= data_in[7];
assign right_shift5[3]= data_in[8];
assign right_shift5[4]= data_in[9];
assign right_shift5[5]= data_in[10];
assign right_shift5[6]=data_in[11] ;
assign right_shift5[7]=data_in[12] ;
assign right_shift5[31:8]={({5{data_in[31]}}),data_in[31:13]};
//** right 6
assign right_shift6[0]= data_in[6];
assign right_shift6[1]= data_in[7];
assign right_shift6[2]=data_in[8] ;
assign right_shift6[3]= data_in[9] ;
assign right_shift6[4]= data_in[10];
assign right_shift6[5]= data_in[11];
assign right_shift6[6]=data_in [12];
assign right_shift6[7]= data_in[13];
assign right_shift6[31:8] = {({6{data_in[31]}}),data_in[31:14]};
//** right 7
assign right_shift_7[0]= data_in[7];
assign right_shift_7[1]= data_in[8];
assign right_shift_7[2]= data_in[9];
assign right_shift_7[3]= data_in[10] ;
assign right_shift_7[4]= data_in[11];
assign right_shift_7[5]=data_in[12] ;
assign right_shift_7[6]= data_in[13];
assign right_shift_7[7]= data_in[14];
assign right_shift_7[31:8] = {({7{data_in[31]}}),data_in[31:15]};
// right 8 
assign right_shift8[31:0] = {({8{data_in[31]}}),data_in[31:8]};
// right 9 
assign right_shift9[31:0] = {({9{data_in[31]}}),data_in[31:9]};
// right 10
assign right_shift10[31:0] = {({10{data_in[31]}}),data_in[31:10]};
// right 011
assign right_shift11[31:0] = {({11{data_in[31]}}),data_in[31:11]};

// right 12 
assign right_shift12[31:0] = {({12{data_in[31]}}),data_in[31:12]};
// right 13 
assign right_shift13[31:0] = {({13{data_in[31]}}),data_in[31:13]};
// right 14 
assign right_shift14[31:0] = {({14{data_in[31]}}),data_in[31:14]};
// right 15
assign right_shift15[31:0] = {({15{data_in[31]}}),data_in[31:15]};
// right 16
assign right_shift16[31:0] = {({16{data_in[31]}}),data_in[31:16]};
// right 17 
assign right_shift17[31:0] = {({17{data_in[31]}}),data_in[31:17]};
// right 18 
assign right_shift18[31:0] = {({18{data_in[31]}}),data_in[31:18]};
// right 19 
assign right_shift19[31:0] = {({19{data_in[31]}}),data_in[31:19]};
// right 20 
assign right_shift20[31:0] = {({20{data_in[31]}}),data_in[31:20]} ;
// right 21 
assign right_shift21[31:0] = {({21{data_in[31]}}),data_in[31:21]} ;
// right 22 
assign right_shift22[31:0] = {({22{data_in[31]}}),data_in[31:22]} ;
// right 23 
assign right_shift23[31:0] = {({23{data_in[31]}}),data_in[31:23]} ;
// right 24 
assign right_shift24[31:0] = {({24{data_in[31]}}),data_in[31:24]} ;
// right 25
assign right_shift25[31:0] = {({25{data_in[31]}}),data_in[31:25]} ;

// right 26
assign right_shift26[31:0] = {({26{data_in[31]}}),data_in[31:26]} ;
// right 27 
assign right_shift27[31:0] = {({27{data_in[31]}}),data_in[31:27]} ;
// right 28
assign right_shift28[31:0] = {({28{data_in[31]}}),data_in[31:28]} ;
// right 29 
assign right_shift29[31:0] = {({29{data_in[31]}}),data_in[31:29]} ;
// right 30 
assign right_shift30[31:0] = {({30{data_in[31]}}),data_in[31:30]} ;
// right 31 
assign right_shift31[31:0] = {({31{data_in[31]}}),data_in[31]} ;
Mux_32to_1 j0 (.in0(right_shift0),.in1(right_shift1), .in2(right_shift2),.in3(right_shift3),.in4(right_shift4),.in5(right_shift5),.in6(right_shift6),.in7(right_shift_7),.in8(right_shift8),.in9(right_shift9),.in10(right_shift10),.in11(right_shift11),.in12(right_shift12),.in13(right_shift13),.in14(right_shift14),.in15(right_shift15),.in16(right_shift16),.in17(right_shift17),.in18(right_shift18),.in19(right_shift19),.in20(right_shift20),.in21(right_shift21),.in22(right_shift22),.in23(right_shift23),.in24(right_shift24),.in25(right_shift25),.in26(right_shift26),.in27(right_shift27),.in28(right_shift28),.in29(right_shift29),.in30(right_shift30),.in31(right_shift31),.sel(shift),.y(shift_res));

endmodule
