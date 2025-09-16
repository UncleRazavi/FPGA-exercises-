library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity LIFO_Stack is
    Port (
        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;
        rd_wr    : in  STD_LOGIC;  -- '0' for push (write), '1' for pop (read)
        data_in  : in  STD_LOGIC_VECTOR(7 downto 0);
        data_out : out STD_LOGIC_VECTOR(7 downto 0);
        full     : out STD_LOGIC;
        empty    : out STD_LOGIC
    );
end LIFO_Stack;

architecture Behavioral of LIFO_Stack is

    type ram_type is array(0 to 255) of STD_LOGIC_VECTOR(7 downto 0);
    signal ram        : ram_type := (others => (others => '0'));
    signal stack_ptr  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                stack_ptr <= (others => '0');
                data_out  <= (others => '0');
                full  <= '0';
                empty <= '1';

            else
                -- Update full and empty flags
                full  <= '1' when stack_ptr = "11111111" else '0';
                empty <= '1' when stack_ptr = "00000000" else '0';

                if rd_wr = '0' and full = '0' then  -- Push
                    ram(to_integer(unsigned(stack_ptr))) <= data_in;
                    stack_ptr <= stack_ptr + 1;

                elsif rd_wr = '1' and empty = '0' then  -- Pop
                    stack_ptr <= stack_ptr - 1;
                    data_out <= ram(to_integer(unsigned(stack_ptr - 1)));
                end if;

            end if;
        end if;
    end process;

end Behavioral;
