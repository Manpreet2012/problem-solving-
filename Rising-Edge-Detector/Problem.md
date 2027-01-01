Problem Statement: Design a synthesizable Verilog module named rising_edge_detector.
Requirements:
Inputs: clk, synchronous reset rst, and a 1-bit signal signal_in.
Output: a 1-bit signal pulse_out.
When signal_in changes from 0 to 1, pulse_out must become 1 for exactly one clock cycle.
If signal_in remains HIGH, pulse_out must return to 0 on the next clock cycle.
If signal_in changes from 1 to 0, no pulse should be generated.
Reset must initialize the stored previous input and output to zero.
Use synthesizable RTL with positive-edge-triggered sequential logic.
