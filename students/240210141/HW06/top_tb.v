module top_tb;
	reg a;
	reg b;
	reg c;
	reg g1;
	reg g2a_n;
	reg g2b_n;
	wire [7:0] y_n;
	integer i;

	ttl_74ls138 u_ttl_74ls138(
		.a(a),
		.b(b),
		.c(c),
		.g1(g1),
		.g2a_n(g2a_n),
		.g2b_n(g2b_n),
		.y_n(y_n)
	);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		// Enable: G1=1, G2A=0, G2B=0. Scan A/B/C from 000 to 111.
		g1 = 1'b1;
		g2a_n = 1'b0;
		g2b_n = 1'b0;

		for(i = 0; i <= 7; i = i + 1)
		begin
			{c,b,a} = i[2:0];
			#50;
		end

		// Disable by each enable pin, outputs should all be high.
		g1 = 1'b0;
		#50;
		g1 = 1'b1;
		g2a_n = 1'b1;
		#50;
		g2a_n = 1'b0;
		g2b_n = 1'b1;
		#50;
		g2b_n = 1'b0;

		// One more decode after re-enable.
		{c,b,a} = 3'b101;
		#50;

		$finish;
	end
endmodule
