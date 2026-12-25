module CD4017(
    input  wire        clk,      // 500 Hz
    input  wire        key_n,
    output reg  [3:0]  cnt
);
// key debounce + 0 -> 1 -> 2 -> 0 counter
parameter DB_MAX = 4'd9;   // 10 cycles @ 500 Hz = 20 ms

reg [3:0] db_cnt;
reg       key_sync;
reg       key_last;
reg       key_stable;
reg       key_stable_d;
wire      key_press;

always @(posedge clk) begin
    key_sync <= key_n;

    if (key_sync != key_last) begin
        key_last <= key_sync;
        db_cnt   <= 4'd0;
    end
    else if (db_cnt < DB_MAX) begin
        db_cnt <= db_cnt + 4'd1;
    end
    else begin
        key_stable <= key_last;
    end

    key_stable_d <= key_stable;
end

assign key_press = key_stable_d & (~key_stable);

always @(posedge clk) begin
    if (key_press) begin
        if (cnt == 4'd2)
            cnt <= 4'd0;
        else
            cnt <= cnt + 4'd1;
    end
end

initial begin
    db_cnt       = 4'd0;
    key_sync     = 1'b1;
    key_last     = 1'b1;
    key_stable   = 1'b1;
    key_stable_d = 1'b1;
    cnt          = 4'd0;
end

endmodule