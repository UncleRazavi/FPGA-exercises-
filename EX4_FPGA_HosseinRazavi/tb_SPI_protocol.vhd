--Hossein Razavi 
--Student ID :40118703

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_SPI_Protocol is
end tb_SPI_Protocol;

architecture Behavioral of tb_SPI_Protocol is

    -- Component Declaration
    component SPI_Protocol is
        Port (
            clk            : in std_logic;
            spi_clk        : in std_logic;
            data_in        : in std_logic_vector(7 downto 0);
            data_ready     : in std_logic;
            miso_in        : in std_logic;
            miso           : in std_logic;

            mosi           : out std_logic;
            cs             : out std_logic;
            sck            : out std_logic;
            received_data  : out std_logic_vector(7 downto 0);
            data_ready_out : out std_logic
        );
    end component;

    signal clk_tb            : std_logic := '0';
    signal spi_clk_tb        : std_logic := '0';
    signal data_in_tb        : std_logic_vector(7 downto 0) := (others => '0');
    signal data_ready_tb     : std_logic := '0';
    signal miso_in_tb        : std_logic := '0';
    signal miso_tb           : std_logic := '0';

    signal mosi_tb           : std_logic;
    signal cs_tb             : std_logic;
    signal sck_tb            : std_logic;
    signal received_data_tb  : std_logic_vector(7 downto 0);
    signal data_ready_out_tb : std_logic;

    -- Clock periods
    constant CLK_PERIOD     : time := 10 ns;
    constant SPI_CLK_PERIOD : time := 40 ns;

begin

    -- Instantiate the DUT
    uut: SPI_Protocol
        port map (
            clk            => clk_tb,
            spi_clk        => spi_clk_tb,
            data_in        => data_in_tb,
            data_ready     => data_ready_tb,
            miso_in        => miso_in_tb,
            miso           => miso_tb,

            mosi           => mosi_tb,
            cs             => cs_tb,
            sck            => sck_tb,
            received_data  => received_data_tb,
            data_ready_out => data_ready_out_tb
        );

    -- System clock generation
    clk_process: process
    begin
        clk_tb <= '0';
        wait for CLK_PERIOD / 2;
        clk_tb <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- SPI clock generation
    spi_clk_process: process
    begin
        spi_clk_tb <= '0';
        wait for SPI_CLK_PERIOD / 2;
        spi_clk_tb <= '1';
        wait for SPI_CLK_PERIOD / 2;
    end process;

    process
    begin
        -- Wait for 100 ns
        wait for 100 ns;

        -- Send 0xA5 over SPI
        data_in_tb <= x"A5";
        data_ready_tb <= '1';
        miso_in_tb <= '0';
        miso_tb <= '0';
        wait for CLK_PERIOD;
        data_ready_tb <= '0';

        -- Wait for the send operation to complete (8 SPI clock cycles)
        wait for SPI_CLK_PERIOD * 10;

        miso_in_tb <= '1';

        -- Prepare to send 0x3C from MISO, bit by bit
        -- Send bits MSB first: 0x3C = 0011 1100

        -- Bit 7
        miso_tb <= '0';
        wait for SPI_CLK_PERIOD;

        -- Bit 6
        miso_tb <= '0';
        wait for SPI_CLK_PERIOD;

        -- Bit 5
        miso_tb <= '1';
        wait for SPI_CLK_PERIOD;

        -- Bit 4
        miso_tb <= '1';
        wait for SPI_CLK_PERIOD;

        -- Bit 3
        miso_tb <= '1';
        wait for SPI_CLK_PERIOD;

        -- Bit 2
        miso_tb <= '1';
        wait for SPI_CLK_PERIOD;

        -- Bit 1
        miso_tb <= '0';
        wait for SPI_CLK_PERIOD;

        -- Bit 0
        miso_tb <= '0';
        wait for SPI_CLK_PERIOD;

        miso_in_tb <= '0';

        -- Wait for some time 
        wait for 100 ns;

        wait;
    end process;

end Behavioral;
