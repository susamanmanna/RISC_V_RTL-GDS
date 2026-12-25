`timescale 1ns/1ns
`include "pipeline_processor.v"
module riscProcessor_prime_test ;

  //reg [31:0] val1,vaal2;//testbench dont have port
  reg [7:0] wrt_ins ;
   reg clk ,wrt_en ,clr;
reg [8:0]instr_ad ; //4*128 =512
   //reg start ;
  //wire done;
  wire [31:0] re ;
 // reg [3:0] A,B;
  risc_processor rPV ( .clk(clk) ,.wrt_ins(wrt_ins) ,  .wrt_En(wrt_en) , .inst_add(instr_ad) , .value(re) ,.clr(clr)
);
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
 #10  instr_ad = 7 ; wrt_ins = 8'h50;
 #10  instr_ad = 6 ; wrt_ins = 8'h80;
 #10  instr_ad = 5 ; wrt_ins = 8'h40;
 #10  instr_ad = 4 ; wrt_ins = 8'h00;
 
 // 01010 0 0010 0000 0001 0..14 times..1100 r2 - r1 N

 #10  instr_ad = 11; wrt_ins = 8'h54;
 #10  instr_ad = 10; wrt_ins = 8'hC0;
 #10  instr_ad = 9 ; wrt_ins = 8'h00;
 #10  instr_ad = 8 ; wrt_ins = 8'h01;

 //01010 1 0011 0000 00000..14 times..0000 r3 - 2 / r : 0
 #10  instr_ad = 15 ; wrt_ins = 8'hA0;
 #10  instr_ad = 14 ; wrt_ins = 8'h00;
 #10  instr_ad = 13 ; wrt_ins = 8'h00;
 #10  instr_ad = 12 ; wrt_ins = 8'h01;
 //10100 0 0000 0000 0000 000..14 times.. 00001    b.loop
 #10  instr_ad = 19 ; wrt_ins = 8'h0C;
 #10  instr_ad = 18 ; wrt_ins = 8'h44;
 #10  instr_ad = 17 ; wrt_ins = 8'h00;
 #10  instr_ad = 16 ; wrt_ins = 8'h01;

 // 00001 1  0001 0001 000.14time sub

 #10  instr_ad = 23 ; wrt_ins = 8'h80;
  #10  instr_ad = 22 ; wrt_ins = 8'h0C;
  #10 instr_ad = 21 ; wrt_ins = 8'h40;
 #10 instr_ad = 20 ; wrt_ins = 8'h00; 
// 10000 0 0000 0011 0001  ..16 times 00 // comp 
  #10  instr_ad = 27; wrt_ins = 8'h90;
  #10  instr_ad = 26; wrt_ins = 8'h00;
  #10  instr_ad = 25 ; wrt_ins = 8'h00;
  #10  instr_ad = 24 ; wrt_ins = 8'h06;

// 10010 0 0000 0001 111..16 times 100 /beq skip amount 

 #10  instr_ad = 31; wrt_ins = 8'h29;
 #10  instr_ad = 30; wrt_ins = 8'h08;
 #10  instr_ad = 29 ; wrt_ins = 8'h40;
 #10  instr_ad = 28 ; wrt_ins = 8'h00;
 
 // 00101 0 0100 0010 0001..16 times 00  rem 
 #10  instr_ad = 35 ; wrt_ins = 8'h84;
  #10  instr_ad = 34 ; wrt_ins = 8'h10;
  #10 instr_ad = 33 ; wrt_ins = 8'h00;
 #10 instr_ad = 32 ; wrt_ins = 8'h00; 
// 10000 1 0000 0100 00 ..16 times 00 // comp 
  #10  instr_ad = 39 ; wrt_ins = 8'h9F; 
  #10  instr_ad = 38 ; wrt_ins = 8'hFF;
  #10  instr_ad = 37 ; wrt_ins = 8'hFF;
  #10  instr_ad = 36  ; wrt_ins = 8'hFB; 

// 10011 1 1111 1111 1111..16 times 1011 /bgt skip amn 
#10  instr_ad = 43 ; wrt_ins = 8'h54;
#10  instr_ad = 42 ; wrt_ins = 8'h00;
#10  instr_ad = 41 ; wrt_ins = 8'h00;
#10  instr_ad = 40 ; wrt_ins = 8'h00;

// 01010 1 0000 0000 00 .0.14 times 0 10 0 rd rs1 rs2 imm 
#10  instr_ad = 47 ; wrt_ins = 8'hA0;
 #10  instr_ad = 46 ; wrt_ins = 8'h00;
 #10  instr_ad = 45 ; wrt_ins = 8'h00;
 #10  instr_ad = 44 ; wrt_ins = 8'h02;
 //10100 0 0000 0000 0000 000..14 times.. 00001    b.loop
#10  instr_ad = 51 ; wrt_ins = 8'h54;
#10  instr_ad = 50 ; wrt_ins = 8'h00;
#10  instr_ad = 49 ; wrt_ins = 8'h00;
#10  instr_ad = 48 ; wrt_ins = 8'h01;

// 01010 1 0000 0000 0000 .0.14 times 0 10 0 rd rs1 rs2 imm 
#3 wrt_en = 0;
#1 clr = 1;
#1 clk = 1 ;
#1 clr = 0 ;
repeat(1092)begin
  #5 clk = ~ clk ; //0-251 clk 1 ,256 clk 0
end
 //#1300 $finish;
  end
  
  //always #5 clk = ~clk;
  
  //always #5 clk2 = ~clk2;
  
  
  
  
initial
    begin
      $dumpfile (" risc_processor_prime.vcd");//file name to be storejavascript:void(0)
      $dumpvars(0,riscProcessor_prime_test);
    end
 always @(posedge clk) begin
  $display("Time=%0t : re=%d ,%h,%h,%d,%h,%h,%h,%h,%h,%h,%h,%h",$time ,rPV.Re.regf[0] ,
   rPV.instruc ,
   rPV.IF.pc_f,
  rPV.Re.regf[0] ,
   rPV.EX.opEA , 
   rPV.EX.AU.div.D_C.state ,
   rPV.EX.Alu_r ,
 // SP.EX.branchPC,
  rPV.EX.AU.div.D_D.reg_MSB.A,
  //SP.OD.branch_target,
  rPV.EX.isComp,
//  SP.EX.operation_sel ,
  rPV.EX.AU.div.D_C.enter ,//writ_add
  rPV.EX.AU.div.D_C.sign
//SP.WB.writ_add,
  , rPV.EX.AU.div.D_D.w1);//23,12,12,23+12,23+12+12
end
 //
endmodule