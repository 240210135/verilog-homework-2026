`timescale 1ns/1ns
module top_tb;
reg G1,G2A_n,G2B_n;
reg C,B,A;
wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

ls138 uut(
    .G1(G1),
    .G2A_n(G2A_n),
    .G2B_n(G2B_n),
    .C(C),.B(B),.A(A),
    .Y0(Y0),.Y1(Y1),.Y2(Y2),.Y3(Y3),
    .Y4(Y4),.Y5(Y5),.Y6(Y6),.Y7(Y7)
);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0,top_tb);
    G1=1; G2A_n=0; G2B_n=0;
    {C,B,A}=3'b000;
    repeat(8) begin
        #10;
        {C,B,A} = {C,B,A}+1;
    end
    #10;
    G1=0; #10;
    G1=1; G2A_n=1; #10;
    $finish;
end
endmodule