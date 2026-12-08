`timescale 1ns / 1ps

module tb_traffic_light;

    reg clk;
    wire [1:0] O;

    // DUT instantiation
    traffic_light uut (
        .clk(clk),
        .O(O)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Testbench
    initial begin

        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light);

        $monitor("Time=%0t | Clock=%b | Q=%b | Count=%d | Enable=%b",
                  $time, clk, O, uut.count, uut.enable);

        // Wait for Red state
        wait (O == 2'b00);

        // Wait for Green state
        wait (O == 2'b01);
        $display("GREEN LIGHT at time %0t", $time);

        // Wait for Yellow state
        wait (O == 2'b10);
        $display("YELLOW LIGHT at time %0t", $time);

        // Wait for Red state again
        wait (O == 2'b00);
        $display("RED LIGHT at time %0t", $time);

        #20;
        $finish;
    end

endmodule