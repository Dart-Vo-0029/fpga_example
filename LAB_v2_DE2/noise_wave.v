module noise_wave(
    input  wire clk_use,
	 input sample_req,
    output [15:0] sig_out
);

    reg [7:0] data_rom [0:99];
	 reg [15:0] last_samp;
    reg [6:0] addr=0;
	 assign sig_out =last_samp;

    initial begin
         data_rom[0]  = 8'hD3;  	
			data_rom[1]  = 8'h48;  
			data_rom[2]  = 8'h8F;  
			data_rom[3]  = 8'h22;  
			data_rom[4]  = 8'h65;  
			data_rom[5]  = 8'hAE;  
			data_rom[6]  = 8'h39;  
			data_rom[7]  = 8'hC0;  
			data_rom[8]  = 8'hF7;  
			data_rom[9]  = 8'h76;  
			data_rom[10] = 8'hE4;  
			data_rom[11] = 8'h5B;  
			data_rom[12] = 8'hB7;  
			data_rom[13] = 8'h16;  
			data_rom[14] = 8'h82;  
			data_rom[15] = 8'h41;  
			data_rom[16] = 8'h25;  
			data_rom[17] = 8'hCA;  
			data_rom[18] = 8'h71;  
			data_rom[19] = 8'hDF;  
			data_rom[20] = 8'h59;  
			data_rom[21] = 8'h92;  
			data_rom[22] = 8'h07;  
			data_rom[23] = 8'hA1;  
			data_rom[24] = 8'h31;  
			data_rom[25] = 8'h86;  
			data_rom[26] = 8'h4C;  
			data_rom[27] = 8'hD8;  
			data_rom[28] = 8'h6C;  
			data_rom[29] = 8'hFD;  
			data_rom[30] = 8'h35;  
			data_rom[31] = 8'hBC;  
			data_rom[32] = 8'h19;  
			data_rom[33] = 8'h95;  
			data_rom[34] = 8'h5D;  
			data_rom[35] = 8'hF4;  
			data_rom[36] = 8'h75;  
			data_rom[37] = 8'hAF;  
			data_rom[38] = 8'h27;  
			data_rom[39] = 8'h81;  
			data_rom[40] = 8'h44;  
			data_rom[41] = 8'hFC;  
			data_rom[42] = 8'h66;  
			data_rom[43] = 8'hC7;  
			data_rom[44] = 8'h58;  
			data_rom[45] = 8'h89;  
			data_rom[46] = 8'h2A;  
			data_rom[47] = 8'hB5;  
			data_rom[48] = 8'h13;  
			data_rom[49] = 8'hA3;  
			data_rom[50] = 8'h33;  
			data_rom[51] = 8'hCC;  
			data_rom[52] = 8'h7A;  
			data_rom[53] = 8'hF1;  
			data_rom[54] = 8'h61;  
			data_rom[55] = 8'hBE;  
			data_rom[56] = 8'h2B;  
			data_rom[57] = 8'h8E;  
			data_rom[58] = 8'h05;  
			data_rom[59] = 8'h9C;  
			data_rom[60] = 8'h3C;  
			data_rom[61] = 8'hA9;  
			data_rom[62] = 8'h11;  
			data_rom[63] = 8'hD9;  
			data_rom[64] = 8'h77;  
			data_rom[65] = 8'h94;  
			data_rom[66] = 8'h37;  
			data_rom[67] = 8'hC5;  
			data_rom[68] = 8'h0C;  
			data_rom[69] = 8'hE5;  
			data_rom[70] = 8'h67;  
			data_rom[71] = 8'hA6;  
			data_rom[72] = 8'h46;  
			data_rom[73] = 8'hED;  
			data_rom[74] = 8'h50;  
			data_rom[75] = 8'hD1;  
			data_rom[76] = 8'h17;  
			data_rom[77] = 8'hAC;  
			data_rom[78] = 8'h2E;  
			data_rom[79] = 8'hBF;  
			data_rom[80] = 8'h79;  
			data_rom[81] = 8'hFE;  
			data_rom[82] = 8'h62;  
			data_rom[83] = 8'hC6;  
			data_rom[84] = 8'h1F;  
			data_rom[85] = 8'h84;  
			data_rom[86] = 8'h4B;  
			data_rom[87] = 8'hDB;  
			data_rom[88] = 8'h6E;  
			data_rom[89] = 8'hF0;  
			data_rom[90] = 8'h36;  
			data_rom[91] = 8'hA4;  
			data_rom[92] = 8'h08;  
			data_rom[93] = 8'h8C;  
			data_rom[94] = 8'h42;  
			data_rom[95] = 8'hE8;  
			data_rom[96] = 8'h69;  
			data_rom[97] = 8'hBB;  
			data_rom[98] = 8'h28;  
			data_rom[99] = 8'h91;  
    end


    always @(posedge clk_use) begin
	 if(sample_req) begin
		last_samp<={data_rom[addr]};
	   if (addr ==99)
			addr<=0;
		else
         addr <= addr + 1'b1;
    end
end
endmodule
