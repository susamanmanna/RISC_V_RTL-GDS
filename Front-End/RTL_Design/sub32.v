`ifndef sub32_V
`define sub32_V
`include "adder32.v"
module inverter_s (a,y);
  input a;
  output wire y ;
  assign y = ~a ;
endmodule 

module zero_check (input [31:0] twoco,output wire rs);
wire [15:0] w0;
   wire [7:0] w1 ;
   wire [3:0] w2 ;
   wire [1:0] w3 ;
genvar t;
generate for (t=0;t<32;t=t+2)
    begin 
and s_n1 (w0[t/2],twoco[t],twoco[t+1]) ; // here i used div to generate  to evaluate ,but no divider will generate   
end 
endgenerate 
genvar n;
generate for (n=0;n<16;n=n+2)
    begin 
and s_n2 (w1[n/2],w0[n],w0[n+1]) ;
end 
endgenerate 
genvar q;
generate for (q=0;q<8;q=q+2)
    begin 
and s_n3  (w2[q/2],w1[q],w1[q+1])  ;
end 
endgenerate 
genvar r;
generate for (r=0;r<4;r=r+2)
    begin 
and s_n4  (w3[r/2],w2[r],w2[r+1])  ;
end 
endgenerate 
nand s_n5 (rs,w3[0],w3[1]) ;

endmodule

module subtractor(val1,val2,result);

  input [31:0] val1,val2 ;
  output [32:0] result ;
  wire [32:0] twoco ;
 wire internal_carry ;
  wire carryin ;
  
  // wire w4 ;
  assign carryin = 1'b1 ;// can be explicitly given from exxternallty 
 // wire val1_msb;
 // assign val1_msb =1'b0;
  wire [31:0] twosA ;
genvar i ;
  generate 
    for(i=0;i<32;i=i+1)
    begin
      inverter_s inver  (.a(val2[i]),.y(twoco[i])) ;
    end 
  endgenerate
  genvar t ;
  generate 
    for(t=0;t<32;t=t+1)
    begin
      inverter_s inver  (.a(val1[t]),.y(twosA[t])) ;
    end 
  endgenerate
  CarryLookAhead_adder AA (.A(val1),.B(twoco[31:0]),.sum(result[31:0]),.carry_out(internal_carry),.carry_in(carryin));
 // twOs_compleme twCOM (.a(val2),.c(twoco));
 // sum S(.a(val1_msb),.b(twoco[32]),.C_in(internal_carry),.sum(result[32]));
 wire rev_ic = ~ internal_carry ;
wire Zero_ntL ;
and A (Zero_ntL,nzA,rev_ic) ;
or orr(result[32],zA,Zero_ntL) ;
wire nzA ;
  // zero_check z(.twoco(twoco[]),.rs(twoco[32])); // zb
 zero_check zt(.twoco(twosA),.rs(nzA)); 
 wire zA = ~ nzA ;
endmodule
   `endif
   
