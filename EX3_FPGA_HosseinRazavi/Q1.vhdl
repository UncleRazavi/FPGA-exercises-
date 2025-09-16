library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;  
entity DualPortRAM is
    Port (
        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;

        -- Port A 
        rd_wr_a   : in  STD_LOGIC; -- 0: write, 1: read
        addr_a    : in  STD_LOGIC_VECTOR(7 downto 0);
        data_in_a : in  STD_LOGIC_VECTOR(7 downto 0);
        data_out_a: out STD_LOGIC_VECTOR(7 downto 0);

        -- Port B 
        rd_wr_b   : in  STD_LOGIC;
        addr_b    : in  STD_LOGIC_VECTOR(7 downto 0);
        data_in_b : in  STD_LOGIC_VECTOR(7 downto 0);
        data_out_b: out STD_LOGIC_VECTOR(7 downto 0);

        full      : out STD_LOGIC;
        empty     : out STD_LOGIC
    );
end DualPortRAM;

architecture Behavioral of DualPortRAM is

    type ram_type is array(0 to 255) of STD_LOGIC_VECTOR(7 downto 0);
    signal ram : ram_type := (others => (others => '0'));

    signal stack_ptr : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                stack_ptr <= (others => '0');
                data_out_a <= (others => '0');
                data_out_b <= (others => '0');
                full  <= '0';
                empty <= '1';

            else
                -- Full and Empty flags
                if stack_ptr = "11111111" then
                    full <= '1';
                else
                    full <= '0';
                end if;

                if stack_ptr = "00000000" then
                    empty <= '1';
                else
                    empty <= '0';
                end if;

                -- Port A
                if rd_wr_a = '0' and full = '0' then -- Write
                    ram(to_integer(unsigned(addr_a))) <= data_in_a;
                    stack_ptr <= stack_ptr + 1;
                elsif rd_wr_a = '1' and empty = '0' then -- Read
                    data_out_a <= ram(to_integer(unsigned(addr_a)));
                    stack_ptr <= stack_ptr - 1;
                end if;

                -- Port B
                if rd_wr_b = '0' and full = '0' then
                    ram(to_integer(unsigned(addr_b))) <= data_in_b;
                    stack_ptr <= stack_ptr + 1;
                elsif rd_wr_b = '1' and empty = '0' then
                    data_out_b <= ram(to_integer(unsigned(addr_b)));
                    stack_ptr <= stack_ptr - 1;
                end if;

            end if;
        end if;
    end process;

end Behavioral;
