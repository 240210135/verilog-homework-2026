`timescale 1ns/1ps

module top_tb;
    reg [3:0] bcd;
    wire A, B, C, D;
    wire a, b, c, d, e, f, g;
    wire [6:0] seg;
    integer i;

    assign {A, B, C, D} = bcd;
    cd4511 u_cd4511(A, B, C, D, a, b, c, d, e, f, g);
    assign seg = {a, b, c, d, e, f, g};

    initial
    begin
        $dumpfile("hw05.vcd");
        $dumpvars(0, top_tb);
        $monitor("BCD=%d abcdefg=%b", bcd, seg);
        for (i = 0; i < 16; i = i + 1)
        begin
            bcd = i[3:0];
            #100;
        end
        $finish;
    end
endmodule
