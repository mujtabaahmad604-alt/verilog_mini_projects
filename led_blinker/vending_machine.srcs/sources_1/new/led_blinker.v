module led_blinker #(
    parameter t_count = 50000
)(
    input wire clk,
    output wire led
);

    reg [$clog2(t_count)-1:0] count = 0;
    reg led_reg = 0;

    always @(posedge clk) begin
        if (count == t_count - 1) begin
            count <= 0;
            led_reg <= ~led_reg;
        end
        else begin
            count <= count + 1;
        end
    end

    assign led = led_reg;

endmodule