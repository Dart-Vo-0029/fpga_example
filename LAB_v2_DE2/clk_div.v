module clk_div(
    input clk_50,
    input rst,
    input [1:0] freq_adj,
    output reg clk_out,
    output [3:0] hex2,
    output [3:0] hex1,
    output [3:0] hex0,
    output audio_clk,
    output main_clk
);

    localparam sys_freq = 26'd50_000_000;

    reg [25:0] clk_counter_target;
    reg [25:0] counter;
    reg [10:0] clk_push = 11'd0;

    assign audio_clk = clk_push[1];   // ~12.5 MHz
    assign main_clk  = clk_push[9];  // ~48 kHz

    always @(posedge clk_50) begin
        clk_push <= clk_push + 1'b1;
    end

    // Frequency selection logic
    always @(*) begin
        case (freq_adj)
            2'b00: clk_counter_target = 26'd500;
            2'b01: clk_counter_target = 26'd250;
            2'b10: clk_counter_target = 26'd100;
            2'b11: clk_counter_target = 26'd50;
            default: clk_counter_target = 26'd500;
        endcase
    end

    // Clock divider
    always @(posedge clk_50 or negedge rst) begin
        if (!rst) begin
            counter  <= 0;
            clk_out  <= 0;
        end else begin
            if (counter >= clk_counter_target) begin
                counter <= 0;
                clk_out <= ~clk_out;
            end else begin
                counter <= counter + 1;
            end
        end
    end
    assign hex2 = (sys_freq / (2 * clk_counter_target)) / 1_000_000;
    assign hex1 = ((sys_freq / (2 * clk_counter_target)) / 100_000) % 10;
    assign hex0 = ((sys_freq / (2 * clk_counter_target)) / 10_000) % 10;

endmodule
