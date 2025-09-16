library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_odd_even_logic is
end tb_odd_even_logic;

architecture Behavioral of tb_odd_even_logic is
    signal input  : std_logic_vector(7 downto 0);
    signal output : std_logic_vector(7 downto 0);

    component odd_even_logic
        Port (
            input : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

begin
    uut: odd_even_logic
        port map (
            input => input,
            output => output
        );

    stimulus: process
    begin
        -- Test 1: even number of 1s (0b00001111 = 15, 4 ones)
        input <= "00001111";
        wait for 10 ns;

        -- Test 2: odd number of 1s (0b00000111 = 7, 3 ones)
        input <= "00000111";
        wait for 10 ns;

        -- Test 3: even number of 1s (0b11110000 = 240, 4 ones)
        input <= "11110000";
        wait for 10 ns;

        -- Test 4: odd number of 1s (0b11100000 = 224, 3 ones)
        input <= "11100000";
        wait for 10 ns;

        -- Test 5: even (all ones = 8 ones)
        input <= "11111111";
        wait for 10 ns;

        -- Test 6: odd (only one 1)
        input <= "00000001";
        wait for 10 ns;

        -- Test 7: zero input (0 ones, even)
        input <= "00000000";
        wait for 10 ns;

        wait;
    end process;
end Behavioral;
