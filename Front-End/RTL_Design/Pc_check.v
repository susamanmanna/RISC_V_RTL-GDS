`include"reg_comp.v" 
module Pc_hitmiss (pc_in,pc_st,have);
input [8:0] pc_in,pc_st ;
output have ;
wire h1,h2,h;
wire x8 ;
reg_com R1c(.val1(pc_in[3:0]),.val2(pc_st[3:0]),.isEq(h1));
reg_com R2c(.val1([7:4]),.val2(pc_st[7:4]),.isEq(h2));   
xnor x8a (x8,pc_in[8],pc_st[8]) ;
or o1 (h,h1,h2);
or o2 (have,h,x8 );     
endmodule

