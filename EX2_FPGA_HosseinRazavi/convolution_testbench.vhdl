--Hossein Razavi ; Student ID :40118703 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_convolution is
end tb_convolution;

architecture behavioral of tb_convolution is

    component convolution
        port (
            in1    : in  STD_LOGIC_VECTOR(7 downto 0);
            in2    : in  STD_LOGIC_VECTOR(7 downto 0);
            clk    : in  STD_LOGIC;
            rst    : in  STD_LOGIC;
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    -- Signals to connect to UUT
    signal in1    : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal in2    : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal clk    : STD_LOGIC := '0';
    signal rst    : STD_LOGIC := '1';
    signal output : STD_LOGIC_VECTOR(7 downto 0);

    constant clk_period : time := 20 ns;

begin

    --(UUT)
    uut: convolution
        port map (
            in1    => in1,
            in2    => in2,
            clk    => clk,
            rst    => rst,
            output => output
        );

    -- Clock process
    clk_process : process
    begin
        loop
            clk <= not clk;
            wait for 10 ns;
        end loop;
    end process;

    process
    begin
        wait for 60 ns;
        rst <= '0';

        for i in 0 to 15 loop
            in1 <= std_logic_vector(to_unsigned(i + 1, 8));
            in2 <= std_logic_vector(to_unsigned(2, 8));
            wait for clk_period;
        end loop;

        wait;
    end process;

end behavioral;
