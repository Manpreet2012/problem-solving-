module rising_edge_detector(
    input clk,
    input rst,
    input signal_in,
    output reg pulse_out
    );
  reg signal_in0;  
always @(posedge clk)     
begin
 if(rst)
  begin 
   pulse_out <= 1'b0; 
   signal_in0 <= 1'b0; 
  
  end 
 else 
  begin
   if(signal_in)
   begin
    case ({signal_in0 , signal_in})
     2'b00 : pulse_out <= 1'b0;
      2'b01 : pulse_out <= 1'b1;
       2'b10 : pulse_out <= 1'b0;
        2'b11 : pulse_out <= 1'b0;
        default : pulse_out <= 1'b0;
     endcase     
   end   
    else
    begin
     pulse_out <= 1'b0;
     end
      signal_in0 <= signal_in;
  end   
 end 
endmodule
