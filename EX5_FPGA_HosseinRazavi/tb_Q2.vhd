library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VectorReceiver_tb is
end VectorReceiver_tb;

architecture Behavioral of VectorReceiver_tb is

    -- Component declaration for Unit Under Test (UUT)
    component VectorReceiver
        Port (
            clk        : in  STD_LOGIC;
            rst        : in  STD_LOGIC;
            input_data : in  STD_LOGIC_VECTOR(7 downto 0);
            A_out      : out STD_LOGIC_VECTOR(31 downto 0);
            B_out      : out STD_LOGIC_VECTOR(31 downto 0);
            C_out      : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    signal clk_tb        : STD_LOGIC := '0';
    signal rst_tb        : STD_LOGIC := '1';
    signal input_data_tb : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal A_out_tb, B_out_tb, C_out_tb : STD_LOGIC_VECTOR(31 downto 0);

    type test_vector_array is array (0 to 11) of STD_LOGIC_VECTOR(7 downto 0);
    constant test_vector : test_vector_array := (
        "00000001", "00000010", "00000100", "00000011", -- A
        "00001000", "00001001", "00001010", "00001011", -- B
        "00010000", "00010001", "00010010", "00010011"  -- C
    );

begin

    clk_tb <= not clk_tb after 10 ns;

    -- Instantiate Unit Under Test (UUT)
    UUT: VectorReceiver
        Port Map (
            clk        => clk_tb,
            rst        => rst_tb,
            input_data => input_data_tb,
            A_out      => A_out_tb,
            B_out      => B_out_tb,
            C_out      => C_out_tb
        );

    process
    begin
        --reset
        wait for 15 ns;
        rst_tb <= '0';

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(0);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(1);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(2);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(3);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(4);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(5);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(6);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(7);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(8);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(9);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(10);

        wait until rising_edge(clk_tb);
        input_data_tb <= test_vector(11);

        wait for 50 ns;

        wait;
    end process;

end Behavioral;
