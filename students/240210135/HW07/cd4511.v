module CD4511(
    input  wire [3:0] din,
    output reg  [6:0] seg_n
);
always @(*) begin
    case(din)
        4'd0: seg_n = 7'b1000000;
        4'd1: seg_n = 7'b1111001;
        4'd2: seg_n = 7'b0100100;
        default: seg_n = 7'b1111111;
    endcase
end
endmodule
