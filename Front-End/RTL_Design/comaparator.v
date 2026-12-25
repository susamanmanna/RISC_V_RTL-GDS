//`include "Alu_or32.v"
 //`ifndef comparator_V
//`define comparator_V
module orr(a,b,c) ;
input a ,b ;
output c ;
assign c = a| b ;
endmodule
module comarator_eq (val,isEq,nteq);
   input [31:0] val ;
   output wire isEq ;
   wire [15:0] w0;
   wire [7:0] w1 ;
   wire [3:0] w2 ;
   wire [1:0] w3 ;
   wire w4 ;
   output wire nteq ;
   genvar i;
generate for (i=0;i<32;i=i+2)
    begin 
orr O_r (.a(val[i]),.b(val[i+1]),.c(w0[i/2])) ; // here i used div to generate  to evaluate ,but no divider will generate   
end 
endgenerate 
genvar n;
generate for (n=0;n<16;n=n+2)
    begin 
orr O_r (.a(w0[n]),.b(w0[n+1]),.c(w1[n/2])) ;
end 
endgenerate 
genvar q;
generate for (q=0;q<8;q=q+2)
    begin 
orr O_r (.a(w1[q]),.b(w1[q+1]),.c(w2[q/2])) ;
end 
endgenerate 
genvar r;
generate for (r=0;r<4;r=r+2)
    begin 
orr O_ru2 (.a(w2[r]),.b(w2[r+1]),.c(w3[r/2])) ;
end 
endgenerate 
orr O_r (.a(w3[0]),.b(w3[1]),.c(w4)) ;
assign nteq = w4 ;
assign isEq = ~ w4 ;
endmodule
//`endif 