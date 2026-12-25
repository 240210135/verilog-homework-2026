module cd4511_tb;
	reg D, C, B, A;
	wire a, b, c, d, e, f, g;

	cd4511 uut(D,C,B,A,a,b,c,d,e,f,g);

	initial
	begin
		$dumpfile("cd4511.vcd");
		$dumpvars(0, cd4511_tb);

		{D,C,B,A} = 4'd0; #10;
		{D,C,B,A} = 4'd1; #10;
		{D,C,B,A} = 4'd2; #10;
		{D,C,B,A} = 4'd3; #10;
		{D,C,B,A} = 4'd4; #10;
		{D,C,B,A} = 4'd5; #10;
		{D,C,B,A} = 4'd6; #10;
		{D,C,B,A} = 4'd7; #10;
		{D,C,B,A} = 4'd8; #10;
		{D,C,B,A} = 4'd9; #10;
		{D,C,B,A} = 4'd10; #10;

		$finish;
	end
endmodule
