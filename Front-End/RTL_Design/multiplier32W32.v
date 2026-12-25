`include "adder32.v"
`include "sub32.v"
module mux1_mul (in1,in2,out,sel);
    input in1,in2;
  input sel;
    output wire out;
  assign out=sel ? in2 :in1;
endmodule
    module mux_mul(in1,in2,out,sel);
    input [31:0] in1,in2;
  input sel;
    output [31:0] out;
  assign out=sel ? in2 :in1;
endmodule
module register_op_mul (clr,clk,ld,shft,by_mul,v1,N0,N_1,res_op);
   parameter N=32;
 output wire [31:0]res_op;

  input clk,clr,ld,shft,v1;
  input[N-1:0] by_mul;
  reg[N:0] A;
  assign res_op = A[N:1];
 output N0,N_1;
  assign N0 = A[1];
  assign N_1 = A[0];
  always @(posedge clk)
    begin
      if(clr)
        A<= 0;
      else if(ld)
        A[N:1]<=by_mul;
      else if(shft)
        begin
        A<=A>>1;//1st shifting 
        end
      if(shft) A[N] <=v1;//then updatation of MSB bit at differnent not synchroniously due to race around 
    end
endmodule 

module register_op_MSB_mul (clr,clk,ld,shft,data_in,A,A0);
   parameter N=33;
 
  input clk,clr,ld,shft;
  input[N-1:0] data_in;
  output reg[N-1:0] A;
 output  A0;
  
  assign A0 = A[0];
  
  always @(posedge clk)
    begin
      if(clr)
        A<=9'b000000000;
      else if(ld)
        
        A<=data_in;
      else if(shft)
        
          A <= {A[N-1], A[N-1:1]}; // help taken although know but why below operation not happend still confused
        /*A<=A>>1;//here  ASR no happened so extra operation include
        end
      if(shft) 
          A[4] <=A[3];//extra operation for arithmetic shift */
    
    end
endmodule
      
module register_mul (clr,clk,ld,mul_to,A);
  parameter N=32;
  input clk,clr,ld;
  input[N-1:0] mul_to;
  output reg[N-1:0] A;
 
 
  always @(posedge clk)
    begin
      if(clr)
        A<=0;
      else if(ld)
        A<=mul_to;
    end
endmodule

module  multiplier_dat(clk,clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,prev_bit,curr_bit,A_vs_S, by_mul,mul_to,result);//half data path
  input clk,clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N;
  input [31:0]by_mul,mul_to;
  input A_vs_S;
  output prev_bit,curr_bit;
  output [63:0] result ;
  reg end_n;
  wire [31:0]res_op ;
  wire [31:0]a;
  wire [32:0] b,c;
 // wire [32:0] S,A;
  wire [32:0] f;
  wire [31:0] wh;
  wire l;
  wire p;
  assign result ={b[31:0],res_op} ;
  assign c[32]=p^l^b[32];
  wire MSB_0;
  wire in ;
  //assign in =1'b0 ;
  wire [15:0] w0;
   wire [7:0] w1 ;
   wire [3:0] w2 ;
   wire [1:0] w3 ;
  register_mul #(.N(32)) reg_M (.clr(clr),.clk(clk),.ld(ld_M),.mul_to(mul_to),.A(a));
  //twOs_compleme  twoco (.a(a),.c(f));
  register_op_MSB_mul #(.N(33)) reg_MSB (.clr(clr),.clk(clk),.ld(ld_MSB),.shft(shft_MSB),.data_in(c),.A(b),.A0(MSB_0));
  register_op_mul #(.N(32)) reg_N (.clr(clr),.clk(clk),.ld(ld_N),.shft(shft_N),.by_mul(by_mul),.v1(MSB_0),.N0(curr_bit),.N_1(prev_bit),.res_op(res_op));
  CarryLookAhead_adder mul_adder (.A(wh),.B(b[31:0]),.sum(c[31:0]),.carry_out(l),.carry_in(in));  
  //adder  summ (.A(a),.B(b),.C(A));
 // sub  subtract (.A(a),.B(b),.C(S)); 
  mux_mul M(.in1(f[31:0]),.in2(a),.out(wh),.sel(A_vs_S));
  assign p = f[32]&in ;
 // mux1_mul Mx(.in1(f[32]),.in2(in),.out(p),.sel(A_vs_S));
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
 inverter_s inver  (.a(A_vs_S),.y(in)) ;
  endmodule // register_op_mul (clr,clk,ld,shft,by_mul,v1,N0,N_1);

module multiplier_contr (clk,clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,start,current_bit,prev_bit,A_vs_S,D,st,ti);
input clk,start,current_bit,prev_bit;
output reg clr,ld_M,ld_N,ld_MSB,shft_MSB,shft_N,A_vs_S;
reg done_by_controller ;
  output wire [5:0] st ;
  
  output wire D;
 output  wire ti ;
  
  assign D = done_by_controller ;
  parameter K=32;// no of operation 1st time,2nd time ,3rd time,4th time
  parameter s0=4'b0000,s1=4'b0001,s2=4'b0010,s3=4'b0011,s4=4'b0100,s5=4'b0101,s7=4'b0111,s6=4'b0110,s_first=4'b1000,s_add_sub=4'b1001;// 1'd_value not allowed
  
  reg  [3:0] state;
  assign ti = (state[1]&state[0]);//stATE 7 all not need to s
  reg [6:0] count;
  assign st = count[5:0] ;

  initial begin
    state = 4'b0000;
    done_by_controller = 1'b0;
    clr = 1'b0;
    ld_M = 1'b0;
    ld_N = 1'b0;
    ld_MSB = 1'b0;
    shft_MSB = 1'b0;
    shft_N = 1'b0;
    A_vs_S = 1'b0;
    count = 7'b0000000;
  end
  
  always @(posedge clk)
    begin
      /*done_by_controller <= 1'b0;  // Default: clear each cycle
      clr <= 1'b0;
      ld_M <= 1'b0;
      ld_N <= 1'b0;
      ld_MSB <= 1'b0;
      shft_MSB <= 1'b0;
      shft_N <= 1'b0;
      A_vs_S <= 1'b0; */
      case (state)
        s0:
          if(start)
            begin 
              clr<=1'b1;
            done_by_controller <=1'b0;
              state<=s1;
        end
        else
          state<=s0;
        s1:
          begin
          clr<=0;
        count<=0;
            ld_M<=0;
            ld_N<=0;
            ld_MSB<=0;
            shft_MSB<=0;
            shft_N<=0;
            state<=s2;
            
          end
        s2:// enter mul1
          begin
          ld_M<=1;
            ld_N<=1 ;
        state<=s_first;
          end
        /*s3://enter mul2
          begin
          ld_M<=0;
            ld_N<=1;
            
            state<=s_first;
          end */
        s_first://
          begin
            
            ld_N<=0;
            ld_M<=0 ;
            shft_MSB<=0;
            shft_N<=0;
            if(current_bit==1)
              begin
                A_vs_S<=0;
              state<=s5;
          end
        else
          state<=s6;
          end
        
        s_add_sub://s9
          begin//1
            ld_N<=0;
            shft_MSB<=0;
            shft_N<=0;
            if(count == K )
              begin//2
                if(prev_bit==1)
               begin//3
                A_vs_S<=1; 
            state<=s5;
               end//3
                else
               done_by_controller <=1 ;
                  state<=s7;
                   //shft_N<=0;// again not need to give
               end //2
            else
                 begin//4
                    if((current_bit^prev_bit)==0)
                 
                  begin//5
                    state<=s6;
                  end//5
               else if(current_bit==0||prev_bit==1)
              begin//6
              A_vs_S<=1;
                state<=s5;
              end//6
             
                  else if(current_bit==1||prev_bit==0)
                 begin//7
              A_vs_S<=0;
                state<=s5;
              end//7
                    
                   /* else if (current_bit==0||prev_bit==0)
                  state<=s6;
                    else if(current_bit==1 || prev_bit==1)
                      state<=s6;*/
                 end//4
            
          end//1
      
        s5:// loading the upper most value 
         begin
          if(count == K) begin
           
              state<=s7; 
               done_by_controller <=1 ;
              end
            else begin
          state<=s6;    // further more optimization possible mean state minimize 
            end
          ld_MSB<=1;
        
          end
        s6://shifting
          begin
            
              state<=s_add_sub; 
            ld_MSB<=0;
          shft_MSB<=1;
        shft_N<=1;
        count<=count+1;
          end
          
          
            s7: 
              begin
                shft_MSB<=0;
        shft_N<=0;
        done_by_controller <=1 ;
                ld_MSB<=0;
             
                  state<=s0;
              end
        default:
          state<=s0;
          endcase     
    end
   // assign don = (state == s7) ;
 
endmodule
 
module multipler(
    input clk,
    input clk2,
    input start,
    output mul_holy ,
    output comp ,
    input [31:0] mul_to,
    input [31:0] by_mul,
   
    output [63:0] resul ,
   output  wire [5:0] sti,
output ti 
);

//wire c ;
  
  //assign mul_holy = (~(sti[3]) & (sti[2]) & (sti[1]) & (sti[0] )) ;
  wire clr, ld_M, ld_N, ld_MSB, shft_MSB, shft_N, last_bit, old_bit, a_or_sub;
  wire done_internal;
wire high;
assign high = 1'b0 ;
wire low ;
assign low = 1'b1 ;
assign comp = done_internal ;
 //1 1 0 0 
  multiplier_dat MD (.clk(clk2),.clr(clr),.mul_to(mul_to),.by_mul(by_mul),.ld_M(ld_M),.ld_N(ld_N),.ld_MSB(ld_MSB),.shft_MSB(shft_MSB),.shft_N(shft_N),.prev_bit(old_bit),.curr_bit(last_bit),.A_vs_S(a_or_sub),.result(resul));
  multiplier_contr MC (.clk(clk),.clr(clr),.st(sti),.ld_M(ld_M),.ld_N(ld_N),.ld_MSB(ld_MSB),.shft_MSB(shft_MSB),.shft_N(shft_N),.start(start),.current_bit(last_bit),.prev_bit(old_bit),.A_vs_S(a_or_sub),.D(done_internal),.ti(ti));


endmodule














 