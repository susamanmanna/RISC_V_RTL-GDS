`ifndef reg_comp_V
`define reg_comp_V

module reg_com (val1,val2,isEq);
   input [3:0] val1 , val2 ;
   output wire isEq ;
  
   wire [1:0] w3 ;
   wire w4 ; 
   wire  [3:0] val ;
   assign val[0] = val1[0] ^ val2[0] ; // xor
    assign val[1] = val1[1] ^ val2[1] ; 
  assign val[2] = val1[2] ^ val2[2] ; 
      assign val[3] = val1[3] ^ val2[3] ;

    assign w3[0] = val[0] | val[1] ;
    assign w3[1] = val[2] | val[3] ;
    assign w4 = w3[0] | w3[1] ;
assign isEq = ~ w4 ;
endmodule
`endif 