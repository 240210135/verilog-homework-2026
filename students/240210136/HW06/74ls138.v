module decoder_74ls138(
    G1, G2A_n, G2B_n,
    A, B, C,
    Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n
);

input G1, G2A_n, G2B_n;
input A, B, C;
output reg Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n;

always @(*) begin
    if (G1 && !G2A_n && !G2B_n) begin
        case({C, B, A})
            3'b000: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b01111111;
            3'b001: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b10111111;
            3'b010: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11011111;
            3'b011: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11101111;
            3'b100: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11110111;
            3'b101: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11111011;
            3'b110: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11111101;
            3'b111: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11111110;
            default: {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11111111;
        endcase
    end
    else begin
        {Y0_n, Y1_n, Y2_n, Y3_n, Y4_n, Y5_n, Y6_n, Y7_n} = 8'b11111111;
    end
end

endmodule