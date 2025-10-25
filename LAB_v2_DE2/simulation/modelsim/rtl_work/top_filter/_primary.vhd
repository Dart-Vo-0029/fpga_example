library verilog;
use verilog.vl_types.all;
entity top_filter is
    port(
        clk             : in     vl_logic;
        rst_n           : in     vl_logic;
        data_in         : in     vl_logic_vector(23 downto 0);
        data_out        : out    vl_logic_vector(23 downto 0)
    );
end top_filter;
