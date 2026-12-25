// top_tb.v
// 测试程序：遍历 74LS138 的 8 个地址，并测试三个使能端的禁止功能
`timescale 1ns/1ps

module top_tb;

    reg  [2:0] addr;                    // 地址输入 {C,B,A}
    reg        G1, G2A, G2B;            // 使能输入
    wire       Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    wire [7:0] y;                       // 输出拼接 {Y7,...,Y0}

    ls138 u_ls138(addr[2], addr[1], addr[0], G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

    initial begin                       // 波形文件，供 GTKWave 查看
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
    end

    initial begin
        G1  = 1'b1;                     // 使能有效
        G2A = 1'b0;
        G2B = 1'b0;

        addr = 3'd0; #20;
        addr = 3'd1; #20;
        addr = 3'd2; #20;
        addr = 3'd3; #20;
        addr = 3'd4; #20;
        addr = 3'd5; #20;
        addr = 3'd6; #20;
        addr = 3'd7; #20;

        addr = 3'd3;                    // 测试三种禁止情况
        G1 = 1'b0; #20;
        G1 = 1'b1; G2A = 1'b1; #20;
        G2A = 1'b0; G2B = 1'b1; #20;

        G2B = 1'b0; addr = 3'd5; #20;   // 恢复使能，输出 Y5
        #20 $finish;
    end

endmodule
