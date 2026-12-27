`include"reg_comp.v" 
module if_sub(a,c,xi); 
input [1:0] a;
output [1:0]c ;
input xi ;
//wire t ;
wire d  ;
assign c[0] = a[0]^xi;
assign d = ~a[0]&xi ;
assign c[1] = a[1]^d ;
endmodule
module branch_predictor (bt_EX,clk,clr, bTake ,br_insID,br_insEX,pcupdt,pcst, pc_i, ht, bran_PC, pred_n,pred_index,jumping_str,initi,pc_inEx); // branch ins or not , branch tske = 
input bt_EX , clk, clr , ht ,br_insID, pcupdt ;
output bTake ;
 output reg [1:0] pred_index ;
 input br_insEX ;
 input [1:0] pred_n,initi ;
output reg [8:0]pcst ;
input [8:0] bran_PC ,pc_i,pc_inEx;
output reg [8:0] jumping_str ;
reg [1:0] predictor_st ;
//wire lk = br_insID & ~ht ;

assign bTake = predictor_st[1] ;
wire  [1:0] re, gl ;
wire t = (~pred_n[1] & pred_index[1])|(~(pred_n[1] ^ pred_index[1]) & (pred_index[0] | ~pred_n[0])) ;// ~(~pred_index & pred_n)
if_sub is (.a(pred_index),.c(re),.xi(t)); 
 assign gl[0] = re[0] | ht ;
 assign gl[1] = re[1] | ht ;  
parameter snt= 2'b00 , wnt = 2'b01 , wt = 2'b10 , st = 2'b11 ;
wire pred_in = pred_index[0] & pred_index[1] ;
wire xt = pcupdt & pred_in ;
wire pred_upd = br_insEX & pred_in ; //
always @(posedge clk) begin
if(clr)
predictor_st <= wnt ;
else if(pred_upd)
//else if(lk)
//pcst <= pc_i ; 
    begin
      case (predictor_st)
snt : if(bt_EX)
predictor_st <= wnt ;
wnt : if(bt_EX)
 predictor_st <= wt ;
 else
 predictor_st <= snt ;
 wt : if(bt_EX)
 predictor_st <= st ;
 else
 predictor_st <= wnt ;
 st :
 if(~bt_EX)
 predictor_st <= wt ;

      endcase
    end
end
    always @(posedge clk ) begin
      if(clr) begin
     pred_index <= initi ;
     pcst <= 9'b000000000 ;

      end
   else if(br_insID)
      pred_index <= gl ;
     if(xt) // branch next then not update 
      begin
      jumping_str <= bran_PC ;
      pcst <= pc_inEx ; 
     
      end
    end
/*
always @(posedge clr ) begin
predictor_st <= wnt ;
pcst <= 9'b000000000 ;
 pred_index <= initi ;
end
*/
endmodule
module branch_predictor2 (bt_EX,clk,clr, bTake ,br_insID,br_insEX,pcupdt,pcst, pc_i, ht, bran_PC, pred_n,pred_index,jumping_str,initi,pc_inEx); // branch ins or not , branch tske = 
input bt_EX , clk, clr , ht ,br_insID, pcupdt ;
output bTake ;
 output reg [1:0] pred_index ;
 input br_insEX ;
 input [1:0] pred_n,initi ;
output reg [8:0]pcst ;
input [8:0] bran_PC ,pc_i,pc_inEx;
output reg [8:0] jumping_str ;
reg [1:0] predictor_st ;
//wire lk = br_insID & ~ht ;

assign bTake = predictor_st[1] ;
wire  [1:0] re, gl ;
wire t = (~pred_n[1] & pred_index[1])|(~(pred_n[1] ^ pred_index[1]) & (pred_index[0] | ~pred_n[0])) ;// ~(~pred_index & pred_n)
if_sub is (.a(pred_index),.c(re),.xi(t)); 
 assign gl[0] = re[0] | ht ;
 assign gl[1] = re[1] | ht ;  
parameter snt= 2'b00 , wnt = 2'b01 , wt = 2'b10 , st = 2'b11 ;
wire pred_in = pred_index[0] & pred_index[1] ;
wire xt = pcupdt & pred_in ;
wire pred_upd = br_insEX & pred_in ; //
always @(posedge clk)
if(pred_upd)
//else if(lk)
//pcst <= pc_i ; 
    begin
      case (predictor_st)
snt : if(bt_EX)
predictor_st <= wnt ;
wnt : if(bt_EX)
 predictor_st <= wt ;
 else
 predictor_st <= snt ;
 wt : if(bt_EX)
 predictor_st <= st ;
 else
 predictor_st <= wnt ;
 st :
 if(~bt_EX)
 predictor_st <= wt ;

      endcase

    end
    always @(posedge clk ) begin
      if(br_insID)
      pred_index <= gl ;
     if(xt) // branch next then not update 
      begin
      jumping_str <= bran_PC ;
      pcst <= pc_inEx ; 
     
      end
    end

always @(posedge clr ) begin
predictor_st <= wnt ;
pcst <= 9'b000000000 ;
 pred_index <= initi ;
end

endmodule
module Pc_hitmiss (pc_in,pc_st,have);
input [8:0] pc_in,pc_st ;
output have ;
wire h1,h2,h; 
wire x8 ;
reg_com R1c(.val1(pc_in[3:0]),.val2(pc_st[3:0]),.isEq(h1));
reg_com R2c(.val1(pc_in[7:4]),.val2(pc_st[7:4]),.isEq(h2)); 
  
xnor x8a (x8,pc_in[8],pc_st[8]) ;
and a1 (h,h1,h2);
and o2 (have,h,x8 );     
endmodule

module branch_prediction  ( pc_in ,branchPC ,
clk ,br_ins , btkEX , clr , pred_PC , b_pred ,h,pc_inEx 
);
input [8:0] pc_in ,branchPC,pc_inEx;
input clk ,br_ins;
// output wire [8:0] jg ;
input btkEX , clr;
output [8:0] pred_PC ;
output b_pred ,h;
wire bt1, bt2,bt3,bt4;
wire [8:0]  pcst1 ,pcst3,pcst2,pcst4 ; // need to be clr at first & do updation acc 
wire h1 ,h2 ,h3 ,h4 ;
//reg [1:0] Bpred_chose ;
wire h12 , h34 ;
or o1 (h12,h1,h2);
or o2 (h34,h3,h4) ;
or o3 (h,h12,h34) ;
reg br_insEx ;
wire [8:0] js1 ,js2 ,js3,js4 ;

wire [8:0]jt1 ,jt2,jt3,jt4 ;
wire [8:0] j,jt ;
genvar i;
generate for (i=0;i<9;i=i+1)
    begin 
       // pred_PC[i] = ( js1[i] & h1 ) | ( js2[i] & h2 ) | ( js3[i] & h3 ) | (js4[i]& h4) ; 
and A1(jt1[i],js1[i],h1) ;
and A2 (jt2[i],js2[i],h2) ;
and A3 (jt3[i],js3[i],h3) ;
and A4 (jt4[i],js4[i],h4) ;
or o1 (j[i],jt1[i],jt2[i]) ;
or o2 (jt[i],jt3[i],jt4[i]) ;
or o (pred_PC[i],j[i],jt[i]) ;
end 
endgenerate

assign b_pred =  ( bt1 & h1 ) | ( bt2 & h2 ) | ( bt3 & h3 ) | (bt4 & h4) ;

wire [1:0] out ;
wire [1:0] yu1, yu2 , yu3, yu4  ;
assign out[0] = ( yu1[0] & h1 ) | ( yu2[0] & h2 ) | ( yu3[0] & h3 ) | (yu4[0]& h4) ; 
assign out[1] = ( yu1[1] & h1 ) | ( yu2[1] & h2 ) | ( yu3[1] & h3 ) | (yu4[1] &h4) ; 
wire pc_upd_tim = ~h & br_ins ; //taking next one will not be branch  and if so then not match  
reg pc_miss ;
always @(posedge clk ) begin
pc_miss <= pc_upd_tim ;
br_insEx <= br_ins ;
end

// jumping and predicted selected will be out when found 

 branch_predictor bpre1 (.bt_EX(btkEX),.clk(clk),.clr(clr),.bTake(bt1),.br_insID(br_ins),.br_insEX(br_insEx) ,.pcst(pcst1),.pc_i(pc_in),.ht(h1),.bran_PC(branchPC),.pred_n(out),.pred_index(yu1) ,.pcupdt(pc_miss),.jumping_str(js1),.initi(2'b00),.pc_inEx(pc_inEx));

 Pc_hitmiss pch1  (.pc_in(pc_in),.pc_st(pcst1),.have(h1));

branch_predictor bpre2 (.bt_EX(btkEX),.clk(clk),.clr(clr),.bTake(bt2),.br_insID(br_ins),.br_insEX(br_insEx),.pcst(pcst2),.pc_i(pc_in),.ht(h2),.bran_PC(branchPC),.pred_n(out),.pred_index(yu2),.pcupdt(pc_miss),.jumping_str(js2),.initi(2'b01),.pc_inEx(pc_inEx));
Pc_hitmiss pch2  (.pc_in(pc_in),.pc_st(pcst2),.have(h2));

branch_predictor bpre3 (.bt_EX(btkEX),.clk(clk),.clr(clr),.bTake(bt3),.br_insID(br_ins),.br_insEX(br_insEx),.pcst(pcst3),.pc_i(pc_in),.ht(h3),.bran_PC(branchPC),.pred_n(out),.pred_index(yu3), .pcupdt(pc_miss),.jumping_str(js3),.initi(2'b10),.pc_inEx(pc_inEx));
Pc_hitmiss pch3  (.pc_in(pc_in),.pc_st(pcst3),.have(h3));


 branch_predictor bpre4 (.bt_EX(btkEX),.clk(clk),.clr(clr),.bTake(bt4),.br_insID(br_ins),.br_insEX(br_insEx),.pcst(pcst4),.pc_i(pc_in),.ht(h4),.bran_PC(branchPC) ,.pred_n(out),.pred_index(yu4) ,.pcupdt(pc_miss),.jumping_str(js4),.initi(2'b11),.pc_inEx(pc_inEx));
Pc_hitmiss pch4  (.pc_in(pc_in),.pc_st(pcst4),.have(h4));
endmodule

