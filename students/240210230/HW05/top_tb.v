module top_tb;
    reg A3,A2,A1,A0;
    wire a,b,c,d,e,f,g;
    cd4511 u_cd4511(A3,A2,A1,A0,a,b,c,d,e,f,g);
    initial
    begin
        $dumpfile("wave.vcd");
        $dumpvars(0,top_tb);
        {A3,A2,A1,A0}=4'd0;  #100;
        {A3,A2,A1,A0}=4'd1;  #100;
        {A3,A2,A1,A0}=4'd2;  #100;
        {A3,A2,A1,A0}=4'd3;  #100;
        {A3,A2,A1,A0}=4'd4;  #100;
        {A3,A2,A1,A0}=4'd5;  #100;
        {A3,A2,A1,A0}=4'd6;  #100;
        {A3,A2,A1,A0}=4'd7;  #100;
        {A3,A2,A1,A0}=4'd8;  #100;
        {A3,A2,A1,A0}=4'd9;  #100;
        #100 $finish;
    end
endmodule