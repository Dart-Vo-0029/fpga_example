module add_signal (
    input sel,
	 /*input flg,
	 input clk_in,*/
    input  [23:0] sig_in,
    input  [15:0] noise,
    output [23:0] sig_out
);    
reg [23:0] sum,temp;
	 assign sig_out=sel?(sig_in+noise[15:8]):sig_in;
/*	 always@(*) begin
	 if(sel)
		sum <=sig_in +noise[15:8];
	 else 
		sum<=sig_in;
	end*/
    // Saturate at 24-bit max if overflow occurs
   // assign sig_out = (sum > 24'hFFFFFF) ? 24'hFFFFFF : sum[23:0];
endmodule
