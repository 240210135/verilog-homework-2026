`timescale 1ns / 1ps

module ls138(A0,A1,A2,E1,E2,E3,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
input A0,A1,A2;
input E1,E2,E3;
output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
reg [5:0] ctrl;

always @(*) begin
    ctrl = {E1,E2,E3,A2,A1,A0};
    case(ctrl)
        6'b100000: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b01111111;
        6'b100001: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b10111111;
        6'b100010: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11011111;
        6'b100011: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11101111;
        6'b100100: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11110111;
        6'b100101: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111011;
        6'b100110: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111101;
        6'b100111: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111110;
        default: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111111;
    endcase
end

endmodule
