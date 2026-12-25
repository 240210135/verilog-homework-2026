module ls138 (G1, G2A_n, G2B_n, C, B, A, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
input G1;
input G2A_n;
input G2B_n;
input C;
input B;
input A;
output reg Y0;
output reg Y1;
output reg Y2;
output reg Y3;
output reg Y4;
output reg Y5;
output reg Y6;
output reg Y7;

always @(*) begin
    if(G1 && !G2A_n && !G2B_n) begin
        case({C,B,A})
            3'b000: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11111110;
            3'b001: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11111101;
            3'b010: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11111011;
            3'b011: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11110111;
            3'b100: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11101111;
            3'b101: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11011111;
            3'b110: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b10111111;
            3'b111: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b01111111;
        endcase
    end
    else begin
        {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b11111111;
    end
end
endmodule