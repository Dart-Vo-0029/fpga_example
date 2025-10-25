module FIR_pipe_filter #(
    parameter N_TAPS = 33,          // number of orders 
    parameter COEFF_W = 32,         // width of coefficients
    parameter DATA_W  = 24,         // width of data in/out
    parameter [N_TAPS*COEFF_W-1:0] COEFFS = {
        -32'd12884901, -32'd10093173, -32'd12025908, -32'd12025908,
        -32'd9234179,  -32'd2791728,   32'd7945689,   32'd23192823,
         32'd42949672,  32'd66142496,  32'd92127048,  32'd118755845,
         32'd144310901, 32'd166859479, 32'd184468845, 32'd195635760,
         32'd199501230, 32'd195635760, 32'd184468845, 32'd166859479,
         32'd144310901, 32'd118755845, 32'd92127048,  32'd66142496,
         32'd42949672,  32'd23192823,  32'd7945689,  -32'd2791728,
        -32'd9234179,  -32'd12025908, -32'd12025908, -32'd10093173,
        -32'd12884901
    }
)(
    input                    clk,
    input                    rst_n,
	 input 						  flag,
    input  [DATA_W-1:0]      line_in,   // 24 in
    output [DATA_W-1:0]      line_out   // 24 out
);


    reg  signed [31:0] 			in_reg;
    reg  signed [63:0] 			mult_reg   [0:N_TAPS-1];
    reg  signed [63:0] 			sum_reg    [0:N_TAPS-1];
    reg  signed [63:0] 			mult_pipe  [0:N_TAPS-1];
    reg  signed [63:0] 			sum_pipe   [0:N_TAPS-1];
    wire signed [COEFF_W-1:0] coeffs 	  [0:N_TAPS-1];

    localparam SHIFT_BITS = COEFF_W - DATA_W;

    genvar m;
    generate
        for (m = 0; m < N_TAPS; m = m + 1) begin : coeff_unpack
            assign coeffs[m] = COEFFS[(m+1)*COEFF_W - 1 : m*COEFF_W];
        end
    endgenerate

    integer o;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            in_reg <= 32'd0;
            for (o = 0; o < N_TAPS; o = o + 1) begin
                mult_pipe[o] <= 64'd0;
                sum_pipe[o]  <= 64'd0;
            end
        end else begin
            // Align input with coefficient width
            in_reg <= {line_in, {SHIFT_BITS{1'b0}}};

            for (o = 0; o < N_TAPS; o = o + 1) begin
                mult_pipe[o] <= mult_reg[o];
                sum_pipe[o]  <= sum_reg[o];
            end
        end
    end

    integer i, j;
    always @(*) begin
        // multiply stage
        for (i = 0; i < N_TAPS; i = i + 1) begin
            mult_reg[i] = in_reg * coeffs[i];
        end

        for (j = 0; j < N_TAPS-1; j = j + 1) begin
            sum_reg[j] = mult_pipe[j] + sum_pipe[j+1];
        end
        sum_reg[N_TAPS-1] = mult_pipe[N_TAPS-1];
    end

    assign line_out = sum_reg[0] >>> (64 - DATA_W);

endmodule
