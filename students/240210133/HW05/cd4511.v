`timescale 1ns/1ps
module cd4511(D,C,B,A,a,b,c,d,e,f,g);
	input D;
	input C;
	input B;
	input A;
	output a;
	output b;
	output c;
	output d;
	output e;
	output f;
	output g;
	reg a;
	reg b;
	reg c;
	reg d;
	reg e;
	reg f;
	reg g;

	always@(D or C or B or A)
	begin
		case({D,C,B,A})
			4'b0000: {a,b,c,d,e,f,g}=7'b1111110;
			4'b0001: {a,b,c,d,e,f,g}=7'b0110000;
			4'b0010: {a,b,c,d,e,f,g}=7'b1101101;
			4'b0011: {a,b,c,d,e,f,g}=7'b1111001;
			4'b0100: {a,b,c,d,e,f,g}=7'b0110011;
			4'b0101: {a,b,c,d,e,f,g}=7'b1011011;
			4'b0110: {a,b,c,d,e,f,g}=7'b1011111;
			4'b0111: {a,b,c,d,e,f,g}=7'b1110000;
			4'b1000: {a,b,c,d,e,f,g}=7'b1111111;
			4'b1001: {a,b,c,d,e,f,g}=7'b1111011;
			default: {a,b,c,d,e,f,g}=7'b0000000;
		endcase
	end
endmodule
