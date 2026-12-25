module top_tb;
	reg A,B,C;
	reg G1,G2A,G2B;
	wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
	wire [7:0] ybus;
	
	assign ybus={Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7};
	ls138 u_ls138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	
	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();
		G1=1;
		G2A=0;
		G2B=0;
		{C,B,A}=3'd0;
		#20 {C,B,A}=3'd1;
		#20 {C,B,A}=3'd2;
		#20 {C,B,A}=3'd3;
		#20 {C,B,A}=3'd4;
		#20 {C,B,A}=3'd5;
		#20 {C,B,A}=3'd6;
		#20 {C,B,A}=3'd7;
		#20 G1=0;
		#20 G1=1;G2A=1;
		#20 G2A=0;G2B=1;
		#20 G2B=0;
		#20 $finish();
	end
endmodule