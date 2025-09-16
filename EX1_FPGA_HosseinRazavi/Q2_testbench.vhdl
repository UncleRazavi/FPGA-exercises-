library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_stopwatch is
end tb_stopwatch;

architecture simulation of tb_stopwatch is
    signal clk       : std_logic := '0';
    signal rst       : std_logic := '0';
    signal start     : std_logic := '0';
    signal centisec  : std_logic_vector(6 downto 0);
    signal sec       : std_logic_vector(6 downto 0);
    signal min       : std_logic_vector(6 downto 0);

    component stopwatch
        Port (
            clk       : in  std_logic;
            rst       : in  std_logic;
            start     : in  std_logic;
            centisec  : out std_logic_vector(6 downto 0);
            sec       : out std_logic_vector(6 downto 0);
            min       : out std_logic_vector(6 downto 0)
        );
    end component;

begin
    uut: stopwatch
        port map (
            clk => clk,
            rst => rst,
            start => start,
            centisec => centisec,
            sec => sec,
            min => min
        );

-- Clock generation (10 ns period = 100 MHz)
process
begin
    clk <= '0'; wait for 5 ns;
    clk <= '1'; wait for 5 ns;

end process;

    process
    
        begin
            -- Reset
            rst <= '1';
            wait for 20 ns;
            rst <= '0';
            wait for 20 ns;

            -- Start stopwatch
            start <= '1';
            wait for 1000 ns;

            -- Stop stopwatch
            start <= '0';
            wait for 200 ns;

            -- Reset again
            rst <= '1';
            wait for 10 ns;
            rst <= '0';

            wait;
        end process;
end simulation;
