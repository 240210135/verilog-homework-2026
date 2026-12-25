`timescale 1ns/1ps
module top_tb;
	reg C;
	reg B;
	reg A;
	reg G1;
	reg G2A_N;
	reg G2B_N;
	wire Y0;
	wire Y1;
	wire Y2;
	wire Y3;
	wire Y4;
	wire Y5;
	wire Y6;
	wire Y7;
	wire [2:0] addr;
	wire [7:0] y;
	integer k;

	ls138 u_ls138(C,B,A,G1,G2A_N,G2B_N,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);

	assign addr={C,B,A};
	assign y={Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		G1=1'b1;
		G2A_N=1'b0;
		G2B_N=1'b0;
		{C,B,A}=3'd0;
		for(k=1;k<=7;k=k+1)
		begin
			#100 {C,B,A}=k[2:0];
		end
		#100 G1=1'b0;
		#100 G1=1'b1;
		G2A_N=1'b1;
		#100 G2A_N=1'b0;
		G2B_N=1'b1;
		#100 G2B_N=1'b0;
		#100 $finish;
	end
endmodule
