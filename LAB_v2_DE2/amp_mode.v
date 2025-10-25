module amp_mode(
/*input clk_in,
input flg,*/
input [2:0] amp_set,
input [15:0] data_in,
output [23:0] data_out

//output [2:0] level_vol
);/*
reg [4:0] vol;
always@(*)
case(amp_set)
	3'd0 : vol =5'd4;
	3'd1 : vol =5'd7;
	3'd2 : vol =5'd10;
	3'd3 : vol =5'd13;
	3'd4 : vol =5'd16;
	3'd5 : vol =5'd19;
	3'd6 : vol =5'd22;
	3'd7 : vol =5'd25;
endcase

//the volume level, level 0 to level 9,
//the higher the level, the greater the sound
//assign level_vol = (vol - 4) / 3;
assign amp_val = vol + 96;*/

reg [23:0]proc_sig;
reg [23:0] hold;
assign data_out=proc_sig;
//reg [7:0] gain=0;
always@(*) begin
	case(amp_set)
	3'd0 : proc_sig<= {data_in[15],7'd0,data_in[14:0],1'd0};
	3'd1 : proc_sig<= {data_in[15],6'd0,data_in[14:0],2'd0};
	3'd2 : proc_sig<= {data_in[15],5'd0,data_in[14:0],3'd0};
	3'd3 : proc_sig<= {data_in[15],4'd0,data_in[14:0],4'd0};
	3'd4 : proc_sig<= {data_in[15],3'd0,data_in[14:0],5'd0};
	3'd5 : proc_sig<= {data_in[15],2'd0,data_in[14:0],6'd0};
	3'd6 : proc_sig<= {data_in[15],1'd0,data_in[14:0],7'd0};
	3'd7 : proc_sig<= {data_in[15],data_in[14:0],8'd0};
endcase
	//hold<=proc_sig;
	//else hold=0;
end
endmodule