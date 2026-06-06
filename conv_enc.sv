// rate 1/2 nonsystematic convolutional encoder with programmable taps and length
// bitwise row of AND gates makes feedforward pattern programmable
// N = 1 + constraint length
module conv_enc #(parameter N = 6)( // N = shift reg. length
  input               clk,
                      data_in,
				      reset,
  input       [  1:0] load_mask,  // 1: load mask0 pattern; 2: load mask1 
  input       [N-1:0] mask,       // mask pattern to be loaded; prepend with 1  
  output logic[  1:0] data_out);  // encoded data out

/* fill in the guts.
Hint: You need to build two parallel single-bit shift registers 
and AND/XOR networks. Build two indepenent single-bit encoders in paralle.
 */


  logic [N-1:0] state_reg;     
  logic [N-1:0] mask_reg1;     
  logic [N-1:0] mask_reg2;     

  logic [N-1:0] and_out1;
  logic [N-1:0] and_out2;

  always_ff @(posedge clk) begin
      if (load_mask[0])
          mask_reg1 <= mask;

      if (load_mask[1])
          mask_reg2 <= mask;
  end

  always_ff @(posedge clk) begin
      if (!reset)
          state_reg <= '0;
      else if (load_mask == 2'b00)
          state_reg <= {data_in, state_reg[N-1:1]};  
  end
  
  assign and_out1 = state_reg & mask_reg1;
  assign and_out2 = state_reg & mask_reg2;

  assign data_out[0] = ^and_out1;
  assign data_out[1] = ^and_out2;

endmodule

