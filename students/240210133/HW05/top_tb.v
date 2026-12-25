`timescale 1ns/1ps
module top_tb;
	reg D;
	reg C;
	reg B;
	reg A;
	wire a;
	wire b;
	wire c;
	wire d;
	wire e;
	wire f;
	wire g;
	wire [3:0] bcd;
	integer k;

	cd4511 u_cd4511(D,C,B,A,a,b,c,d,e,f,g);

	assign bcd={D,C,B,A};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		{D,C,B,A}=4'd0;
		for(k=1;k<=10;k=k+1)
		begin
			#100 {D,C,B,A}=k[3:0];
		end
		#100 $finish;
	end
endmodule
