`timescale 1ns/1ns
`include "pipeline_processor.v"
 module risc_processor_summation_test ;

  //reg [31:0] val1,vaal2;//testbench dont have port
  reg [7:0] wrt_ins ;
   reg clk ,wrt_en ,clr;
reg [8:0]instr_ad ; //4*128 =512
   //reg start ;
  //wire done;
  wire [31:0] re ;
 // reg [3:0] A,B;
  risc_processor RP_v ( .clk(clk) ,.wrt_ins(wrt_ins) ,  .wrt_En(wrt_en) , .inst_add(instr_ad) , .value(re) ,.clr(clr));
  //gcd G(.clk(clk),.clk2(clk2),.start(start),.done(done),.datapath_in(datapath_in),.clr(clr));
  initial 
  begin
    #2 clr = 1;
    #1 clk = 0;
    
   #3 wrt_en = 1 ;

  #10  instr_ad = 3 ; wrt_ins = 8'h54;
  #10  instr_ad = 2 ; wrt_ins = 8'h40;
  #10  instr_ad = 1 ; wrt_ins = 8'h00; 
  #10  instr_ad = 0 ; wrt_ins = 8'h0A;

  // 01010 1 0001 0000 00000..13 times..10111 r1 -> 10 
 #10  instr_ad = 7 ; wrt_ins = 8'h54;
 #10  instr_ad = 6 ; wrt_ins = 8'h80;
 #10  instr_ad = 5 ; wrt_ins = 8'h00;
 #10  instr_ad = 4 ; wrt_ins = 8'h00;
 
 //  01010 1 0010 0000 00000..14 times..1100 r2 - 0 

 #10  instr_ad = 11; wrt_ins = 8'h54;
 #10  instr_ad = 10; wrt_ins = 8'hC0;
 #10  instr_ad = 9 ; wrt_ins = 8'h00;
 #10  instr_ad = 8 ; wrt_ins = 8'h00;

 //01010 1 0011 0000 00000..14 times..0000 r3 - 0 
 #10  instr_ad = 15 ; wrt_ins = 8'hA0;
 #10  instr_ad = 14 ; wrt_ins = 8'h00;
 #10  instr_ad = 13 ; wrt_ins = 8'h00;
 #10  instr_ad = 12 ; wrt_ins = 8'h01;
 //10100 0 0000 0000 0001 000..14 times.. 00001    b.loop 
 #10  instr_ad = 19 ; wrt_ins = 8'h00;
 #10  instr_ad = 18 ; wrt_ins = 8'hC4;
 #10  instr_ad = 17 ; wrt_ins = 8'hC0;
 #10  instr_ad = 16 ; wrt_ins = 8'h00;

 // 00000 0 0011 0001 0011 000.14time add
 #10  instr_ad = 23 ; wrt_ins = 8'h0C;
 #10  instr_ad = 22 ; wrt_ins = 8'h44;
 #10  instr_ad = 21 ; wrt_ins = 8'h00;
 #10  instr_ad = 20 ; wrt_ins = 8'h01;
 
 // 00001 1 0001 0001 0000..16 times 01 sub 
 #10  instr_ad = 27 ; wrt_ins = 8'h80;
  #10  instr_ad = 26 ; wrt_ins = 8'h04;
  #10 instr_ad = 25 ; wrt_ins = 8'h80;
#10 instr_ad = 24 ; wrt_ins = 8'h00; 
// 10000 0 0000 0001 0010..16 times 00 // comp 
  #10  instr_ad = 31 ; wrt_ins = 8'h9F;
  #10  instr_ad = 30 ; wrt_ins = 8'hFF;
  #10  instr_ad = 29 ; wrt_ins = 8'hFF;
  #10  instr_ad = 28 ; wrt_ins = 8'hFC;

// 10011 1 1111 1111 111..16 times 100 /bgt 

#10  instr_ad = 35 ; wrt_ins = 8'h50;
#10  instr_ad = 34 ; wrt_ins = 8'h00;
#10  instr_ad = 33 ; wrt_ins = 8'hC0;
#10  instr_ad = 32 ; wrt_ins = 8'h00;
// 01010 0 0000 0000 0011 .0.14 times 0 10 0 rd rs1 rs2 imm 

#10  instr_ad = 39 ; wrt_ins = 8'h88;
#10  instr_ad = 38 ; wrt_ins = 8'h00;
#10  instr_ad = 37 ; wrt_ins = 8'h00;
#10  instr_ad = 36 ; wrt_ins = 8'h00;
// nop

#3 wrt_en = 0;
#1 clr = 1 ;
#3 clk = 1 ;// 413 pos
//#1 clr = 1;

#1 clr = 0 ;
repeat(132)begin
  #5 clk = ~ clk ; //413+2+5 = neg , + 5 = pos ,
end
 //#1300 $finish;
  end
  
  //always #5 clk = ~clk;
  
  //always #5 clk2 = ~clk2;
  
  // 1375 
  
  
initial
    begin
      $dumpfile (" risc_processor_summation.vcd");//file name to be storejavascript:void(0)
      $dumpvars(0,risc_processor_summation_test);
    end
 always @(posedge clk) begin
  $display("Time=%0t : re=%d,%h,%h,%h,%h,%h,%h,%h,%h,%h,%h",$time ,RP_v.Re.regf[0] ,
   RP_v.IF.instr_f ,
   RP_v.IF.isb,
  RP_v.OD.control_unit_d ,
  RP_v.IF.pred_f , // e = 455
  RP_v.pcF,
  RP_v.IF.pc_ex,
  RP_v.WB.aluResul_M ,
//  SP.EX.operation_sel ,

   RP_v.IF.IM.instrc_add_pc[8:2]   ,//writ_add
  RP_v.IF.IM.op1[0]  
//SP.WB.writ_add,
,RP_v.IF.pc_w);//23,12,12,23+12,23+12+12
end
 //
endmodule
// `timescale 1ns/1ps

// module tb_mux128_8;

//   // DUT inputs
//   reg  [7:0] in [0:127];   // SystemVerilog array for convenience
//   reg  [6:0] sel;
//   wire [7:0] out;

//   // Flatten array when connecting to DUT
//   mux128_8 dut (
//     .in0 (in[0]),   .in1 (in[1]),   .in2 (in[2]),   .in3 (in[3]),
//     .in4 (in[4]),   .in5 (in[5]),   .in6 (in[6]),   .in7 (in[7]),
//     .in8 (in[8]),   .in9 (in[9]),   .in10(in[10]),  .in11(in[11]),
//     .in12(in[12]),  .in13(in[13]),  .in14(in[14]),  .in15(in[15]),
//     .in16(in[16]),  .in17(in[17]),  .in18(in[18]),  .in19(in[19]),
//     .in20(in[20]),  .in21(in[21]),  .in22(in[22]),  .in23(in[23]),
//     .in24(in[24]),  .in25(in[25]),  .in26(in[26]),  .in27(in[27]),
//     .in28(in[28]),  .in29(in[29]),  .in30(in[30]),  .in31(in[31]),
//     .in32(in[32]),  .in33(in[33]),  .in34(in[34]),  .in35(in[35]),
//     .in36(in[36]),  .in37(in[37]),  .in38(in[38]),  .in39(in[39]),
//     .in40(in[40]),  .in41(in[41]),  .in42(in[42]),  .in43(in[43]),
//     .in44(in[44]),  .in45(in[45]),  .in46(in[46]),  .in47(in[47]),
//     .in48(in[48]),  .in49(in[49]),  .in50(in[50]),  .in51(in[51]),
//     .in52(in[52]),  .in53(in[53]),  .in54(in[54]),  .in55(in[55]),
//     .in56(in[56]),  .in57(in[57]),  .in58(in[58]),  .in59(in[59]),
//     .in60(in[60]),  .in61(in[61]),  .in62(in[62]),  .in63(in[63]),
//     .in64(in[64]),  .in65(in[65]),  .in66(in[66]),  .in67(in[67]),
//     .in68(in[68]),  .in69(in[69]),  .in70(in[70]),  .in71(in[71]),
//     .in72(in[72]),  .in73(in[73]),  .in74(in[74]),  .in75(in[75]),
//     .in76(in[76]),  .in77(in[77]),  .in78(in[78]),  .in79(in[79]),
//     .in80(in[80]),  .in81(in[81]),  .in82(in[82]),  .in83(in[83]),
//     .in84(in[84]),  .in85(in[85]),  .in86(in[86]),  .in87(in[87]),
//     .in88(in[88]),  .in89(in[89]),  .in90(in[90]),  .in91(in[91]),
//     .in92(in[92]),  .in93(in[93]),  .in94(in[94]),  .in95(in[95]),
//     .in96(in[96]),  .in97(in[97]),  .in98(in[98]),  .in99(in[99]),
//     .in100(in[100]),.in101(in[101]),.in102(in[102]),.in103(in[103]),
//     .in104(in[104]),.in105(in[105]),.in106(in[106]),.in107(in[107]),
//     .in108(in[108]),.in109(in[109]),.in110(in[110]),.in111(in[111]),
//     .in112(in[112]),.in113(in[113]),.in114(in[114]),.in115(in[115]),
//     .in116(in[116]),.in117(in[117]),.in118(in[118]),.in119(in[119]),
//     .in120(in[120]),.in121(in[121]),.in122(in[122]),.in123(in[123]),
//     .in124(in[124]),.in125(in[125]),.in126(in[126]),.in127(in[127]),
//     .sel(sel), .out(out)
//   );

//   integer i;

//   initial begin
//     // Initialize inputs with unique values
//     for (i = 0; i < 128; i = i + 1) begin
//       in[i] = i;  // each input gets its index as value
//     end

//     // Apply different select values
//     for (i = 0; i < 128; i = i + 1) begin
//       sel = i;
//       #5; // wait for propagation
//       $display("sel=%0d -> out=%0d (expected %0d)", sel, out, in[i]);
//       if (out !== in[i]) 
//       $display("Mismatch at sel=%0d!", sel);
//     end

//     $display("All test cases completed.");
//     $finish;
//   end

// endmodule
