module top_tb;
	reg A,B,C,D;
	wire a,b,c,d,e,f,g;
	wire [3:0] bcd;
	wire [6:0] seg;

	cd4511 u_cd4511(A,B,C,D,a,b,c,d,e,f,g);
	assign bcd = {D,C,B,A};
	assign seg = {a,b,c,d,e,f,g};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);

		{D,C,B,A} = 4'd0;
		#20;
		{D,C,B,A} = 4'd1;
		#20;
		{D,C,B,A} = 4'd2;
		#20;
		{D,C,B,A} = 4'd3;
		#20;
		{D,C,B,A} = 4'd4;
		#20;
		{D,C,B,A} = 4'd5;
		#20;
		{D,C,B,A} = 4'd6;
		#20;
		{D,C,B,A} = 4'd7;
		#20;
		{D,C,B,A} = 4'd8;
		#20;
		{D,C,B,A} = 4'd9;
		#20;
		{D,C,B,A} = 4'd10;
		#20;
		{D,C,B,A} = 4'd11;
		#20;
		{D,C,B,A} = 4'd12;
		#20;
		{D,C,B,A} = 4'd13;
		#20;
		{D,C,B,A} = 4'd14;
		#20;
		{D,C,B,A} = 4'd15;
		#20;
		$finish;
	end
endmodule
