`timescale 1ns/1ns

// CD4511 BCD 七段锁存/译码/驱动器
// A、B、C、D 为 BCD 码输入，A 为最低位，D 为最高位；
// a~g 为七段输出，高电平点亮，段序为 a b c d e f g；
// LE 为锁存使能端，高电平时锁存，低电平时透明；
// BL_n 为消隐端，低电平有效；LT_n 为灯测试端，低电平有效。
module cd4511(
    input  A,
    input  B,
    input  C,
    input  D,
    input  LE,
    input  BL_n,
    input  LT_n,
    output reg a,
    output reg b,
    output reg c,
    output reg d,
    output reg e,
    output reg f,
    output reg g
);

    reg [3:0] bcd_latch;
    reg [6:0] seg;

    // LE 为低电平时锁存器透明，LE 为高电平时保持锁存的 BCD 码
    always @(*) begin
        if (LE == 1'b0)
            bcd_latch = {D, C, B, A};
    end

    // BCD 码到七段显示码的译码；1010~1111 为非法码，输出全灭
    always @(*) begin
        case (bcd_latch)
            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
    end

    // 控制优先级：灯测试 LT_n 高于消隐 BL_n，消隐高于正常译码
    always @(*) begin
        if (LT_n == 1'b0)
            {a, b, c, d, e, f, g} = 7'b1111111;
        else if (BL_n == 1'b0)
            {a, b, c, d, e, f, g} = 7'b0000000;
        else
            {a, b, c, d, e, f, g} = seg;
    end

endmodule
