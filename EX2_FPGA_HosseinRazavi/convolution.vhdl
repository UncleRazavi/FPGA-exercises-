--Hossein Razavi ; Student ID :40118703 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity convolution is 
    port (
        in1   : in  STD_LOGIC_VECTOR(7 downto 0);
        in2   : in  STD_LOGIC_VECTOR(7 downto 0);
        clk   : in  STD_LOGIC;
        rst   : in  STD_LOGIC;
        output  : out STD_LOGIC_VECTOR(7 downto 0)
    );
end convolution;

architecture behavioral of convolution is

    signal counter     : unsigned(3 downto 0) := (others => '0');
    signal acc         : unsigned(15 downto 0) := (others => '0');
    signal output_reg  : unsigned(7 downto 0) := (others => '0');
    signal mul_result  : unsigned(15 downto 0) := (others => '0');
    signal rco         : STD_LOGIC := '0';

begin

    process (clk, rst)
    begin
        if rst = '1' then
            counter     <= (others => '0');
            acc         <= (others => '0');
            output_reg  <= (others => '0');
            rco         <= '0';

        elsif rising_edge(clk) then
            mul_result <= unsigned(in1) * unsigned(in2);

            acc <= acc + mul_result;

            if counter < 10 then
                counter <= counter + 1;
                rco <= '0';
            else
                output_reg <= acc(15 downto 8);  -- Take upper 8 bits
                acc <= (others => '0');
                counter <= (others => '0');
                rco <= '1';
            end if;
        end if;
    end process;

    output <= std_logic_vector(output_reg);

end behavioral;
