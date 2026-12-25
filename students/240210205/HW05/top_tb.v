module top_tb;
reg LT;
reg BI;
reg LE;
reg [3:0] din;
wire a,b,c,d,e,f,g;

cd4511 uut(LT, BI, LE, din, a, b, c, d, e, f, g);

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, top_tb);
    LT = 1; BI = 1; LE = 0;
    din = 4'd0;
    #20 din = 4'd1;
    #20 din = 4'd2;
    #20 din = 4'd3;
    #20 din = 4'd4;
    #20 din = 4'd5;
    #20 din = 4'd6;
    #20 din = 4'd7;
    #20 din = 4'd8;
    #20 din = 4'd9;
    #20 din = 4'd10;
    #20 LT = 0; #20 LT = 1;
    #20 BI = 0; #20 BI = 1;
    #20 LE = 1; din = 4'd5; #40 LE = 0;
    #40 $finish;
end
endmodule