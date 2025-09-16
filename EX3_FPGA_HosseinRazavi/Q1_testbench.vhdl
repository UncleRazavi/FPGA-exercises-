library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_DualPortRAM is
end tb_DualPortRAM;

architecture behavior of tb_DualPortRAM is

    -- Component Declaration
    component DualPortRAM
        Port (
            clk      : in  STD_LOGIC;
            rst      : in  STD_LOGIC;
            rd_wr_a   : in  STD_LOGIC;
            addr_a    : in  STD_LOGIC_VECTOR(7 downto 0);
            data_in_a : in  STD_LOGIC_VECTOR(7 downto 0);
            data_out_a: out STD_LOGIC_VECTOR(7 downto 0);
            rd_wr_b   : in  STD_LOGIC;
            addr_b    : in  STD_LOGIC_VECTOR(7 downto 0);
            data_in_b : in  STD_LOGIC_VECTOR(7 downto 0);
            data_out_b: out STD_LOGIC_VECTOR(7 downto 0);
            full      : out STD_LOGIC;
            empty     : out STD_LOGIC
        );
    end component;

    -- Signal Declarations
    signal clk       : STD_LOGIC := '0';
    signal rst       : STD_LOGIC := '0';

    signal rd_wr_a   : STD_LOGIC := '0';
    signal addr_a    : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_in_a : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out_a: STD_LOGIC_VECTOR(7 downto 0);

    signal rd_wr_b   : STD_LOGIC := '0';
    signal addr_b    : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_in_b : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out_b: STD_LOGIC_VECTOR(7 downto 0);

    signal full      : STD_LOGIC;
    signal empty     : STD_LOGIC;

    constant clk_period : time := 10 ns;

begin

    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

    -- Instantiate the Unit Under Test (UUT)
    uut: DualPortRAM
        port map (
            clk       => clk,
            rst       => rst,
            rd_wr_a   => rd_wr_a,
            addr_a    => addr_a,
            data_in_a => data_in_a,
            data_out_a=> data_out_a,
            rd_wr_b   => rd_wr_b,
            addr_b    => addr_b,
            data_in_b => data_in_b,
            data_out_b=> data_out_b,
            full      => full,
            empty     => empty
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Apply reset
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for clk_period;

        -- Port A write until full
        for i in 0 to 255 loop
            if full = '0' then
                rd_wr_a <= '0';
                addr_a <= std_logic_vector(to_unsigned(i, 8));
                data_in_a <= std_logic_vector(to_unsigned(i + 10, 8));
                wait for clk_period;
            end if;
        end loop;

        -- Try writing when full 
        addr_a <= x"FF";
        data_in_a <= x"AA";
        wait for clk_period;

        -- Port A read until empty
        for i in 0 to 255 loop
            if empty = '0' then
                rd_wr_a <= '1';
                addr_a <= std_logic_vector(to_unsigned(i, 8));
                wait for clk_period;
            end if;
        end loop;

        -- Try reading when empty 
        rd_wr_a <= '1';
        addr_a <= x"00";
        wait for clk_period;

        -- End simulation
        wait;
    end process;

end behavior;
