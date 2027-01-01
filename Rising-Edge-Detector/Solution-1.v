module rising_edge_detector (
    input wire clk,
    input wire rst,
    input wire signal_in,
    output reg pulse_out
);

    wire signal_in0;

    always @(posedge clk) begin
        if (rst) begin
            signal_in0 <= 1'b0;
            pulse_out  <= 1'b0;
        end
        else begin
            pulse_out  <= signal_in & ~signal_in0;
            signal_in0 <= signal_in;
        end
    end

endmodule
