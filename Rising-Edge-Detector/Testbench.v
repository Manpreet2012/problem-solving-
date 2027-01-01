`timescale 1ns/1ps

module tb_rising_edge_detector;

    reg clk;
    reg rst;
    reg signal_in;
    wire pulse_out;

    rising_edge_detector dut (
        .clk(clk),
        .rst(rst),
        .signal_in(signal_in),
        .pulse_out(pulse_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        signal_in = 0;

        $monitor(
            "Time=%0t | rst=%b | signal_in=%b | pulse_out=%b",
            $time, rst, signal_in, pulse_out
        );

        // Reset
        @(negedge clk);
        rst = 0;

        // Test 1: Input remains LOW
        @(negedge clk);
        signal_in = 0;

        // Test 2: Rising edge
        @(negedge clk);
        signal_in = 1;

        // Test 3: Input stays HIGH
        @(negedge clk);
        signal_in = 1;

        // Test 4: Input stays HIGH
        @(negedge clk);
        signal_in = 1;

        // Test 5: Falling edge
        @(negedge clk);
        signal_in = 0;

        // Test 6: Another rising edge
        @(negedge clk);
        signal_in = 1;

        // Test 7: Falling edge
        @(negedge clk);
        signal_in = 0;

        // Test 8: Another rising edge
        @(negedge clk);
        signal_in = 1;

        @(negedge clk);
        $finish;
    end

endmodule
