`timescale 1ns/1ps
// HW06  74LS138 功能测试：地址 0~7 译码 + 各使能端禁止译码
module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [2:0] addr;
	wire [7:0] y;

	assign addr = {C, B, A};
	assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;

		// 使能有效：遍历地址 0~7
		{C, B, A} = 3'd0; #20;
		{C, B, A} = 3'd1; #20;
		{C, B, A} = 3'd2; #20;
		{C, B, A} = 3'd3; #20;
		{C, B, A} = 3'd4; #20;
		{C, B, A} = 3'd5; #20;
		{C, B, A} = 3'd6; #20;
		{C, B, A} = 3'd7; #20;

		// G1 拉低：禁止译码，输出全高
		G1 = 1'b0; #20;
		G1 = 1'b1; #20;

		// G2A 拉高：禁止译码
		G2A = 1'b1; #20;
		G2A = 1'b0; #20;

		// G2B 拉高：禁止译码
		G2B = 1'b1; #20;
		G2B = 1'b0; #20;

		// 恢复使能并切换地址
		{C, B, A} = 3'd3; #20;

		$finish;
	end

	initial
		$monitor("time=%0t addr=%0d G1=%b G2A=%b G2B=%b y=%b", $time, addr, G1, G2A, G2B, y);
endmodule
