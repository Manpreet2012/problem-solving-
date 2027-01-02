`timescale 1ns/1ps

module tb;

    reg clk;
    reg rst;
    reg en;
    reg signal_in;

    wire pulse_out;

    digital_controller dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .signal_in(signal_in),
        .pulse_out(pulse_out)
    );

    // Clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Display
    initial begin
        $monitor("Time=%0t | Reset=%b | Enable=%b | Signal_In=%b | Pulse_Out=%b",
                 $time, rst, en , signal_in, pulse_out);
    end

    initial begin

        rst       = 1;
        en        = 0;
        signal_in = 0;

        // Reset
        @(posedge clk);
        #1;
        rst    = 0;
        en     = 1;

        // LOW - no pulse
        signal_in = 0;
        #20;

        // LOW -> HIGH - pulse generated
        signal_in = 1;
        #30;

        // Remains HIGH - no more pulses
        signal_in = 1;
        #20;

        // HIGH -> LOW
        signal_in = 0;
        #20;

        // LOW -> HIGH - another pulse
        signal_in = 1;
        #20;

        // Disable
        en    = 0;
        #20;

        $finish;

    end

endmodule
