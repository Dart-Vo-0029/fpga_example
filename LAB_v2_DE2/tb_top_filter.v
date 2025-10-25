`timescale 1us/1ns   // 1 microsecond time unit, 1 ns precision

module tb_top_filter;

    // Clock and reset
    reg clk;
    reg rst_n;

    // DUT I/O
    reg  [23:0] data_in;
    wire [23:0] data_out;

    // Instantiate DUT
    top_filter dut (
        .clk(clk),
        .rst_n(rst_n),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation: 50 kHz sampling frequency (T = 20 us)
    // You can adjust this depending on your filter’s Fs.
    localparam real CLK_PERIOD = 20.0; // 20 us -> 50 kHz sample rate

    always #(CLK_PERIOD/2) clk = ~clk;

    // Simulation parameters
    localparam real FS      = 50_000.0; // sampling rate 50 kHz
    localparam real F_SIGNAL = 1_000.0; // 1 kHz sine wave
    localparam real F_NOISE  = 10_000.0; // 10 kHz noise
    localparam integer NUM_SAMPLES = 500; // simulate 500 samples

    // Generate test input
    integer n;
    real t;
    real sine_signal, noise_signal, mixed_signal;

    initial begin
        $dumpfile("tb_top_filter.vcd");   // waveform dump file
        $dumpvars(0, tb_top_filter);

        clk = 0;
        rst_n = 0;
        data_in = 0;
        #100;
        rst_n = 1;

        // Generate sine + noise for NUM_SAMPLES
        for (n = 0; n < NUM_SAMPLES; n = n + 1) begin
            t = n / FS;  // time in seconds

            sine_signal  = $sin(2.0 * 3.1415926 * F_SIGNAL * t);   // 1 kHz
            noise_signal = 0.4 * $sin(2.0 * 3.1415926 * F_NOISE * t); // 10 kHz, 40% amplitude
            mixed_signal = sine_signal + noise_signal;

            // Scale to 24-bit signed range (-2^23 to +2^23 - 1)
            data_in = $rtoi(mixed_signal * (2.0**23 - 1));

            @(posedge clk);
        end

        // Run a few extra cycles for filter output to settle
        repeat (100) @(posedge clk);

        $finish;
    end

endmodule
