library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_freq_divider_duty is
end tb_freq_divider_duty;

architecture simulation of tb_freq_divider_duty is
    signal clk_in    : std_logic := '0';
    signal reset     : std_logic := '0';
    signal duty_ctrl : std_logic_vector(3 downto 0) := "0101"; 
    signal clk_out   : std_logic;

    component freq_divider_duty
        Port (
            clk_in     : in  std_logic;
            reset      : in  std_logic;
            duty_ctrl  : in  std_logic_vector(3 downto 0);
            clk_out    : out std_logic
        );
    end component;

begin
    uut: freq_divider_duty
        port map (
            clk_in     => clk_in,
            reset      => reset,
            duty_ctrl  => duty_ctrl,
            clk_out    => clk_out
        );

    process
    begin
        -- Generate clock (10ns)
        clk_in <= '0';
        wait for 5 ns;
        clk_in <= '1';
        wait for 5 ns;
        --reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        -- 50% duty cycle
        duty_ctrl <= "0101";  
        wait for 1000 ns;

        --  30% duty cycle
        duty_ctrl <= "0011";  
        wait for 1000 ns;

        --  80% duty cycle
        duty_ctrl <= "1000";  
        wait for 1000 ns;

        wait;
    end process;

end simulation;
