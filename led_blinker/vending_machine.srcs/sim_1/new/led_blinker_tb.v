`timescale 1ns / 1ps

module tb_led_blinker;

    reg clk;
    wire led;

    // Instantiate DUT
    led_blinker #(
        .t_count(5)
    ) uut (
        .clk(clk),
        .led(led)
    );

    // Clock generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        $dumpfile("led_blinker.vcd");
        $dumpvars(0, tb_led_blinker);

        $monitor("Time=%0t | clk=%b | count=%d | led=%b",
                  $time, clk, uut.count, led);

        // Run simulation for 120 ns
        #120;

        $finish;
    end

endmodule