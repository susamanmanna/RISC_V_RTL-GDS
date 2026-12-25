 //`include "Alu_adder32(CLA).v"
 //`include "Alu_subtr(_cla).v"
 //`ifndef Alu_divis32_withcla_V
//`define Alu_divis32_withcla_V
`include "adder32.v"
//`include "sub32.v"
  module mux(in1,in2,out,sel);
    input [31:0] in1,in2;
  input sel;
    output [31:0] out;
  assign out=sel ? in2 :in1;
endmodule
 
module mux1(in1,in2,out,sel);
    input in1,in2;
  input sel;
    output  out;
  assign out=sel ? in2 :in1;
endmodule

module register_op (clr,clk,ld,shft,div_to,v1,N0,enter,A);
   parameter N=4;
 
  input clk,clr,ld,shft,enter;
  input[N-1:0] div_to;
  output reg[N-1:0] A;
  output wire v1;//output reg v1 ;
 input N0; // quosent entry value
 
 assign v1 = A[N-1];  // 
  //v1<=A[N-1];//[  ]</--\[]
  always @(posedge clk)
    begin
      if(clr)
        A<= 0;
      else if(ld)
        A<=div_to;
      else if(shft)
        begin
          // A<={A[N-2:0],}; //  A <= {A[N-1], A[N-1:1]};
          A<=A<<1;
        end
      else if(enter) 
        begin
          A[0]<=N0;// shifting 
        //end
      //else if(enter) A[0] <= N0 ;// entering QUOSIENT 
        end
    end
endmodule
module register_op_MSB (clr,clk,ld,shft,data_in,A,Div_shft,sign);
   parameter N=5;
 
  input clk,clr,ld,shft;
  input[N-1:0] data_in;
  output reg[N-1:0] A;
 input wire Div_shft;
 output wire sign ;
  
  assign sign = A[N-1];
  
  always @(posedge clk)
    begin
      if(clr)
        A<=0;
      else if(ld)
        
        A<=data_in;
      else if(shft)
        begin
          A <= A<<1;
        end
      if (shft)
        A[0]<=Div_shft;
    end
  
endmodule
      
module register (clr,clk,ld,div_by,A);
  parameter N=32;
  input clk,clr,ld;
  input[N-1:0] div_by;
  output reg[N-1:0] A;
 
 
  always @(posedge clk)
    begin
      if(clr)
        A<=0;
      else if(ld)
        A<=div_by;
    end
endmodule
module  divider_dat(clk,clr,div_to,div_by,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,curr_bit,A_vs_S,enter,sign,div_res_q,div_rem);//half data path
  input clk,clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,enter;
  input [31:0]div_to,div_by;
  input A_vs_S;
  input curr_bit;
  output sign;
  output [31:0] div_res_q ;
  output [31:0] div_rem ;
  //output [63:0]result ;
  reg end_n;
  wire [31:0]a;
  wire [32:0] b,c;
  wire LSB_N;
  wire [32:0] f;
  wire [31:0] div_op ;
  wire [31:0] wh;
  wire [15:0] w0;
   wire [7:0] w1 ;
   wire [3:0] w2 ;
   wire [1:0] w3 ;
 wire s;
 assign div_res_q = div_op ;// {b[31:0]}
 assign div_rem = b[31:0] ;
//assign result ={b[31:0]};
  wire in ;
 //ssign in =1'b0 ;
  wire l;
 // assign l = 1'b0 ;
  wire p;
  assign c[32]= p^l^b[32] ; // an be form instance 
  register  #(.N(32)) reg_M (.clr(clr),.clk(clk),.ld(ld_M),.div_by(div_by),.A(a)); // M =short
  register_op_MSB #(.N(33)) reg_MSB (.clr(clr),.clk(clk),.ld(ld_MSB),.shft(shft_MSB),.data_in(c),.A(b),.Div_shft(LSB_N),.sign(sign));
  register_op #(.N(32)) reg_N (.clr(clr),.clk(clk),.ld(ld_N),.shft(shft_N),.div_to(div_to),.N0(curr_bit),.v1(LSB_N),.enter(enter),.A(div_op));
 
  CarryLookAhead_adder mul_adder (.A(wh),.B(b[31:0]),.sum(c[31:0]),.carry_out(l),.carry_in(in));  
  mux M(.in1(f[31:0]),.in2(a),.out(wh),.sel(A_vs_S));
 
   
 
  assign p = f[32]&in ;
 
genvar t;
generate for (t=0;t<32;t=t+2)
    begin 
and s_n1 (w0[t/2],f[t],f[t+1]) ; // here i used div to generate  to evaluate ,but no divider will generate   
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
nand s_n5 (f[32],w3[0],w3[1]) ;

genvar i ;
  generate 
    for(i=0;i<32;i=i+1)
    begin
      inverter_s inver  (.a(a[i]),.y(f[i])) ;
    end 
  endgenerate
 inverter_s invert  (.a(A_vs_S),.y(in)) ;
  endmodule
module divider_contr (clk,clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,start,curr_bit,A_vs_S,enter,sign,done);
input clk,start,sign;
output reg clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,done,A_vs_S,curr_bit,enter;
  
  
  reg  [3:0] state;
  reg [5:0] count;
  parameter K=32;// no of operation 1st time,2nd time ,3rd time,4th time
  parameter s0=3'b000,s1=3'b001,s2=3'b010,s3=3'b011,s4=3'b100,s5=3'b101,s7=3'b111,s8=4'b1000,s_add_sub=4'b0110;// 1'd_value not allowed
  
  always @(posedge clk)
    begin
      case (state)
       s0:
          if(start)
            begin 
              clr<=1'b1;
              done<=1'b0;
              state<=s1;
        end
        else
          state<=s0;
        s1:
          begin
          clr<=0;
        count<=0;
            ld_M<= 0;
            enter<=0;
            ld_N<=0;
            ld_MSB<=0;
            
            shft_MSB<=0;
            shft_N<=0;
            state<=s2;
            curr_bit<=0;
            
          end
        s2:// enter mul1
          begin
            ld_N<= 1;
          ld_M<=1;
        state<=s4;
          end
       /* s3://enter mul2
          begin
          ld_M<=0;
            ld_N<=1;
            
            state<=s4;
          end */
      s4: begin //shifting 
      enter<=0;
        ld_M<=0;
        ld_N<= 0;
        ld_MSB<=0;
        if (count==K)
          begin
          state<=s7;
          done <= 1 ;
          end
        else begin
              state<=s5; 
           //
          ld_MSB<=0;
          shft_MSB<=1;
        shft_N<=1;
        count<=count+1;
        end
          end
        s5: //S5 direct to sub and off  shift 
          begin
            shft_MSB<=0;
        
              A_vs_S<=0;
               // state<=s7;   
            shft_N<=0; 
          // A_vs_S<=0;
            ld_MSB<=1;
            state<= s_add_sub;
            end
        s_add_sub://s6 decision for add or skip
          begin
             enter<=1;
            if(sign) begin  
           A_vs_S<=1;

              state<=s4;             
              curr_bit<= 0;
            end
            else
              begin
              ld_MSB <= 0;
                curr_bit<= 1;
                state<=s4;
              end
          end
       
        //s6
          
            s7:
              begin
                shft_MSB<=0;
        shft_N<=0;
                ld_MSB<=0;
             done<=0;
                if(start)
                  state<=s0;
                else
                  state<=s7;
              end
        default:
          state<=s0;
          endcase 
    end
endmodule
 
module divider(clk,clk2,start,done,div_to,div_by,dv_remainder,dv_quotient);
  input clk,clk2,start;
  //input clk2;
  input [31:0] div_to,div_by;
  output [31:0]dv_remainder,dv_quotient ;
  output done;
  wire clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,last_bit,a_or_sub,enter,sign;
  divider_dat D_D (.clk(clk2),.clr(clr),.div_to(div_to),.div_by(div_by),.ld_M(ld_M),.ld_N(ld_N),.ld_MSB(ld_MSB),.shft_MSB(shft_MSB),.shft_N(shft_N),.curr_bit(last_bit),.A_vs_S(a_or_sub),.enter(enter),.sign(sign),.div_res_q(dv_quotient),.div_rem(dv_remainder));
  divider_contr D_C (.clk(clk),.clr(clr),.ld_M(ld_M),.ld_N(ld_N),.ld_MSB(ld_MSB),.shft_MSB(shft_MSB),.shft_N(shft_N),.start(start),.curr_bit(last_bit),.A_vs_S(a_or_sub),.done(done),.enter(enter),.sign(sign));
endmodule

//`endif 