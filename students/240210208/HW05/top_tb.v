`timescale 1ns/1ps

module top_tb;
    reg A,B,C,D;
    wire a,b,c,d,e,f,g;
    wire [3:0] bcd;
    wire [6:0] abcdefg;
    integer i;

    cd4511 u1(A,B,C,D,a,b,c,d,e,f,g);
    assign bcd={D,C,B,A};
    assign abcdefg={a,b,c,d,e,f,g};

    initial
    begin
        for(i=0;i<16;i=i+1)
        begin
            {D,C,B,A}=i[3:0];
            #10;
        end
        $finish;
    end

    initial
    begin
        $dumpfile("done.vcd");
        $dumpvars(0,top_tb);
    end
endmodule
