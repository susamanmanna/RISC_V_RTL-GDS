 //`include "Alu_adder32(CLA).v"
 //`include "Alu_subtr(_cla).v"
//`include "adder.v"
//`include "sub32.v"
`ifndef adder32_V
`define adder32_V
//   vvp .\singlecycleprocessor.vvp     
//iverilog -o .\singlecycleprocessor.vvp .\summation.v

module adder(a,b,Carry_in,Carry_out,sum1);
  input a,b,Carry_in;
  output wire Carry_out,sum1;
  wire ci_abi,ci_bci,ci_aci,ci_o;
  wire ab_x;
  and a1(ci_abi,a,b);
  and a2(ci_bci,b,Carry_in);
  and a3(ci_aci,a,Carry_in);
  or o1(ci_o,ci_abi,ci_bci);
  or o2(Carry_out,ci_o,ci_aci);
  xor x1(ab_x,a,b);
  xor x2(sum1,ab_x,Carry_in);
endmodule

module And_Or_stage1(a,b,c,d);
input a,b;
  output c,d;
  assign c=a & b;
  assign d =a^b;
endmodule

module and_orr(d,c,b,a);//2nd stage operator
  input a,b,c;
  output wire d;
  wire t1;
  and A1(t1,a,b);
  or O1(d,t1,c);
endmodule

module generate_propagate_add (g_in_upper,g_in_lower,p_in_upper,p_in_lower,G_out,P_out) ;
  input p_in_lower,g_in_upper,g_in_lower,p_in_upper;
  output wire G_out,P_out;
  wire t1;
  and A1 (t1,p_in_upper,g_in_lower);
  or o1(G_out,g_in_upper,t1);
  and A2(P_out,p_in_lower,p_in_upper);
endmodule
module CarryLookAhead_adder(A,B,sum,carry_out,carry_in);
  input [31:0] A,B;
  input carry_in;
  output wire [31:0] sum;
  output wire carry_out;
  wire [62:0]Gi ,Pi;//Gi_u,Gi_l,Pi_u,Pi_l;__ wire [2*31:0]Gi ,Pi;
  wire[15:0] agn;
  wire [15:0] carry_flow;
  wire t2,t4,t6,t9,t11,t13,t15,t18,t20,t22,t24;//many exta wires are taken that will be deleted later
 generate_propagate_add gp0 (
  .G_out(Gi[32]), .P_out(Pi[32]),
  .g_in_lower(Gi[0]), .p_in_upper(Pi[1]),
  .p_in_lower(Pi[0]), .g_in_upper(Gi[1])
);

generate_propagate_add gp1 (
  .G_out(Gi[33]), .P_out(Pi[33]),
  .g_in_lower(Gi[2]), .p_in_upper(Pi[3]),
  .p_in_lower(Pi[2]), .g_in_upper(Gi[3])
);

generate_propagate_add gp2 (
  .G_out(Gi[34]), .P_out(Pi[34]),
  .g_in_lower(Gi[4]), .p_in_upper(Pi[5]),
  .p_in_lower(Pi[4]), .g_in_upper(Gi[5])
);

generate_propagate_add gp3 (
  .G_out(Gi[35]), .P_out(Pi[35]),
  .g_in_lower(Gi[6]), .p_in_upper(Pi[7]),
  .p_in_lower(Pi[6]), .g_in_upper(Gi[7])
);

generate_propagate_add gp4 (
  .G_out(Gi[36]), .P_out(Pi[36]),
  .g_in_lower(Gi[8]), .p_in_upper(Pi[9]),
  .p_in_lower(Pi[8]), .g_in_upper(Gi[9])
);

generate_propagate_add gp5 (
  .G_out(Gi[37]), .P_out(Pi[37]),
  .g_in_lower(Gi[10]), .p_in_upper(Pi[11]),
  .p_in_lower(Pi[10]), .g_in_upper(Gi[11])
);

generate_propagate_add gp6 (
  .G_out(Gi[38]), .P_out(Pi[38]),
  .g_in_lower(Gi[12]), .p_in_upper(Pi[13]),
  .p_in_lower(Pi[12]), .g_in_upper(Gi[13])
);

generate_propagate_add gp7 (
  .G_out(Gi[39]), .P_out(Pi[39]),
  .g_in_lower(Gi[14]), .p_in_upper(Pi[15]),
  .p_in_lower(Pi[14]), .g_in_upper(Gi[15])
);

generate_propagate_add gp8 (
  .G_out(Gi[40]), .P_out(Pi[40]),
  .g_in_lower(Gi[16]), .p_in_upper(Pi[17]),
  .p_in_lower(Pi[16]), .g_in_upper(Gi[17])
);

generate_propagate_add gp9 (
  .G_out(Gi[41]), .P_out(Pi[41]),
  .g_in_lower(Gi[18]), .p_in_upper(Pi[19]),
  .p_in_lower(Pi[18]), .g_in_upper(Gi[19])
);

generate_propagate_add gp10 (
  .G_out(Gi[42]), .P_out(Pi[42]),
  .g_in_lower(Gi[20]), .p_in_upper(Pi[21]),
  .p_in_lower(Pi[20]), .g_in_upper(Gi[21])
);

generate_propagate_add gp11 (
  .G_out(Gi[43]), .P_out(Pi[43]),
  .g_in_lower(Gi[22]), .p_in_upper(Pi[23]),
  .p_in_lower(Pi[22]), .g_in_upper(Gi[23])
);

generate_propagate_add gp12 (
  .G_out(Gi[44]), .P_out(Pi[44]),
  .g_in_lower(Gi[24]), .p_in_upper(Pi[25]),
  .p_in_lower(Pi[24]), .g_in_upper(Gi[25])
);

generate_propagate_add gp13 (
  .G_out(Gi[45]), .P_out(Pi[45]),
  .g_in_lower(Gi[26]), .p_in_upper(Pi[27]),
  .p_in_lower(Pi[26]), .g_in_upper(Gi[27])
);

generate_propagate_add gp14 (
  .G_out(Gi[46]), .P_out(Pi[46]),
  .g_in_lower(Gi[28]), .p_in_upper(Pi[29]),
  .p_in_lower(Pi[28]), .g_in_upper(Gi[29])
);

generate_propagate_add gp15 (
  .G_out(Gi[47]), .P_out(Pi[47]),
  .g_in_lower(Gi[30]), .p_in_upper(Pi[31]),
  .p_in_lower(Pi[30]), .g_in_upper(Gi[31])
);

generate_propagate_add gp16 (
  .G_out(Gi[48]), .P_out(Pi[48]),
  .g_in_lower(Gi[32]), .p_in_upper(Pi[33]),
  .p_in_lower(Pi[32]), .g_in_upper(Gi[33])
);

generate_propagate_add gp17 (
  .G_out(Gi[49]), .P_out(Pi[49]),
  .g_in_lower(Gi[34]), .p_in_upper(Pi[35]),
  .p_in_lower(Pi[34]), .g_in_upper(Gi[35])
);

generate_propagate_add gp18 (
  .G_out(Gi[50]), .P_out(Pi[50]),
  .g_in_lower(Gi[36]), .p_in_upper(Pi[37]),
  .p_in_lower(Pi[36]), .g_in_upper(Gi[37])
);

generate_propagate_add gp19 (
  .G_out(Gi[51]), .P_out(Pi[51]),
  .g_in_lower(Gi[38]), .p_in_upper(Pi[39]),
  .p_in_lower(Pi[38]), .g_in_upper(Gi[39])
);

generate_propagate_add gp20 (
  .G_out(Gi[52]), .P_out(Pi[52]),
  .g_in_lower(Gi[40]), .p_in_upper(Pi[41]),
  .p_in_lower(Pi[40]), .g_in_upper(Gi[41])
);

generate_propagate_add gp21 (
  .G_out(Gi[53]), .P_out(Pi[53]),
  .g_in_lower(Gi[42]), .p_in_upper(Pi[43]),
  .p_in_lower(Pi[42]), .g_in_upper(Gi[43])
);

generate_propagate_add gp22 (
  .G_out(Gi[54]), .P_out(Pi[54]),
  .g_in_lower(Gi[44]), .p_in_upper(Pi[45]),
  .p_in_lower(Pi[44]), .g_in_upper(Gi[45])
);

generate_propagate_add gp23 (
  .G_out(Gi[55]), .P_out(Pi[55]),
  .g_in_lower(Gi[46]), .p_in_upper(Pi[47]),
  .p_in_lower(Pi[46]), .g_in_upper(Gi[47])
);

generate_propagate_add gp24 (
  .G_out(Gi[56]), .P_out(Pi[56]),
  .g_in_lower(Gi[48]), .p_in_upper(Pi[49]),
  .p_in_lower(Pi[48]), .g_in_upper(Gi[49])
);

generate_propagate_add gp25 (
  .G_out(Gi[57]), .P_out(Pi[57]),
  .g_in_lower(Gi[50]), .p_in_upper(Pi[51]),
  .p_in_lower(Pi[50]), .g_in_upper(Gi[51])
);

generate_propagate_add gp26 (
  .G_out(Gi[58]), .P_out(Pi[58]),
  .g_in_lower(Gi[52]), .p_in_upper(Pi[53]),
  .p_in_lower(Pi[52]), .g_in_upper(Gi[53])
);

generate_propagate_add gp27 (
  .G_out(Gi[59]), .P_out(Pi[59]),
  .g_in_lower(Gi[54]), .p_in_upper(Pi[55]),
  .p_in_lower(Pi[54]), .g_in_upper(Gi[55])
);

generate_propagate_add gp28 (
  .G_out(Gi[60]), .P_out(Pi[60]),
  .g_in_lower(Gi[56]), .p_in_upper(Pi[57]),
  .p_in_lower(Pi[56]), .g_in_upper(Gi[57])
);

generate_propagate_add gp29 (
  .G_out(Gi[61]), .P_out(Pi[61]),
  .g_in_lower(Gi[58]), .p_in_upper(Pi[59]),
  .p_in_lower(Pi[58]), .g_in_upper(Gi[59])
);

generate_propagate_add gp30 (
  .G_out(Gi[62]), .P_out(Pi[62]),
  .g_in_lower(Gi[60]), .p_in_upper(Pi[61]),
  .p_in_lower(Pi[60]), .g_in_upper(Gi[61])
);

  adder adder0 (
  .a(A[0]), .b(B[0]),
  .Carry_in(agn[0]),
  .sum1(sum[0]),
  .Carry_out(carry_flow[0])
);

adder adder1 (
  .a(A[1]), .b(B[1]),
  .Carry_in(carry_flow[0]),
  .sum1(sum[1]),
  .Carry_out()
);

adder adder2 (
  .a(A[2]), .b(B[2]),
  .Carry_in(agn[1]),
  .sum1(sum[2]),
  .Carry_out(carry_flow[1])
);

adder adder3 (
  .a(A[3]), .b(B[3]),
  .Carry_in(carry_flow[1]),
  .sum1(sum[3]),
  .Carry_out()
);

adder adder4 (
  .a(A[4]), .b(B[4]),
  .Carry_in(agn[2]),
  .sum1(sum[4]),
  .Carry_out(carry_flow[2])
);

adder adder5 (
  .a(A[5]), .b(B[5]),
  .Carry_in(carry_flow[2]),
  .sum1(sum[5]),
  .Carry_out()
);

adder adder6 (
  .a(A[6]), .b(B[6]),
  .Carry_in(agn[3]),
  .sum1(sum[6]),
  .Carry_out(carry_flow[3])
);

adder adder7 (
  .a(A[7]), .b(B[7]),
  .Carry_in(carry_flow[3]),
  .sum1(sum[7]),
  .Carry_out()
);

adder adder8 (
  .a(A[8]), .b(B[8]),
  .Carry_in(agn[4]),
  .sum1(sum[8]),
  .Carry_out(carry_flow[4])
);

adder adder9 (
  .a(A[9]), .b(B[9]),
  .Carry_in(carry_flow[4]),
  .sum1(sum[9]),
  .Carry_out()
);

adder adder10 (
  .a(A[10]), .b(B[10]),
  .Carry_in(agn[5]),
  .sum1(sum[10]),
  .Carry_out(carry_flow[5])
);

adder adder11 (
  .a(A[11]), .b(B[11]),
  .Carry_in(carry_flow[5]),
  .sum1(sum[11]),
  .Carry_out()
);

adder adder12 (
  .a(A[12]), .b(B[12]),
  .Carry_in(agn[6]),
  .sum1(sum[12]),
  .Carry_out(carry_flow[6])
);

adder adder13 (
  .a(A[13]), .b(B[13]),
  .Carry_in(carry_flow[6]),
  .sum1(sum[13]),
  .Carry_out()
);

adder adder14 (
  .a(A[14]), .b(B[14]),
  .Carry_in(agn[7]),
  .sum1(sum[14]),
  .Carry_out(carry_flow[7])
);

adder adder15 (
  .a(A[15]), .b(B[15]),
  .Carry_in(carry_flow[7]),
  .sum1(sum[15]),
  .Carry_out()
);

adder adder16 (
  .a(A[16]), .b(B[16]),
  .Carry_in(agn[8]),
  .sum1(sum[16]),
  .Carry_out(carry_flow[8])
);

adder adder17 (
  .a(A[17]), .b(B[17]),
  .Carry_in(carry_flow[8]),
  .sum1(sum[17]),
  .Carry_out()
);

adder adder18 (
  .a(A[18]), .b(B[18]),
  .Carry_in(agn[9]),
  .sum1(sum[18]),
  .Carry_out(carry_flow[9])
);

adder adder19 (
  .a(A[19]), .b(B[19]),
  .Carry_in(carry_flow[9]),
  .sum1(sum[19]),
  .Carry_out()
);

adder adder20 (
  .a(A[20]), .b(B[20]),
  .Carry_in(agn[10]),
  .sum1(sum[20]),
  .Carry_out(carry_flow[10])
);

adder adder21 (
  .a(A[21]), .b(B[21]),
  .Carry_in(carry_flow[10]),
  .sum1(sum[21]),
  .Carry_out()
);

adder adder22 (
  .a(A[22]), .b(B[22]),
  .Carry_in(agn[11]),
  .sum1(sum[22]),
  .Carry_out(carry_flow[11])
);

adder adder23 (
  .a(A[23]), .b(B[23]),
  .Carry_in(carry_flow[11]),
  .sum1(sum[23]),
  .Carry_out()
);

adder adder24 (
  .a(A[24]), .b(B[24]),
  .Carry_in(agn[12]),
  .sum1(sum[24]),
  .Carry_out(carry_flow[12])
);

adder adder25 (
  .a(A[25]), .b(B[25]),
  .Carry_in(carry_flow[12]),
  .sum1(sum[25]),
  .Carry_out()
);

adder adder26 (
  .a(A[26]), .b(B[26]),
  .Carry_in(agn[13]),
  .sum1(sum[26]),
  .Carry_out(carry_flow[13])
);

adder adder27 (
  .a(A[27]), .b(B[27]),
  .Carry_in(carry_flow[13]),
  .sum1(sum[27]),
  .Carry_out()
);

adder adder28 (
  .a(A[28]), .b(B[28]),
  .Carry_in(agn[14]),
  .sum1(sum[28]),
  .Carry_out(carry_flow[14])
);

adder adder29 (
  .a(A[29]), .b(B[29]),
  .Carry_in(carry_flow[14]),
  .sum1(sum[29]),
  .Carry_out()
);

adder adder30 (
  .a(A[30]), .b(B[30]),
  .Carry_in(agn[15]),
  .sum1(sum[30]),
  .Carry_out(carry_flow[15])
);

adder adder31 (
  .a(A[31]), .b(B[31]),
  .Carry_in(carry_flow[15]),
  .sum1(sum[31]),
  .Carry_out()
);

  //2nd stage cal
  and_orr AO1(t2,Gi[58],Gi[60],Pi[58]);
  and_orr AO2(t4,Gi[52],Gi[60],Pi[52]);
  and_orr AO3(t6,Gi[40],Gi[60],Pi[40]);//after reading notes i analysis then move from again stage 1 adder to here to fix this
  and_orr AO4(t9,Gi[50],Gi[56],Pi[50]);
  and_orr AO5(t11,Gi[36],Gi[56],Pi[36]);
  and_orr AO6(t13,Gi[54],t2,Pi[54]);
  and_orr AO7(t15,Gi[44],t2,Pi[44]);
  and_orr AO8(t18,Gi[34],Gi[48],Pi[34]);
  and_orr AO9(t20,Gi[38],t9,Pi[38]);
  and_orr A10(t22,Gi[42],t4,Pi[42]);
  and_orr A11(t24,Gi[46],t13,Pi[46]);
  
 
  adder A0 (A[0],B[0],carry_in,Gi[0],Pi[0]); // 1st adder
  And_Or_stage1 ao1 (
  .a(A[1]), .b(B[1]),
  .c(Gi[1]), .d(Pi[1])
);

And_Or_stage1 ao2 (
  .a(A[2]), .b(B[2]),
  .c(Gi[2]), .d(Pi[2])
);

And_Or_stage1 ao3 (
  .a(A[3]), .b(B[3]),
  .c(Gi[3]), .d(Pi[3])
);

And_Or_stage1 ao4 (
  .a(A[4]), .b(B[4]),
  .c(Gi[4]), .d(Pi[4])
);

And_Or_stage1 ao5 (
  .a(A[5]), .b(B[5]),
  .c(Gi[5]), .d(Pi[5])
);

And_Or_stage1 ao6 (
  .a(A[6]), .b(B[6]),
  .c(Gi[6]), .d(Pi[6])
);

And_Or_stage1 ao7 (
  .a(A[7]), .b(B[7]),
  .c(Gi[7]), .d(Pi[7])
);

And_Or_stage1 ao8 (
  .a(A[8]), .b(B[8]),
  .c(Gi[8]), .d(Pi[8])
);

And_Or_stage1 ao9 (
  .a(A[9]), .b(B[9]),
  .c(Gi[9]), .d(Pi[9])
);

And_Or_stage1 ao10 (
  .a(A[10]), .b(B[10]),
  .c(Gi[10]), .d(Pi[10])
);

And_Or_stage1 ao11 (
  .a(A[11]), .b(B[11]),
  .c(Gi[11]), .d(Pi[11])
);

And_Or_stage1 ao12 (
  .a(A[12]), .b(B[12]),
  .c(Gi[12]), .d(Pi[12])
);

And_Or_stage1 ao13 (
  .a(A[13]), .b(B[13]),
  .c(Gi[13]), .d(Pi[13])
);

And_Or_stage1 ao14 (
  .a(A[14]), .b(B[14]),
  .c(Gi[14]), .d(Pi[14])
);

And_Or_stage1 ao15 (
  .a(A[15]), .b(B[15]),
  .c(Gi[15]), .d(Pi[15])
);

And_Or_stage1 ao16 (
  .a(A[16]), .b(B[16]),
  .c(Gi[16]), .d(Pi[16])
);

And_Or_stage1 ao17 (
  .a(A[17]), .b(B[17]),
  .c(Gi[17]), .d(Pi[17])
);

And_Or_stage1 ao18 (
  .a(A[18]), .b(B[18]),
  .c(Gi[18]), .d(Pi[18])
);

And_Or_stage1 ao19 (
  .a(A[19]), .b(B[19]),
  .c(Gi[19]), .d(Pi[19])
);

And_Or_stage1 ao20 (
  .a(A[20]), .b(B[20]),
  .c(Gi[20]), .d(Pi[20])
);

And_Or_stage1 ao21 (
  .a(A[21]), .b(B[21]),
  .c(Gi[21]), .d(Pi[21])
);

And_Or_stage1 ao22 (
  .a(A[22]), .b(B[22]),
  .c(Gi[22]), .d(Pi[22])
);

And_Or_stage1 ao23 (
  .a(A[23]), .b(B[23]),
  .c(Gi[23]), .d(Pi[23])
);

And_Or_stage1 ao24 (
  .a(A[24]), .b(B[24]),
  .c(Gi[24]), .d(Pi[24])
);

And_Or_stage1 ao25 (
  .a(A[25]), .b(B[25]),
  .c(Gi[25]), .d(Pi[25])
);

And_Or_stage1 ao26 (
  .a(A[26]), .b(B[26]),
  .c(Gi[26]), .d(Pi[26])
);

And_Or_stage1 ao27 (
  .a(A[27]), .b(B[27]),
  .c(Gi[27]), .d(Pi[27])
);

And_Or_stage1 ao28 (
  .a(A[28]), .b(B[28]),
  .c(Gi[28]), .d(Pi[28])
);

And_Or_stage1 ao29 (
  .a(A[29]), .b(B[29]),
  .c(Gi[29]), .d(Pi[29])
);

And_Or_stage1 ao30 (
  .a(A[30]), .b(B[30]),
  .c(Gi[30]), .d(Pi[30])
);

And_Or_stage1 ao31 (
  .a(A[31]), .b(B[31]),
  .c(Gi[31]), .d(Pi[31])
);

  
  assign agn[0]= carry_in;
  assign agn[1]= Gi[32];
  assign agn[2]= Gi[48];
  assign agn[3]=  t18;
  assign agn[4]= Gi[56];
  assign agn[5]=  t11;
  assign agn[6]= t9 ;
  assign agn[7]= t20 ;
  assign agn[8]= Gi[60] ;
  assign agn[9]= t6 ;
  assign agn[10]= t4;
  assign agn[11]= t22;
  assign agn[12]=t2 ;
  assign agn[13]=t15 ;
  assign agn[14]=t13 ;
  assign agn[15]=t24 ;
 assign  carry_out =Gi[62];
  
  endmodule 
  `endif
  //gens_adder  genblk