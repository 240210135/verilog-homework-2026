`timescale 1ns/1ns

module top_tb;

    reg A;
    reg B;
    reg C;
    reg D;
    reg LE;
    reg BL_n;
    reg LT_n;

    wire a;
    wire b;
    wire c;
    wire d;
    wire e;
    wire f;
    wire g;

    // BCD 输入总线，便于在波形中以数字形式观察
    wire [3:0] bcd = {D, C, B, A};

    // 位置关联例化
    cd4511 u_cd4511(A, B, C, D, LE, BL_n, LT_n, a, b, c, d, e, f, g);

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);

        // 初始状态：正常译码，锁存器透明
        LT_n = 1'b1;
        BL_n = 1'b1;
        LE   = 1'b0;
        {D, C, B, A} = 4'd0;

        // 依次输入 0~9，观察七段译码
        repeat (10) begin
            #100;
            {D, C, B, A} = {D, C, B, A} + 4'd1;
        end

        // 输入非法码 10~15，七段应全部熄灭
        repeat (6) begin
            #100;
            {D, C, B, A} = {D, C, B, A} + 4'd1;
        end

        // 回到数字 3，准备测试锁存功能
        #100;
        {D, C, B, A} = 4'd3;

        // LE 拉高后锁存当前输入；此时改变 BCD 输入，显示应保持为 3
        #100;
        LE = 1'b1;
        #100;
        {D, C, B, A} = 4'd8;
        #200;

        // LE 拉低，锁存器透明，显示跟随输入变为 8
        LE = 1'b0;
        #200;

        // 回到数字 3，便于观察消隐和灯测试的跳变
        {D, C, B, A} = 4'd3;
        #100;

        // BL_n 有效，七段全部消隐
        BL_n = 1'b0;
        #200;
        BL_n = 1'b1;
        #100;

        // LT_n 有效，灯测试，七段全部点亮
        LT_n = 1'b0;
        #200;
        LT_n = 1'b1;
        #100;

        $finish;
    end

endmodule
