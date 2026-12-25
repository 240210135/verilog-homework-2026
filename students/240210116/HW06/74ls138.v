`timescale 1ns/1ps
// HW06  74LS138 3-8 译码器
// 地址输入 {C, B, A}，A 为最低位，C 为最高位
// 使能：G1 高电平有效，G2A、G2B 低电平有效
// 输出 Y0~Y7 低电平有效；未使能时输出全高
module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input A, B, C;
	input G1, G2A, G2B;
	output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	always @(*)
	begin
		if (G1 && !G2A && !G2B)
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
				default: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;
			endcase
		end
		else
			{Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;
	end
endmodule
