module mulin_oneout (
	 //
	 input clk_in,
	 input  noise_sel,
	 input  [1:0]  amp_val,
    input  [2:0]  sig_mode,
	 input  [15:0] noise_in,
    input  [15:0] square,
    input  [15:0] triangle,
    input  [15:0] sine,
    input  [15:0] sawtooth,
	 input  [15:0] ECG,
    output [23:0] sig_out
);
reg [15:0] data;
reg [23:0] proc_sig,sum;
reg [2:0] amp_numb=3'd0;
wire [15:0] temp1;
wire [23:0] temp2;


always@(*) begin 
case(sig_mode) 
3'b000:  data <=square;	
3'b001:  data <=triangle;
3'b010:  data <=sawtooth;
3'b011:  data <=sine;
3'b100:  data <=ECG;
default: data <=0 ;
endcase
end

always@(posedge clk_in ) begin 
	amp_numb <= amp_val[1]?amp_numb: (amp_val[1]?amp_numb: amp_numb+3'd1);
	amp_numb <= amp_val[0]?amp_numb: (amp_val[0]?amp_numb: amp_numb-3'd1);
	end
always@(*) begin
	case(amp_numb)
	3'd0 : proc_sig<= {data[15],8'd0,data[14:0]};
	3'd1 : proc_sig<= {data[15],7'd0,data[14:0],1'd0};
	3'd2 : proc_sig<= {data[15],6'd0,data[14:0],2'd0};
	3'd3 : proc_sig<= {data[15],5'd0,data[14:0],3'd0};
	3'd4 : proc_sig<= {data[15],4'd0,data[14:0],4'd0};
	3'd5 : proc_sig<= {data[15],3'd0,data[14:0],5'd0};
	3'd6 : proc_sig<= {data[15],2'd0,data[14:0],6'd0};
	3'd7 : proc_sig<= {data[15],1'b0,data[14:0],7'd0};
endcase
sum =proc_sig + {noise_in,8'd0};
end

assign sig_out=noise_sel? sum :proc_sig;
//assign  sig_out=data;
endmodule
