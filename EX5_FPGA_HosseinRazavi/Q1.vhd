library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VectorMatrix is
    Port (
        clk         : in  STD_LOGIC;
        rst         : in  STD_LOGIC;
        input_a     : in  STD_LOGIC; 
        y0, y1, y2  : out STD_LOGIC_VECTOR(7 downto 0) 
    );
end VectorMatrix;

architecture Behavioral of VectorMatrix is

    type column_type is array (0 to 2) of STD_LOGIC_VECTOR(7 downto 0);

    constant COL0 : column_type := ("00000001", "00000010", "00000100");  
    constant COL1 : column_type := ("00000001", "00000001", "00000001");  
    constant COL2 : column_type := ("00000010", "00000010", "00000001");  
    constant COL3 : column_type := ("00000001", "00000000", "00000001");  

    signal index  : integer range 0 to 3 := 0;

    signal acc0, acc1, acc2 : unsigned(7 downto 0) := (others => '0');

begin

    process(clk, rst)
    begin
        if rst = '1' then
            index <= 0;
            acc0  <= (others => '0');
            acc1  <= (others => '0');
            acc2  <= (others => '0');

        elsif rising_edge(clk) then

            case index is
                    when 0 =>
                        if input_a = '1' then
                            acc0 <= acc0 + unsigned(COL0(0));
                            acc1 <= acc1 + unsigned(COL0(1));
                            acc2 <= acc2 + unsigned(COL0(2));
                        end if;

                    when 1 =>
                        if input_a = '1' then
                            acc0 <= acc0 + unsigned(COL1(0));
                            acc1 <= acc1 + unsigned(COL1(1));
                            acc2 <= acc2 + unsigned(COL1(2));
                        end if;

                    when 2 =>
                        if input_a = '1' then
                            acc0 <= acc0 + unsigned(COL2(0));
                            acc1 <= acc1 + unsigned(COL2(1));
                            acc2 <= acc2 + unsigned(COL2(2));
                        end if;

                    when 3 =>
                        if input_a = '1' then
                            acc0 <= acc0 + unsigned(COL3(0));
                            acc1 <= acc1 + unsigned(COL3(1));
                            acc2 <= acc2 + unsigned(COL3(2));
                        end if;
                end case;

                if index < 3 then
                    index <= index + 1;

                else
                    index <= 0;

                end if;
            end if;
    end process;

    y0 <= std_logic_vector(acc0);
    y1 <= std_logic_vector(acc1);
    y2 <= std_logic_vector(acc2);

end Behavioral;
