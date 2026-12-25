// 74ls138.v
// 3-8 译码器：G1 高电平使能，G2A、G2B 低电平使能，输出低电平有效
`timescale 1ns/1ps

module ls138(C, B, A, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    input  C, B, A;                     // 地址输入，A 为最低位，C 为最高位
    input  G1, G2A, G2B;                // 使能输入：G1 高有效，G2A、G2B 低有效
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    reg    Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    always @(A or B or C or G1 or G2A or G2B)
    begin
        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
        begin
            case ({C, B, A})
                3'd0: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1110;
                3'd1: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1101;
                3'd2: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1011;
                3'd3: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_0111;
                3'd4: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1110_1111;
                3'd5: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1101_1111;
                3'd6: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1011_1111;
                3'd7: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b0111_1111;
            endcase
        end
        else
            {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;   // 禁止，全部输出高电平
    end

endmodule
