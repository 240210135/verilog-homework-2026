module ttl_74ls138(a,b,c,g1,g2a_n,g2b_n,y_n);
	input a;
	input b;
	input c;
	input g1;
	input g2a_n;
	input g2b_n;
	output reg [7:0] y_n;

	// 74LS138: G1 active high, G2A/G2B active low, outputs active low.
	always@(*)
	begin
		y_n = 8'b1111_1111;
		if(g1 && !g2a_n && !g2b_n)
		begin
			case({c,b,a})
				3'b000: y_n = 8'b1111_1110;
				3'b001: y_n = 8'b1111_1101;
				3'b010: y_n = 8'b1111_1011;
				3'b011: y_n = 8'b1111_0111;
				3'b100: y_n = 8'b1110_1111;
				3'b101: y_n = 8'b1101_1111;
				3'b110: y_n = 8'b1011_1111;
				3'b111: y_n = 8'b0111_1111;
				default: y_n = 8'b1111_1111;
			endcase
		end
	end
endmodule
