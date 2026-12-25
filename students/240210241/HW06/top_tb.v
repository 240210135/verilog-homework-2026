// HW06 测试程序：74LS138 输入地址 0~7 与使能控制
module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	ls138 u_ls138 (A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;

		{C, B, A} = 3'b000;
		#20 {C, B, A} = 3'b001;
		#20 {C, B, A} = 3'b010;
		#20 {C, B, A} = 3'b011;
		#20 {C, B, A} = 3'b100;
		#20 {C, B, A} = 3'b101;
		#20 {C, B, A} = 3'b110;
		#20 {C, B, A} = 3'b111;
		#20 {C, B, A} = 3'b000; G1 = 1'b0;
		#20 G1 = 1'b1; G2A = 1'b1;
		#20 G2A = 1'b0; G2B = 1'b1;
		#20 G2B = 1'b0; {C, B, A} = 3'b101;
		#20 $finish;
	end
endmodule
