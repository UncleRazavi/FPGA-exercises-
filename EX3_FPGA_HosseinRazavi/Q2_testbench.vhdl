library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_LIFO_Stack is
end tb_LIFO_Stack;

architecture behavior of tb_LIFO_Stack is

    -- Component Declaration
    component LIFO_Stack
        Port (
            clk      : in  STD_LOGIC;
            rst      : in  STD_LOGIC;
            rd_wr    : in  STD_LOGIC;
            data_in  : in  STD_LOGIC_VECTOR(7 downto 0);
            data_out : out STD_LOGIC_VECTOR(7 downto 0);
            full     : out STD_LOGIC;
            empty    : out STD_LOGIC
        );
    end component;

    -- Signals
    signal clk      : STD_LOGIC := '0';
    signal rst      : STD_LOGIC := '0';
    signal rd_wr    : STD_LOGIC := '0';
    signal data_in  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal data_out : STD_LOGIC_VECTOR(7 downto 0);
    signal full     : STD_LOGIC;
    signal empty    : STD_LOGIC;

    -- Clock Period
    constant clk_period : time := 10 ns;

begin

    -- Clock Generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    -- Instantiate the Unit Under Test
    uut: LIFO_Stack
        port map (
            clk      => clk,
            rst      => rst,
            rd_wr    => rd_wr,
            data_in  => data_in,
            data_out => data_out,
            full     => full,
            empty    => empty
        );

    -- Stimulus Process
    stim_proc: process
    begin
        -- Reset
        rst <= '1';
        wait for 2*clk_period;
        rst <= '0';
        wait for clk_period;

        -- Push 3 values: 0xAA, 0xBB, 0xCC
        for i in 0 to 2 loop
            rd_wr   <= '0';  -- Write
            data_in <= std_logic_vector(to_unsigned(16#AA# + i*16#11#, 8));
            wait for clk_period;
        end loop;

        -- Wait a little
        wait for clk_period;

        -- Pop 3 values: should be CC, BB, AA
        for i in 0 to 2 loop
            rd_wr <= '1';  -- Read
            wait for clk_period;
        end loop;

        -- Try popping when empty 
        rd_wr <= '1';
        wait for clk_period;

        -- Push 255 values to check full flag
        for i in 0 to 255 loop
            rd_wr   <= '0';  -- Write
            data_in <= std_logic_vector(to_unsigned(i, 8));
            wait for clk_period;
        end loop;

        -- Try pushing when full 
        rd_wr   <= '0';
        data_in <= x"FF";
        wait for clk_period;

        wait;
    end process;

end behavior;
