module traffic_light (
    input wire clk,
    output wire [1:0] O
);

    reg [1:0] q = 2'b00;
    reg [1:0] t;
    reg [5:0] count = 0;
    reg enable = 0;

    // T flip-flop logic
    always @(*) begin
        if (q == 2'b10)
            t = 2'b10;
        else begin
            t[0] = 1'b1;
            t[1] = q[0];
        end
    end

    // T flip-flop operation
    always @(posedge clk) begin
        if (enable == 1'b1)
            q <= t ^ q;
    end

    // Counter and enable logic
    always @(posedge clk) begin

        if (q == 2'b00) begin
            // Red light
            if (count == 32) begin
                count <= 0;
                enable <= 1'b1;
            end
            else begin
                count <= count + 1;
                enable <= 1'b0;
            end
        end

        else if (q == 2'b01) begin
            // Green light
            if (count == 16) begin
                count <= 0;
                enable <= 1'b1;
            end
            else begin
                count <= count + 1;
                enable <= 1'b0;
            end
        end

        else if (q == 2'b10) begin
            // Yellow light
            if (count == 4) begin
                count <= 0;
                enable <= 1'b1;
            end
            else begin
                count <= count + 1;
                enable <= 1'b0;
            end
        end

        else begin
            count <= 0;
            enable <= 1'b1;
        end

    end

    // Output assignment
    assign O = q;

endmodule