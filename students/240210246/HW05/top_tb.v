module top_tb;
	reg [3:0] bcd;
	wire a, b, c, d, e, f, g;

	cd4511 u_cd4511(bcd[0], bcd[1], bcd[2], bcd[3],
		a, b, c, d, e, f, g);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		bcd = 4'd0;
		#20 bcd = 4'd1;
		#20 bcd = 4'd2;
		#20 bcd = 4'd3;
		#20 bcd = 4'd4;
		#20 bcd = 4'd5;
		#20 bcd = 4'd6;
		#20 bcd = 4'd7;
		#20 bcd = 4'd8;
		#20 bcd = 4'd9;
		#20 bcd = 4'd10;
		#20 bcd = 4'd11;
		#20 bcd = 4'd12;
		#20 bcd = 4'd13;
		#20 bcd = 4'd14;
		#20 bcd = 4'd15;
		#20 $finish();
	end
endmodule