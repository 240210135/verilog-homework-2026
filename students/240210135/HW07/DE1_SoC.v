// The real DE1-SoC top-level interface
module DE1_SoC (
    input  wire        CLOCK_500Hz,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);

wire [3:0] cnt_val;
wire       led_sig;

// button -> gear 0/1/2
CD4017 u_CD4017 (
    .clk(CLOCK_500Hz),
    .key_n(KEY_N[0]),
    .cnt(cnt_val)
);

// gear -> 7-segment
CD4511 u_CD4511 (
    .din(cnt_val),
    .seg_n(HEX0_N)
);

// gear -> LED blink rate
CLK_GEN_O u_CLK_GEN_O (
    .clk(CLOCK_500Hz),
    .sel(cnt_val),
    .led_out(led_sig)
);

assign LEDR[0]   = led_sig;
assign LEDR[9:1] = 9'd0;

assign HEX1_N = 7'b1111111;
assign HEX2_N = 7'b1111111;
assign HEX3_N = 7'b1111111;
assign HEX4_N = 7'b1111111;
assign HEX5_N = 7'b1111111;

endmodule