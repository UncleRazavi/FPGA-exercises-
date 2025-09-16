library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity freq_divider_duty is
    Port (
        clk_in     : in  std_logic;
        reset      : in  std_logic;
        duty_ctrl  : in  std_logic_vector(3 downto 0); 
        clk_out    : out std_logic
    );
end freq_divider_duty;

architecture Behavioral of freq_divider_duty is
    signal counter     : unsigned(6 downto 0) := (others => '0'); 
    signal duty_limit  : unsigned(6 downto 0) := (others => '0');
    signal out_signal  : std_logic := '0';
begin
    process(clk_in, reset)
    begin
        if reset = '1' then
            counter    <= (others => '0');
            out_signal <= '0';
        elsif rising_edge(clk_in) then
            if counter = 99 then
                counter <= (others => '0');
            else
                counter <= counter + 1;
            end if;

            duty_limit <= resize(unsigned(duty_ctrl) * 10, 7);

            if counter < duty_limit then
                out_signal <= '1';
            else
                out_signal <= '0';
            end if;
        end if;
    end process;

    clk_out <= out_signal;
end Behavioral;
