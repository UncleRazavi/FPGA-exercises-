library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity stopwatch is
    Port (
        clk       : in  std_logic;
        rst       : in  std_logic;
        start     : in  std_logic;
        centisec  : out std_logic_vector(6 downto 0);
        sec       : out std_logic_vector(6 downto 0);
        min       : out std_logic_vector(6 downto 0)
    );
end stopwatch;

architecture Behavioral of stopwatch is
    signal cnt_100Hz  : unsigned(6 downto 0) := (others => '0'); 
    signal sec_int    : unsigned(6 downto 0) := (others => '0'); 
    signal min_int    : unsigned(6 downto 0) := (others => '0'); 
begin
    process(clk, rst)
    begin
        if rst = '1' then
            cnt_100Hz <= (others => '0');
            sec_int   <= (others => '0');
            min_int   <= (others => '0');

        elsif rising_edge(clk) then
            if start = '1' then
                if cnt_100Hz = 99 then
                    cnt_100Hz <= (others => '0');

                    if sec_int = 59 then
                        sec_int <= (others => '0');

                        if min_int = 59 then
                            min_int <= (others => '0'); -- reset after 59:59.99
                        else
                            min_int <= min_int + 1;
                        end if;
                    else
                        sec_int <= sec_int + 1;
                    end if;

                else
                    cnt_100Hz <= cnt_100Hz + 1;
                end if;
            end if;
        end if;
    end process;

    centisec <= std_logic_vector(cnt_100Hz);
    sec      <= std_logic_vector(sec_int);
    min      <= std_logic_vector(min_int);
end Behavioral;
