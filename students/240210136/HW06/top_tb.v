`timescale 1ns/1ns

module top_tb;

reg G1, G2A_n, G2B_n;
reg A, B, C;
wire Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n;

decoder_74ls138 u_74ls138(
    G1, G2A_n, G2B_n,
    A, B, C,
    Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n
);

initial begin
    G1 = 0; G2A_n = 0; G2B_n = 0;
    A = 0; B = 0; C = 0;
    
    #10 G1 = 1; G2A_n = 1; G2B_n = 0;
    #10 G2A_n = 0; G2B_n = 1;
    #10 G2B_n = 0;
    
    #10 {C, B, A} = 3'b000;
    #10 {C, B, A} = 3'b001;
    #10 {C, B, A} = 3'b010;
    #10 {C, B, A} = 3'b011;
    #10 {C, B, A} = 3'b100;
    #10 {C, B, A} = 3'b101;
    #10 {C, B, A} = 3'b110;
    #10 {C, B, A} = 3'b111;
    
    #10 G1 = 0;
    #20;
    
    $finish;
end

initial begin
    $dumpfile("wave.vcd");
    $dumpvars;
end

endmodule