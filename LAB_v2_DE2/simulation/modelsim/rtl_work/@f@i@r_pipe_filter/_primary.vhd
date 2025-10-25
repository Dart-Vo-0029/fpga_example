library verilog;
use verilog.vl_types.all;
entity FIR_pipe_filter is
    generic(
        N_TAPS          : integer := 33;
        COEFF_W         : integer := 32;
        DATA_W          : integer := 24;
        COEFFS          : vl_logic_vector
    );
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        line_in         : in     vl_logic_vector;
        line_out        : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of N_TAPS : constant is 1;
    attribute mti_svvh_generic_type of COEFF_W : constant is 1;
    attribute mti_svvh_generic_type of DATA_W : constant is 1;
    attribute mti_svvh_generic_type of COEFFS : constant is 4;
end FIR_pipe_filter;
