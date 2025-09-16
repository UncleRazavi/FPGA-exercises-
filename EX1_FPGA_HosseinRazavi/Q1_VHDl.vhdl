library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity odd_even_logic is
    Port (
        input : in  STD_LOGIC_VECTOR(7 downto 0);
        output : out STD_LOGIC_VECTOR(7 downto 0)
    );
end odd_even_logic;

architecture Behavioral of odd_even_logic is
    signal temp_result : integer;
    signal parity : STD_LOGIC;
begin
    process(input)
    begin
        parity <= input(0) xor input(1) xor input(2) xor input(3) xor
                  input(4) xor input(5) xor input(6) xor input(7);

        if parity = '0' then   --even
            temp_result <= (to_integer(unsigned(input)) + 47) / 2;
        else --odd
            temp_result <= 2 * (to_integer(unsigned(input)) - 37);
        end if;

        -- Assign the result to the output 
        output <= std_logic_vector(to_unsigned(temp_result, 8));
    end process;
end Behavioral;
