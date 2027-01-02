`timescale 1ns / 1ps


module digital_controller(
  input clk , rst , en ,signal_in,
  output reg pulse_out
    );
   reg  signal_prev;
 always @(posedge clk)   
 begin
  if (rst)
  begin
   pulse_out <= 1'b0;
   signal_prev <= 1'b0;
   end
  else
   if(en)
   begin
    if(signal_in)
    begin
      pulse_out <= signal_in & ~signal_prev;   
      signal_prev <= signal_in;
    end  
    else
      pulse_out <= 1'b0;
      signal_prev <= signal_in;
    end
   else
    pulse_out <= 1'b0;  
  end  
endmodule
