module CLK_GEN_O(
    input  wire        clk,      // 500 Hz
    input  wire [3:0]  sel,
    output reg         led_out
);
// 1 Hz blink (period 1 s)  : toggle every 0.5 s  = 250 cycles @ 500 Hz
// 2 Hz blink (period 500ms): toggle every 0.25 s = 125 cycles @ 500 Hz

reg [7:0] cnt_1hz;
reg [7:0] cnt_2hz;
reg       led_1;
reg       led_2;

always @(posedge clk) begin
    if (cnt_1hz == 8'd249) begin
        cnt_1hz <= 8'd0;
        led_1   <= ~led_1;
    end
    else begin
        cnt_1hz <= cnt_1hz + 8'd1;
    end
end

always @(posedge clk) begin
    if (cnt_2hz == 8'd124) begin
        cnt_2hz <= 8'd0;
        led_2   <= ~led_2;
    end
    else begin
        cnt_2hz <= cnt_2hz + 8'd1;
    end
end

always @(*) begin
    case (sel)
        4'd1:    led_out = led_1;
        4'd2:    led_out = led_2;
        default: led_out = 1'b0;
    endcase
end

initial begin
    cnt_1hz = 8'd0;
    cnt_2hz = 8'd0;
    led_1   = 1'b0;
    led_2   = 1'b0;
end

endmodule