module inverter1 ( input a ,
    output y 
) ;
assign y = ~a ;
endmodule
module  inv32 (
    input [31:0] a ,
    output [31:0] y
);
    genvar i;
generate for (i=0;i<32;i=i+1)
    begin 
        inverter1 inv32 (.a(a[i]),.y(y[i])) ;
end 
endgenerate 
endmodule