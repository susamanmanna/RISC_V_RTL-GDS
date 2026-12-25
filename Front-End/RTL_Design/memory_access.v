 `ifndef memory_access_V
`define memory_access_
`include "Alu_barrel_shifter.v"
module regM (

);
    reg [31:0] rm ;
    
endmodule
module decoder32 (
    input  wire [4:0] a,
    output wire [31:0] y
);

assign y[0]  = ~a[4] & ~a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[1]  = ~a[4] & ~a[3] & ~a[2] & ~a[1] &  a[0];
assign y[2]  = ~a[4] & ~a[3] & ~a[2] &  a[1] & ~a[0];
assign y[3]  = ~a[4] & ~a[3] & ~a[2] &  a[1] &  a[0];
assign y[4]  = ~a[4] & ~a[3] &  a[2] & ~a[1] & ~a[0];
assign y[5]  = ~a[4] & ~a[3] &  a[2] & ~a[1] &  a[0];
assign y[6]  = ~a[4] & ~a[3] &  a[2] &  a[1] & ~a[0];
assign y[7]  = ~a[4] & ~a[3] &  a[2] &  a[1] &  a[0];

assign y[8]  = ~a[4] &  a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[9]  = ~a[4] &  a[3] & ~a[2] & ~a[1] &  a[0];
assign y[10] = ~a[4] &  a[3] & ~a[2] &  a[1] & ~a[0];
assign y[11] = ~a[4] &  a[3] & ~a[2] &  a[1] &  a[0];
assign y[12] = ~a[4] &  a[3] &  a[2] & ~a[1] & ~a[0];
assign y[13] = ~a[4] &  a[3] &  a[2] & ~a[1] &  a[0];
assign y[14] = ~a[4] &  a[3] &  a[2] &  a[1] & ~a[0];
assign y[15] = ~a[4] &  a[3] &  a[2] &  a[1] &  a[0];

assign y[16] =  a[4] & ~a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[17] =  a[4] & ~a[3] & ~a[2] & ~a[1] &  a[0];
assign y[18] =  a[4] & ~a[3] & ~a[2] &  a[1] & ~a[0];
assign y[19] =  a[4] & ~a[3] & ~a[2] &  a[1] &  a[0];
assign y[20] =  a[4] & ~a[3] &  a[2] & ~a[1] & ~a[0];
assign y[21] =  a[4] & ~a[3] &  a[2] & ~a[1] &  a[0];
assign y[22] =  a[4] & ~a[3] &  a[2] &  a[1] & ~a[0];
assign y[23] =  a[4] & ~a[3] &  a[2] &  a[1] &  a[0];

assign y[24] =  a[4] &  a[3] & ~a[2] & ~a[1] & ~a[0];
assign y[25] =  a[4] &  a[3] & ~a[2] & ~a[1] &  a[0];
assign y[26] =  a[4] &  a[3] & ~a[2] &  a[1] & ~a[0];
assign y[27] =  a[4] &  a[3] & ~a[2] &  a[1] &  a[0];
assign y[28] =  a[4] &  a[3] &  a[2] & ~a[1] & ~a[0];
assign y[29] =  a[4] &  a[3] &  a[2] & ~a[1] &  a[0];
assign y[30] =  a[4] &  a[3] &  a[2] &  a[1] & ~a[0];
assign y[31] =  a[4] &  a[3] &  a[2] &  a[1] &  a[0];

endmodule

module memory_b (
input[31:0] operand2 ,//str 
input rd_e , wrt_e ,clk ,
output reg [31:0] ld_result ); // why reg 

reg [31:0]data_sub_mem ;


always @(posedge clk) //begin 
    //if(~ stall) 
begin
    //if(isLd & (~isStall))
    if(rd_e)
 ld_result <= data_sub_mem; // it also can be into negative edge
end 
//end
always @(posedge clk ) begin
   // if(isSt & ~(ie sStall))
   if(wrt_e)
    data_sub_mem <= operand2 ;
end

endmodule 

module memory_b32(
input[31:0] operand2 ,//str 
input [31:0] aluResult_e ,
input rd_e , wrt_e ,clk ,
output wire [31:0] ld_result ); // why reg 

wire [31:0] dsel ;
wire [31:0] ld_p = {32{rd_e}} ;

wire [31:0] st_p = {32{wrt_e}} ;

wire [31:0] wrt_pe = st_p & dsel ;

// wire [31:0] dec ;
 wire [31:0]  ld_d0, ld_d1, ld_d2, ld_d3,
ld_d4, ld_d5, ld_d6, ld_d7,
ld_d8, ld_d9, ld_d10, ld_d11,
ld_d12, ld_d13, ld_d14, ld_d15,
ld_d16, ld_d17, ld_d18, ld_d19,
ld_d20, ld_d21, ld_d22, ld_d23,
ld_d24, ld_d25, ld_d26, ld_d27,
ld_d28, ld_d29, ld_d30, ld_d31;
Mux_32to_1 M32 (
.in0(ld_d0),.in1(ld_d1),.in2(ld_d2),.in3(ld_d3),
    .in4(ld_d4),.in5(ld_d5),.in6(ld_d6),
    .in7(ld_d7),.in8(ld_d8), .in9(ld_d9),.in10(ld_d10),
    .in11(ld_d11),.in12(ld_d12), .in13(ld_d13),.in14(ld_d14),.in15(ld_d15),
    .in16(ld_d16),.in17(ld_d17),.in18(ld_d18),
    .in19(ld_d19),.in20(ld_d20),
    .in21(ld_d21),.in22(ld_d22),.in23(ld_d23),
    .in24(ld_d24),.in25(ld_d25),.in26(ld_d26),
    .in27(ld_d27),.in28(ld_d28),
    .in29(ld_d29),.in30(ld_d30),.in31(ld_d31) ,
   .sel(aluResult_e[4:0]) ,.y(ld_result));
decoder32 d (.a(aluResult_e[4:0]) , .y(dsel)) ;

 memory_b ms0 (.operand2(operand2) , .rd_e(ld_p[0]) , .wrt_e(wrt_pe[0]) ,.clk(clk) , .ld_result(ld_d0) );
memory_b ms1 (.operand2(operand2) , .rd_e(ld_p[1]) , .wrt_e(wrt_pe[1]) ,.clk(clk) , .ld_result(ld_d1) );

memory_b ms2  (.operand2(operand2), .rd_e(ld_p[2]),  .wrt_e(wrt_pe[2]),  .clk(clk), .ld_result(ld_d2));
memory_b ms3  (.operand2(operand2), .rd_e(ld_p[3]),  .wrt_e(wrt_pe[3]),  .clk(clk), .ld_result(ld_d3));
memory_b ms4  (.operand2(operand2), .rd_e(ld_p[4]),  .wrt_e(wrt_pe[4]),  .clk(clk), .ld_result(ld_d4));
memory_b ms5  (.operand2(operand2), .rd_e(ld_p[5]),  .wrt_e(wrt_pe[5]),  .clk(clk), .ld_result(ld_d5));
memory_b ms6  (.operand2(operand2), .rd_e(ld_p[6]),  .wrt_e(wrt_pe[6]),  .clk(clk), .ld_result(ld_d6));
memory_b ms7  (.operand2(operand2), .rd_e(ld_p[7]),  .wrt_e(wrt_pe[7]),  .clk(clk), .ld_result(ld_d7));
memory_b ms8  (.operand2(operand2), .rd_e(ld_p[8]),  .wrt_e(wrt_pe[8]),  .clk(clk), .ld_result(ld_d8));
memory_b ms9  (.operand2(operand2), .rd_e(ld_p[9]),  .wrt_e(wrt_pe[9]),  .clk(clk), .ld_result(ld_d9));
memory_b ms10 (.operand2(operand2), .rd_e(ld_p[10]), .wrt_e(wrt_pe[10]), .clk(clk), .ld_result(ld_d10));
memory_b ms11 (.operand2(operand2), .rd_e(ld_p[11]), .wrt_e(wrt_pe[11]), .clk(clk), .ld_result(ld_d11));
memory_b ms12 (.operand2(operand2), .rd_e(ld_p[12]), .wrt_e(wrt_pe[12]), .clk(clk), .ld_result(ld_d12));
memory_b ms13 (.operand2(operand2), .rd_e(ld_p[13]), .wrt_e(wrt_pe[13]), .clk(clk), .ld_result(ld_d13));
memory_b ms14 (.operand2(operand2), .rd_e(ld_p[14]), .wrt_e(wrt_pe[14]), .clk(clk), .ld_result(ld_d14));
memory_b ms15 (.operand2(operand2), .rd_e(ld_p[15]), .wrt_e(wrt_pe[15]), .clk(clk), .ld_result(ld_d15));
memory_b ms16 (.operand2(operand2), .rd_e(ld_p[16]), .wrt_e(wrt_pe[16]), .clk(clk), .ld_result(ld_d16));
memory_b ms17 (.operand2(operand2), .rd_e(ld_p[17]), .wrt_e(wrt_pe[17]), .clk(clk), .ld_result(ld_d17));
memory_b ms18 (.operand2(operand2), .rd_e(ld_p[18]), .wrt_e(wrt_pe[18]), .clk(clk), .ld_result(ld_d18));
memory_b ms19 (.operand2(operand2), .rd_e(ld_p[19]), .wrt_e(wrt_pe[19]), .clk(clk), .ld_result(ld_d19));
memory_b ms20 (.operand2(operand2), .rd_e(ld_p[20]), .wrt_e(wrt_pe[20]), .clk(clk), .ld_result(ld_d20));
memory_b ms21 (.operand2(operand2), .rd_e(ld_p[21]), .wrt_e(wrt_pe[21]), .clk(clk), .ld_result(ld_d21));
memory_b ms22 (.operand2(operand2), .rd_e(ld_p[22]), .wrt_e(wrt_pe[22]), .clk(clk), .ld_result(ld_d22));
memory_b ms23 (.operand2(operand2), .rd_e(ld_p[23]), .wrt_e(wrt_pe[23]), .clk(clk), .ld_result(ld_d23));
memory_b ms24 (.operand2(operand2), .rd_e(ld_p[24]), .wrt_e(wrt_pe[24]), .clk(clk), .ld_result(ld_d24));
memory_b ms25 (.operand2(operand2), .rd_e(ld_p[25]), .wrt_e(wrt_pe[25]), .clk(clk), .ld_result(ld_d25));
memory_b ms26 (.operand2(operand2), .rd_e(ld_p[26]), .wrt_e(wrt_pe[26]), .clk(clk), .ld_result(ld_d26));
memory_b ms27 (.operand2(operand2), .rd_e(ld_p[27]), .wrt_e(wrt_pe[27]), .clk(clk), .ld_result(ld_d27));
memory_b ms28 (.operand2(operand2), .rd_e(ld_p[28]), .wrt_e(wrt_pe[28]), .clk(clk), .ld_result(ld_d28));
memory_b ms29 (.operand2(operand2), .rd_e(ld_p[29]), .wrt_e(wrt_pe[29]), .clk(clk), .ld_result(ld_d29));
memory_b ms30 (.operand2(operand2), .rd_e(ld_p[30]), .wrt_e(wrt_pe[30]), .clk(clk), .ld_result(ld_d30));
memory_b ms31 (.operand2(operand2), .rd_e(ld_p[31]), .wrt_e(wrt_pe[31]), .clk(clk), .ld_result(ld_d31));

endmodule
module memory_access(
 

input[31:0] operand2 ,//str 
input [31:0] aluResult_e , pc_E ,
input isLd_e ,isSt_e ,clk ,stall,is_write_e , isCall_E , input [3:0] rd_e ,  output
wire[31:0] ld_result ,output reg  is_write_M , isLdM , is_Call_M ,output reg [3:0] rd_M ,output reg [31:0] alu_result_M,pc_M); // why reg 

wire [31:0] dec ;
 wire [31:0]  ld_d0, ld_d1, ld_d2, ld_d3,
ld_d4, ld_d5, ld_d6, ld_d7,
ld_d8, ld_d9, ld_d10, ld_d11,
ld_d12, ld_d13, ld_d14, ld_d15,
ld_d16, ld_d17, ld_d18, ld_d19,
ld_d20, ld_d21, ld_d22, ld_d23,
ld_d24, ld_d25, ld_d26, ld_d27,
ld_d28, ld_d29, ld_d30, ld_d31;
Mux_32to_1 M32 (
.in0(ld_d0),.in1(ld_d1),.in2(ld_d2),.in3(ld_d3),
    .in4(ld_d4),.in5(ld_d5),.in6(ld_d6),
    .in7(ld_d7),.in8(ld_d8), .in9(ld_d9),.in10(ld_d10),
    .in11(ld_d11),.in12(ld_d12), .in13(ld_d13),.in14(ld_d14),.in15(ld_d15),
    .in16(ld_d16),.in17(ld_d17),.in18(ld_d18),   
    .in19(ld_d19),.in20(ld_d20),
    .in21(ld_d21),.in22(ld_d22),.in23(ld_d23),
    .in24(ld_d24),.in25(ld_d25),.in26(ld_d26),
    .in27(ld_d27),.in28(ld_d28),
    .in29(ld_d29),.in30(ld_d30),.in31(ld_d31) ,
   .sel(aluResult_e[9:5]) ,.y(ld_result));
wire ld_p = isLd_e & stall ;
wire st_p = isSt_e & stall ;
wire [31:0] ld_che = {32{ld_p}} ;
wire [31:0] st_che = {32{st_p}} ;
//wire  [31:0] ld_chos = ld_che & dec ;
wire [31:0] st_chos = st_che & dec ;
decoder32 d (.a(aluResult_e[9:5]) , .y(dec)) ;

memory_b32 M0 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[0]) , .wrt_e(st_chos[0]) ,.clk(clk) ,.ld_result(ld_d0) ); // ld_r go by mu

memory_b32 M1 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[1]) , .wrt_e(st_chos[1]) ,.clk(clk) ,.ld_result(ld_d1) );

memory_b32 M2 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[2]) , .wrt_e(st_chos[2]) ,.clk(clk) ,.ld_result(ld_d2) );
memory_b32 M3 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[3]) , .wrt_e(st_chos[3]) ,.clk(clk) ,.ld_result(ld_d3) );
memory_b32 M4 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[4]) , .wrt_e(st_chos[4]) ,.clk(clk) ,.ld_result(ld_d4) );
memory_b32 M5 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[5]) , .wrt_e(st_chos[5]) ,.clk(clk) ,.ld_result(ld_d5) );
memory_b32 M6 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[6]) , .wrt_e(st_chos[6]) ,.clk(clk) ,.ld_result(ld_d6) );
memory_b32 M7 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[7]) , .wrt_e(st_chos[7]) ,.clk(clk) ,.ld_result(ld_d7) );
memory_b32 M8 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[8]) , .wrt_e(st_chos[8]) ,.clk(clk) ,.ld_result(ld_d8) );
memory_b32 M9 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[9]) , .wrt_e(st_chos[9]) ,.clk(clk) ,.ld_result(ld_d9) );
memory_b32 M10 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[10]) , .wrt_e(st_chos[10]) ,.clk(clk) ,.ld_result(ld_d10) );
memory_b32 M11 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[11]) , .wrt_e(st_chos[11]) ,.clk(clk) ,.ld_result(ld_d11) );
memory_b32 M12 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[12]) , .wrt_e(st_chos[12]) ,.clk(clk) ,.ld_result(ld_d12) );
memory_b32 M13 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[13]) , .wrt_e(st_chos[13]) ,.clk(clk) ,.ld_result(ld_d13) );
memory_b32 M14 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[14]) , .wrt_e(st_chos[14]) ,.clk(clk) ,.ld_result(ld_d14) );
memory_b32 M15 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[15]) , .wrt_e(st_chos[15]) ,.clk(clk) ,.ld_result(ld_d15) );
memory_b32 M16 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[16]) , .wrt_e(st_chos[16]) ,.clk(clk) ,.ld_result(ld_d16) );
memory_b32 M17 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[17]) , .wrt_e(st_chos[17]) ,.clk(clk) ,.ld_result(ld_d17) );
memory_b32 M18 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[18]) , .wrt_e(st_chos[18]) ,.clk(clk) ,.ld_result(ld_d18) );
memory_b32 M19 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[19]) , .wrt_e(st_chos[19]) ,.clk(clk) ,.ld_result(ld_d19) );
memory_b32 M20 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[20]) , .wrt_e(st_chos[20]) ,.clk(clk) ,.ld_result(ld_d20) );
memory_b32 M21 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[21]) , .wrt_e(st_chos[21]) ,.clk(clk) ,.ld_result(ld_d21) );
memory_b32 M22 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[22]) , .wrt_e(st_chos[22]) ,.clk(clk) ,.ld_result(ld_d22) );
memory_b32 M23 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[23]) , .wrt_e(st_chos[23]) ,.clk(clk) ,.ld_result(ld_d23) );
memory_b32 M24 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[24]) , .wrt_e(st_chos[24]) ,.clk(clk) ,.ld_result(ld_d24) );
memory_b32 M25 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[25]) , .wrt_e(st_chos[25]) ,.clk(clk) ,.ld_result(ld_d25) );
memory_b32 M26 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[26]) , .wrt_e(st_chos[26]) ,.clk(clk) ,.ld_result(ld_d26) );
memory_b32 M27 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[27]) , .wrt_e(st_chos[27]) ,.clk(clk) ,.ld_result(ld_d27) );
memory_b32 M28 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[28]) , .wrt_e(st_chos[28]) ,.clk(clk) ,.ld_result(ld_d28) );
memory_b32 M29 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[29]) , .wrt_e(st_chos[29]) ,.clk(clk) ,.ld_result(ld_d29) );
memory_b32 M30 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[30]) , .wrt_e(st_chos[30]) ,.clk(clk) ,.ld_result(ld_d30) );
memory_b32 M31 (.operand2(operand2) ,.aluResult_e(aluResult_e) ,.rd_e(ld_che[31]) , .wrt_e(st_chos[31]) ,.clk(clk) ,.ld_result(ld_d31) );

//wire [9:0]data_memorA ;
//assign data_memorA = aluResult_e[9:0] ;


always @(negedge clk ) begin
    if(~ stall) begin
     rd_M <= rd_e ;
    is_write_M <= is_write_e ;
    isLdM <=  isLd_e ; 
    alu_result_M <= aluResult_e ;
pc_M <= pc_E ;
is_Call_M <= isCall_E ; 
//ld_result <= ld_resul ;
    end
end
endmodule

module memory_access2(
input[31:0] operand2 ,//str 
input [31:0] aluResult_e , pc_E ,
input isLd_e ,isSt_e ,clk ,stall,is_write_e , isCall_E , input [3:0] rd_e ,
output reg [31:0] ld_result ,output reg  is_write_M , isLdM , is_Call_M ,output reg [3:0] rd_M ,output reg [31:0] alu_result_M,pc_M); // why reg 

reg [31:0]data_memory[1023:0] ;

wire [9:0]data_memorA ;
assign data_memorA = aluResult_e[9:0] ;
wire [31:0] ld_resul ;
always @(posedge clk) //begin 
    //if(~ stall) 
begin
    //if(isLd & (~isStall))
    if(isLd_e & (~stall))
 ld_result <= data_memory[data_memorA]; // it also can be into negative edge
end 
//end
always @(posedge clk ) begin
   // if(isSt & ~(ie sStall))
   if(isSt_e & (~stall ))
    data_memory[data_memorA] <= operand2 ;
end
always @(negedge clk ) begin
    if(~ stall) begin
     rd_M <= rd_e ;
    is_write_M <= is_write_e ;
    isLdM <=  isLd_e ; 
    alu_result_M <= aluResult_e ;
pc_M <= pc_E ;
is_Call_M <= isCall_E ; 
//ld_result <= ld_resul ;
    end
end
endmodule
`endif
