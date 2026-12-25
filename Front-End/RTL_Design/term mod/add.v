module And_Or_stage1(a, b, c, d);
  input a;
  wire a;
  input b;
  wire b;
  output c;
  wire c;
  output d;
  wire d;
  AND2_X1 _0_ (
    .A1(a),
    .A2(b),
    .Z(c)
  );
  XOR2_X1 _1_ (
    .A1(a),
    .A2(b),
    .Z(d)
  );
endmodule

module CarryLookAhead_adder(A, B, sum, carry_out, carry_in, clk, sum_reg);
  input [31:0] A;
  wire [31:0] A;
  input [31:0] B;
  wire [31:0] B;
  wire [62:0] Gi;
  wire [62:0] Pi;
  wire [15:0] agn;
  wire [15:0] carry_flow;
  input carry_in;
  wire carry_in;
  output carry_out;
  wire carry_out;
  input clk;
  wire clk;
  output [31:0] sum;
  wire [31:0] sum;
  output sum_reg;
  wire sum_reg;
  wire t11;
  wire t13;
  wire t15;
  wire t18;
  wire t2;
  wire t20;
  wire t22;
  wire t24;
  wire t4;
  wire t6;
  wire t9;
  DFFRNQ_X1 _0_ (
    .CLK(clk),
    .D(carry_flow[15]),
    .Q(sum_reg),
    .RN(1'b1)
  );
  adder A_carry (
    .Carry_in(carry_in),
    .Carry_out(Gi[0]),
    .a(A[0]),
    .b(B[0]),
    .sum1(Pi[0]) 
  ); 
  and_orr A01 (
    .a(Pi[58]),
    .b(Gi[60]),
    .c(Gi[58]),
    .d(t2)
  );
  and_orr A02 (
    .a(Pi[52]),
    .b(Gi[60]),
    .c(Gi[52]),
    .d(t4)
  );
  and_orr A03 (
    .a(Pi[40]),
    .b(Gi[60]),
    .c(Gi[40]),
    .d(t6)
  );
  and_orr A04 (
    .a(Pi[50]),
    .b(Gi[56]),
    .c(Gi[50]),
    .d(t9)
  );
  and_orr A05 (
    .a(Pi[36]),
    .b(Gi[56]),
    .c(Gi[36]),
    .d(t11)
  );
  and_orr A06 (
    .a(Pi[54]),
    .b(t2),
    .c(Gi[54]),
    .d(t13)
  );
  and_orr A07 (
    .a(Pi[44]),
    .b(t2),
    .c(Gi[44]),
    .d(t15)
  );
  and_orr A08 (
    .a(Pi[34]),
    .b(Gi[48]),
    .c(Gi[34]),
    .d(t18)
  );
  and_orr A09 (
    .a(Pi[38]),
    .b(t9),
    .c(Gi[38]),
    .d(t20)
  );
  and_orr A10 (
    .a(Pi[42]),
    .b(t4),
    .c(Gi[42]),
    .d(t22)
  );
  and_orr A11 (
    .a(Pi[46]),
    .b(t13),
    .c(Gi[46]),
    .d(t24)
  );
  adder adder0 (
    .Carry_in(carry_in),
    .Carry_out(carry_flow[0]),
    .a(A[0]),
    .b(B[0]),
    .sum1(sum[0])
  );
  adder adder1 (
    .Carry_in(carry_flow[0]),
    .a(A[1]),
    .b(B[1]),
    .sum1(sum[1])
  );
  adder adder10 (
    .Carry_in(t11),
    .Carry_out(carry_flow[5]),
    .a(A[10]),
    .b(B[10]),
    .sum1(sum[10])
  );
  adder adder11 (
    .Carry_in(carry_flow[5]),
    .a(A[11]),
    .b(B[11]),
    .sum1(sum[11])
  );
  adder adder12 (
    .Carry_in(t9),
    .Carry_out(carry_flow[6]),
    .a(A[12]),
    .b(B[12]),
    .sum1(sum[12])
  );
  adder adder13 (
    .Carry_in(carry_flow[6]),
    .a(A[13]),
    .b(B[13]),
    .sum1(sum[13])
  );
  adder adder14 (
    .Carry_in(t20),
    .Carry_out(carry_flow[7]),
    .a(A[14]),
    .b(B[14]),
    .sum1(sum[14])
  );
  adder adder15 (
    .Carry_in(carry_flow[7]),
    .a(A[15]),
    .b(B[15]),
    .sum1(sum[15])
  );
  adder adder16 (
    .Carry_in(Gi[60]),
    .Carry_out(carry_flow[8]),
    .a(A[16]),
    .b(B[16]),
    .sum1(sum[16])
  );
  adder adder17 (
    .Carry_in(carry_flow[8]),
    .a(A[17]),
    .b(B[17]),
    .sum1(sum[17])
  );
  adder adder18 (
    .Carry_in(t6),
    .Carry_out(carry_flow[9]),
    .a(A[18]),
    .b(B[18]),
    .sum1(sum[18])
  );
  adder adder19 (
    .Carry_in(carry_flow[9]),
    .a(A[19]),
    .b(B[19]),
    .sum1(sum[19])
  );
  adder adder2 (
    .Carry_in(Gi[32]),
    .Carry_out(carry_flow[1]),
    .a(A[2]),
    .b(B[2]),
    .sum1(sum[2])
  );
  adder adder20 (
    .Carry_in(t4),
    .Carry_out(carry_flow[10]),
    .a(A[20]),
    .b(B[20]),
    .sum1(sum[20])
  );
  adder adder21 (
    .Carry_in(carry_flow[10]),
    .a(A[21]),
    .b(B[21]),
    .sum1(sum[21])
  );
  adder adder22 (
    .Carry_in(t22),
    .Carry_out(carry_flow[11]),
    .a(A[22]),
    .b(B[22]),
    .sum1(sum[22])
  );
  adder adder23 (
    .Carry_in(carry_flow[11]),
    .a(A[23]),
    .b(B[23]),
    .sum1(sum[23])
  );
  adder adder24 (
    .Carry_in(t2),
    .Carry_out(carry_flow[12]),
    .a(A[24]),
    .b(B[24]),
    .sum1(sum[24])
  );
  adder adder25 (
    .Carry_in(carry_flow[12]),
    .a(A[25]),
    .b(B[25]),
    .sum1(sum[25])
  );
  adder adder26 (
    .Carry_in(t15),
    .Carry_out(carry_flow[13]),
    .a(A[26]),
    .b(B[26]),
    .sum1(sum[26])
  );
  adder adder27 (
    .Carry_in(carry_flow[13]),
    .a(A[27]),
    .b(B[27]),
    .sum1(sum[27])
  );
  adder adder28 (
    .Carry_in(t13),
    .Carry_out(carry_flow[14]),
    .a(A[28]),
    .b(B[28]),
    .sum1(sum[28])
  );
  adder adder29 (
    .Carry_in(carry_flow[14]),
    .a(A[29]),
    .b(B[29]),
    .sum1(sum[29])
  );
  adder adder3 (
    .Carry_in(carry_flow[1]),
    .a(A[3]),
    .b(B[3]),
    .sum1(sum[3])
  );
  adder adder30 (
    .Carry_in(t24),
    .Carry_out(carry_flow[15]),
    .a(A[30]),
    .b(B[30]),
    .sum1(sum[30])
  );
  adder adder31 (
    .Carry_in(carry_flow[15]),
    .a(A[31]),
    .b(B[31]),
    .sum1(sum[31])
  );
  adder adder4 (
    .Carry_in(Gi[48]),
    .Carry_out(carry_flow[2]),
    .a(A[4]),
    .b(B[4]),
    .sum1(sum[4])
  );
  adder adder5 (
    .Carry_in(carry_flow[2]),
    .a(A[5]),
    .b(B[5]),
    .sum1(sum[5])
  );
  adder adder6 (
    .Carry_in(t18),
    .Carry_out(carry_flow[3]),
    .a(A[6]),
    .b(B[6]),
    .sum1(sum[6])
  );
  adder adder7 (
    .Carry_in(carry_flow[3]),
    .a(A[7]),
    .b(B[7]),
    .sum1(sum[7])
  );
  adder adder8 (
    .Carry_in(Gi[56]),
    .Carry_out(carry_flow[4]),
    .a(A[8]),
    .b(B[8]),
    .sum1(sum[8])
  );
  adder adder9 (
    .Carry_in(carry_flow[4]),
    .a(A[9]),
    .b(B[9]),
    .sum1(sum[9])
  );
  And_Or_stage1 ao1 (
    .a(A[1]),
    .b(B[1]),
    .c(Gi[1]),
    .d(Pi[1])
  );
  And_Or_stage1 ao10 (
    .a(A[10]),
    .b(B[10]),
    .c(Gi[10]),
    .d(Pi[10])
  );
  And_Or_stage1 ao11 (
    .a(A[11]),
    .b(B[11]),
    .c(Gi[11]),
    .d(Pi[11])
  );
  And_Or_stage1 ao12 (
    .a(A[12]),
    .b(B[12]),
    .c(Gi[12]),
    .d(Pi[12])
  );
  And_Or_stage1 ao13 (
    .a(A[13]),
    .b(B[13]),
    .c(Gi[13]),
    .d(Pi[13])
  );
  And_Or_stage1 ao14 (
    .a(A[14]),
    .b(B[14]),
    .c(Gi[14]),
    .d(Pi[14])
  );
  And_Or_stage1 ao15 (
    .a(A[15]),
    .b(B[15]),
    .c(Gi[15]),
    .d(Pi[15])
  );
  And_Or_stage1 ao16 (
    .a(A[16]),
    .b(B[16]),
    .c(Gi[16]),
    .d(Pi[16])
  );
  And_Or_stage1 ao17 (
    .a(A[17]),
    .b(B[17]),
    .c(Gi[17]),
    .d(Pi[17])
  );
  And_Or_stage1 ao18 (
    .a(A[18]),
    .b(B[18]),
    .c(Gi[18]),
    .d(Pi[18])
  );
  And_Or_stage1 ao19 (
    .a(A[19]),
    .b(B[19]),
    .c(Gi[19]),
    .d(Pi[19])
  );
  And_Or_stage1 ao2 (
    .a(A[2]),
    .b(B[2]),
    .c(Gi[2]),
    .d(Pi[2])
  );
  And_Or_stage1 ao20 (
    .a(A[20]),
    .b(B[20]),
    .c(Gi[20]),
    .d(Pi[20])
  );
  And_Or_stage1 ao21 (
    .a(A[21]),
    .b(B[21]),
    .c(Gi[21]),
    .d(Pi[21])
  );
  And_Or_stage1 ao22 (
    .a(A[22]),
    .b(B[22]),
    .c(Gi[22]),
    .d(Pi[22])
  );
  And_Or_stage1 ao23 (
    .a(A[23]),
    .b(B[23]),
    .c(Gi[23]),
    .d(Pi[23])
  );
  And_Or_stage1 ao24 (
    .a(A[24]),
    .b(B[24]),
    .c(Gi[24]),
    .d(Pi[24])
  );
  And_Or_stage1 ao25 (
    .a(A[25]),
    .b(B[25]),
    .c(Gi[25]),
    .d(Pi[25])
  );
  And_Or_stage1 ao26 (
    .a(A[26]),
    .b(B[26]),
    .c(Gi[26]),
    .d(Pi[26])
  );
  And_Or_stage1 ao27 (
    .a(A[27]),
    .b(B[27]),
    .c(Gi[27]),
    .d(Pi[27])
  );
  And_Or_stage1 ao28 (
    .a(A[28]),
    .b(B[28]),
    .c(Gi[28]),
    .d(Pi[28])
  );
  And_Or_stage1 ao29 (
    .a(A[29]),
    .b(B[29]),
    .c(Gi[29]),
    .d(Pi[29])
  );
  And_Or_stage1 ao3 (
    .a(A[3]),
    .b(B[3]),
    .c(Gi[3]),
    .d(Pi[3])
  );
  And_Or_stage1 ao30 (
    .a(A[30]),
    .b(B[30]),
    .c(Gi[30]),
    .d(Pi[30])
  );
  And_Or_stage1 ao31 (
    .a(A[31]),
    .b(B[31]),
    .c(Gi[31]),
    .d(Pi[31])
  );
  And_Or_stage1 ao4 (
    .a(A[4]),
    .b(B[4]),
    .c(Gi[4]),
    .d(Pi[4])
  );
  And_Or_stage1 ao5 (
    .a(A[5]),
    .b(B[5]),
    .c(Gi[5]),
    .d(Pi[5])
  );
  And_Or_stage1 ao6 (
    .a(A[6]),
    .b(B[6]),
    .c(Gi[6]),
    .d(Pi[6])
  );
  And_Or_stage1 ao7 (
    .a(A[7]),
    .b(B[7]),
    .c(Gi[7]),
    .d(Pi[7])
  );
  And_Or_stage1 ao8 (
    .a(A[8]),
    .b(B[8]),
    .c(Gi[8]),
    .d(Pi[8])
  );
  And_Or_stage1 ao9 (
    .a(A[9]),
    .b(B[9]),
    .c(Gi[9]),
    .d(Pi[9])
  );
  generate_propagate_add gp0 (
    .G_out(Gi[32]),
    .P_out(Pi[32]),
    .g_in_lower(Gi[0]),
    .g_in_upper(Gi[1]),
    .p_in_lower(Pi[0]),
    .p_in_upper(Pi[1])
  );
  generate_propagate_add gp1 (
    .G_out(Gi[33]),
    .P_out(Pi[33]),
    .g_in_lower(Gi[2]),
    .g_in_upper(Gi[3]),
    .p_in_lower(Pi[2]),
    .p_in_upper(Pi[3])
  );
  generate_propagate_add gp10 (
    .G_out(Gi[42]),
    .P_out(Pi[42]),
    .g_in_lower(Gi[20]),
    .g_in_upper(Gi[21]),
    .p_in_lower(Pi[20]),
    .p_in_upper(Pi[21])
  );
  generate_propagate_add gp11 (
    .G_out(Gi[43]),
    .P_out(Pi[43]),
    .g_in_lower(Gi[22]),
    .g_in_upper(Gi[23]),
    .p_in_lower(Pi[22]),
    .p_in_upper(Pi[23])
  );
  generate_propagate_add gp12 (
    .G_out(Gi[44]),
    .P_out(Pi[44]),
    .g_in_lower(Gi[24]),
    .g_in_upper(Gi[25]),
    .p_in_lower(Pi[24]),
    .p_in_upper(Pi[25])
  );
  generate_propagate_add gp13 (
    .G_out(Gi[45]),
    .P_out(Pi[45]),
    .g_in_lower(Gi[26]),
    .g_in_upper(Gi[27]),
    .p_in_lower(Pi[26]),
    .p_in_upper(Pi[27])
  );
  generate_propagate_add gp14 (
    .G_out(Gi[46]),
    .P_out(Pi[46]),
    .g_in_lower(Gi[28]),
    .g_in_upper(Gi[29]),
    .p_in_lower(Pi[28]),
    .p_in_upper(Pi[29])
  );
  generate_propagate_add gp15 (
    .G_out(Gi[47]),
    .P_out(Pi[47]),
    .g_in_lower(Gi[30]),
    .g_in_upper(Gi[31]),
    .p_in_lower(Pi[30]),
    .p_in_upper(Pi[31])
  );
  generate_propagate_add gp16 (
    .G_out(Gi[48]),
    .P_out(Pi[48]),
    .g_in_lower(Gi[32]),
    .g_in_upper(Gi[33]),
    .p_in_lower(Pi[32]),
    .p_in_upper(Pi[33])
  );
  generate_propagate_add gp17 (
    .G_out(Gi[49]),
    .P_out(Pi[49]),
    .g_in_lower(Gi[34]),
    .g_in_upper(Gi[35]),
    .p_in_lower(Pi[34]),
    .p_in_upper(Pi[35])
  );
  generate_propagate_add gp18 (
    .G_out(Gi[50]),
    .P_out(Pi[50]),
    .g_in_lower(Gi[36]),
    .g_in_upper(Gi[37]),
    .p_in_lower(Pi[36]),
    .p_in_upper(Pi[37])
  );
  generate_propagate_add gp19 (
    .G_out(Gi[51]),
    .P_out(Pi[51]),
    .g_in_lower(Gi[38]),
    .g_in_upper(Gi[39]),
    .p_in_lower(Pi[38]),
    .p_in_upper(Pi[39])
  );
  generate_propagate_add gp2 (
    .G_out(Gi[34]),
    .P_out(Pi[34]),
    .g_in_lower(Gi[4]),
    .g_in_upper(Gi[5]),
    .p_in_lower(Pi[4]),
    .p_in_upper(Pi[5])
  );
  generate_propagate_add gp20 (
    .G_out(Gi[52]),
    .P_out(Pi[52]),
    .g_in_lower(Gi[40]),
    .g_in_upper(Gi[41]),
    .p_in_lower(Pi[40]),
    .p_in_upper(Pi[41])
  );
  generate_propagate_add gp21 (
    .G_out(Gi[53]),
    .P_out(Pi[53]),
    .g_in_lower(Gi[42]),
    .g_in_upper(Gi[43]),
    .p_in_lower(Pi[42]),
    .p_in_upper(Pi[43])
  );
  generate_propagate_add gp22 (
    .G_out(Gi[54]),
    .P_out(Pi[54]),
    .g_in_lower(Gi[44]),
    .g_in_upper(Gi[45]),
    .p_in_lower(Pi[44]),
    .p_in_upper(Pi[45])
  );
  generate_propagate_add gp23 (
    .G_out(Gi[55]),
    .P_out(Pi[55]),
    .g_in_lower(Gi[46]),
    .g_in_upper(Gi[47]),
    .p_in_lower(Pi[46]),
    .p_in_upper(Pi[47])
  );
  generate_propagate_add gp24 (
    .G_out(Gi[56]),
    .P_out(Pi[56]),
    .g_in_lower(Gi[48]),
    .g_in_upper(Gi[49]),
    .p_in_lower(Pi[48]),
    .p_in_upper(Pi[49])
  );
  generate_propagate_add gp25 (
    .G_out(Gi[57]),
    .P_out(Pi[57]),
    .g_in_lower(Gi[50]),
    .g_in_upper(Gi[51]),
    .p_in_lower(Pi[50]),
    .p_in_upper(Pi[51])
  );
  generate_propagate_add gp26 (
    .G_out(Gi[58]),
    .P_out(Pi[58]),
    .g_in_lower(Gi[52]),
    .g_in_upper(Gi[53]),
    .p_in_lower(Pi[52]),
    .p_in_upper(Pi[53])
  );
  generate_propagate_add gp27 (
    .G_out(Gi[59]),
    .P_out(Pi[59]),
    .g_in_lower(Gi[54]),
    .g_in_upper(Gi[55]),
    .p_in_lower(Pi[54]),
    .p_in_upper(Pi[55])
  );
  generate_propagate_add gp28 (
    .G_out(Gi[60]),
    .P_out(Pi[60]),
    .g_in_lower(Gi[56]),
    .g_in_upper(Gi[57]),
    .p_in_lower(Pi[56]),
    .p_in_upper(Pi[57])
  );
  generate_propagate_add gp29 (
    .G_out(Gi[61]),
    .P_out(Pi[61]),
    .g_in_lower(Gi[58]),
    .g_in_upper(Gi[59]),
    .p_in_lower(Pi[58]),
    .p_in_upper(Pi[59])
  );
  generate_propagate_add gp3 (
    .G_out(Gi[35]),
    .P_out(Pi[35]),
    .g_in_lower(Gi[6]),
    .g_in_upper(Gi[7]),
    .p_in_lower(Pi[6]),
    .p_in_upper(Pi[7])
  );
  generate_propagate_add gp30 (
    .G_out(carry_out),
    .P_out(Pi[62]),
    .g_in_lower(Gi[60]),
    .g_in_upper(Gi[61]),
    .p_in_lower(Pi[60]),
    .p_in_upper(Pi[61])
  );
  generate_propagate_add gp4 (
    .G_out(Gi[36]),
    .P_out(Pi[36]),
    .g_in_lower(Gi[8]),
    .g_in_upper(Gi[9]),
    .p_in_lower(Pi[8]),
    .p_in_upper(Pi[9])
  );
  generate_propagate_add gp5 (
    .G_out(Gi[37]),
    .P_out(Pi[37]),
    .g_in_lower(Gi[10]),
    .g_in_upper(Gi[11]),
    .p_in_lower(Pi[10]),
    .p_in_upper(Pi[11])
  );
  generate_propagate_add gp6 (
    .G_out(Gi[38]),
    .P_out(Pi[38]),
    .g_in_lower(Gi[12]),
    .g_in_upper(Gi[13]),
    .p_in_lower(Pi[12]),
    .p_in_upper(Pi[13])
  );
  generate_propagate_add gp7 (
    .G_out(Gi[39]),
    .P_out(Pi[39]),
    .g_in_lower(Gi[14]),
    .g_in_upper(Gi[15]),
    .p_in_lower(Pi[14]),
    .p_in_upper(Pi[15])
  );
  generate_propagate_add gp8 (
    .G_out(Gi[40]),
    .P_out(Pi[40]),
    .g_in_lower(Gi[16]),
    .g_in_upper(Gi[17]),
    .p_in_lower(Pi[16]),
    .p_in_upper(Pi[17])
  );
  generate_propagate_add gp9 (
    .G_out(Gi[41]),
    .P_out(Pi[41]),
    .g_in_lower(Gi[18]),
    .g_in_upper(Gi[19]),
    .p_in_lower(Pi[18]),
    .p_in_upper(Pi[19])
  );
  assign Gi[62] = carry_out;
  assign agn = { t24, t13, t15, t2, t22, t4, t6, Gi[60], t20, t9, t11, Gi[56], t18, Gi[48], Gi[32], carry_in };
endmodule

module adder(a, b, Carry_in, Carry_out, sum1);
  wire _0_;
  wire _1_;
  wire _2_;
  input Carry_in;
  wire Carry_in;
  output Carry_out;
  wire Carry_out;
  input a;
  wire a;
  input b;
  wire b;
  output sum1;
  wire sum1;
  NAND2_X1 _3_ (
    .A1(a),
    .A2(Carry_in),
    .ZN(_0_)
  );
  OAI21_X1 _4_ (
    .A1(a),
    .A2(Carry_in),
    .B(b),
    .ZN(_1_)
  );
  NAND2_X1 _5_ (
    .A1(_0_),
    .A2(_1_),
    .ZN(Carry_out)
  );
  XNOR2_X1 _6_ (
    .A1(a),
    .A2(Carry_in),
    .ZN(_2_)
  );
  XNOR2_X1 _7_ (
    .A1(b),
    .A2(_2_),
    .ZN(sum1)
  );
endmodule

module and_orr(d, c, b, a);
  wire _0_;
  input a;
  wire a;
  input b;
  wire b;
  input c;
  wire c;
  output d;
  wire d;
  AOI21_X1 _1_ (
    .A1(a),
    .A2(b),
    .B(c),
    .ZN(_0_)
  );
  INV_X1 _2_ (
    .I(_0_),
    .ZN(d)
  );
endmodule

module generate_propagate_add(g_in_upper, g_in_lower, p_in_upper, p_in_lower, G_out, P_out);
  wire _0_;
  output G_out;
  wire G_out;
  output P_out;
  wire P_out;
  input g_in_lower;
  wire g_in_lower;
  input g_in_upper;
  wire g_in_upper;
  input p_in_lower;
  wire p_in_lower;
  input p_in_upper;
  wire p_in_upper;
  AND2_X1 _1_ (
    .A1(p_in_upper),
    .A2(p_in_lower),
    .Z(P_out)
  );
  AOI21_X1 _2_ (
    .A1(p_in_upper),
    .A2(g_in_lower),
    .B(g_in_upper),
    .ZN(_0_)
  );
  INV_X1 _3_ (
    .I(_0_),
    .ZN(G_out)
  );
endmodule