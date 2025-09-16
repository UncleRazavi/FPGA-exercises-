library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VectorReceiver is
    Port (
        clk        : in  STD_LOGIC;
        rst        : in  STD_LOGIC;
        input_data : in  STD_LOGIC_VECTOR(7 downto 0);
        A_out      : out STD_LOGIC_VECTOR(31 downto 0);
        B_out      : out STD_LOGIC_VECTOR(31 downto 0);
        C_out      : out STD_LOGIC_VECTOR(31 downto 0)
    );
end VectorReceiver;

architecture Behavioral of VectorReceiver is

    type vector is array(0 to 3) of STD_LOGIC_VECTOR(7 downto 0);
    signal A, B, C : vector := (others => (others => '0'));

    signal counter     : integer range 0 to 11 := 0;
    signal index   : integer range 0 to 2 := 0;  -- 0: A, 1: B, 2: C
    signal vector_index: integer range 0 to 3 := 0;  -- 0 to 3 

begin

    process(clk, rst)
    begin
        if rst = '1' then
            counter       <= 0;
            index     <= 0;
            vector_index  <= 0;
            A             <= (others => (others => '0'));
            B             <= (others => (others => '0'));
            C             <= (others => (others => '0'));

        elsif rising_edge(clk) then
            
            case index is
                when 0 => A(vector_index) <= input_data;
                when 1 => B(vector_index) <= input_data;
                when 2 => C(vector_index) <= input_data;
                when others => null;
            end case;

            if index = 2 then
                index <= 0;
                if vector_index = 3 then
                    vector_index <= 0;
                else
                    vector_index <= vector_index + 1;
                end if;
            else
                index <= index + 1;
            end if;

            if counter < 11 then
                counter <= counter + 1;
            else
                counter <= 0;
            end if;
        end if;
    end process;

    A_out <= A(3) & A(2) & A(1) & A(0);
    B_out <= B(3) & B(2) & B(1) & B(0);
    C_out <= C(3) & C(2) & C(1) & C(0);

end Behavioral;
