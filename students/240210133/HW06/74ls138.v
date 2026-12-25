`timescale 1ns/1ps
module ls138(C,B,A,G1,G2A_N,G2B_N,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	input C;
	input B;
	input A;
	input G1;
	input G2A_N;
	input G2B_N;
	output Y0;
	output Y1;
	output Y2;
	output Y3;
	output Y4;
	output Y5;
	output Y6;
	output Y7;
	reg Y0;
	reg Y1;
	reg Y2;
	reg Y3;
	reg Y4;
	reg Y5;
	reg Y6;
	reg Y7;

	always@(C or B or A or G1 or G2A_N or G2B_N)
	begin
		if(G1==1'b1 && G2A_N==1'b0 && G2B_N==1'b0)
		begin
			case({C,B,A})
				3'b000: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1110;
				3'b001: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1101;
				3'b010: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1011;
				3'b011: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_0111;
				3'b100: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1110_1111;
				3'b101: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1101_1111;
				3'b110: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1011_1111;
				3'b111: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b0111_1111;
				default: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;
			endcase
		end
		else
			{Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;
	end
endmodule
