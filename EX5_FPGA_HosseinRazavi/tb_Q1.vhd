library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VectorMatrix_tb is
end VectorMatrix_tb;

architecture Behavioral of VectorMatrix_tb is

    component VectorMatrix
        Port (
            clk     : in  STD_LOGIC;
            rst     : in  STD_LOGIC;
            input_a : in  STD_LOGIC;
            y0, y1, y2 : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal clk_tb     : STD_LOGIC := '0';
    signal rst_tb     : STD_LOGIC := '1';
    signal input_a_tb : STD_LOGIC := '0';
    signal y0_tb, y1_tb, y2_tb : STD_LOGIC_VECTOR(7 downto 0);

    -- Test vector A = [1, 0, 1, 1]
    constant A0 : STD_LOGIC := '1';
    constant A1 : STD_LOGIC := '0';
    constant A2 : STD_LOGIC := '1';
    constant A3 : STD_LOGIC := '1';

begin
    clk_tb <= not clk_tb after 10 ns;

    -- Instantiate the Unit Under Test (UUT)
    UUT: VectorMatrix
        Port Map (
            clk     => clk_tb,
            rst     => rst_tb,
            input_a => input_a_tb,
            y0      => y0_tb,
            y1      => y1_tb,
            y2      => y2_tb
        );

    process
    begin
        -- Reset 
        wait for 10 ns;
        rst_tb <= '0';

        wait until rising_edge(clk_tb);
        input_a_tb <= A0;
        
        wait until rising_edge(clk_tb);
        input_a_tb <= A1;
        
        wait until rising_edge(clk_tb);
        input_a_tb <= A2;
        
        wait until rising_edge(clk_tb);
        input_a_tb <= A3;

        wait for 50 ns;

        
        wait;
    end process;

end Behavioral;
