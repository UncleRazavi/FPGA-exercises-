--Hossein Razavi 
--Student ID :40118703

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SPI_Protocol is
    Port (
        clk              : in std_logic;  -- System clock
        spi_clk          : in std_logic;  -- SPI clock
        data_in          : in std_logic_vector(7 downto 0);
        data_ready       : in std_logic;
        miso_in          : in std_logic;
        miso             : in std_logic;

        mosi             : out std_logic;
        cs               : out std_logic;
        sck              : out std_logic;
        received_data    : out std_logic_vector(7 downto 0);
        data_ready_out   : out std_logic
    );
end SPI_Protocol;

architecture Behavioral of SPI_Protocol is

    type state_type is (IDLE, SEND, TRANSCEIVE);
    signal state, next_state : state_type := IDLE;

    signal cs_reg          : std_logic := '1';
    signal mosi_reg        : std_logic := '0';
    signal data_ready_flag : std_logic := '0';

    signal shift_reg_tx    : std_logic_vector(7 downto 0) := (others => '0');
    signal shift_reg_rx    : std_logic_vector(7 downto 0) := (others => '0');

    signal bit_counter_tx  : integer range 0 to 8 := 0;  -- 0 to 8 to count 8 bits
    signal bit_counter_rx  : integer range 0 to 8 := 0;

    signal send_active     : std_logic := '0';
    signal recv_active     : std_logic := '0';

begin

    cs            <= cs_reg;
    mosi          <= mosi_reg;
    sck           <= spi_clk;
    received_data <= shift_reg_rx;
    data_ready_out <= data_ready_flag;

    -- FSM 
    process(clk)
    begin
        if rising_edge(clk) then
            case state is
                when IDLE =>
                    cs_reg          <= '1';
                    data_ready_flag <= '0';
                    send_active     <= '0';
                    recv_active     <= '0';

                    if data_ready = '1' then
                        shift_reg_tx <= data_in;
                        cs_reg       <= '0';
                        send_active  <= '1';
                        bit_counter_tx <= 0;  -- reset counter at SPI clk process
                        next_state   <= SEND;

                    elsif miso_in = '1' then
                        cs_reg       <= '0';
                        recv_active  <= '1';
                        bit_counter_rx <= 0;  -- reset counter at SPI clk process
                        shift_reg_rx <= (others => '0');
                        next_state   <= TRANSCEIVE;

                    else
                        next_state <= IDLE;
                    end if;

                when SEND =>
                    if send_active = '0' then  
                        cs_reg     <= '1';
                        next_state <= IDLE;
                    else
                        next_state <= SEND;
                    end if;

                when TRANSCEIVE =>
                    if recv_active = '0' then 
                        cs_reg          <= '1';
                        data_ready_flag <= '1';
                        next_state      <= IDLE;
                    else
                        next_state <= TRANSCEIVE;
                    end if;
            end case;
            state <= next_state;
        end if;
    end process;

    -- SPI Logic 
    process(spi_clk)
    begin
        if rising_edge(spi_clk) then
            if send_active = '1' then
                mosi_reg <= shift_reg_tx(7);
                shift_reg_tx <= shift_reg_tx(6 downto 0) & '0';
                if bit_counter_tx = 7 then
                    bit_counter_tx <= 0;
                    send_active <= '0';  -- signal done to FSM 
                else
                    bit_counter_tx <= bit_counter_tx + 1;
                end if;
            end if;
        end if;
    end process;

    -- SPI Receive Logic
    process(spi_clk)
    begin
        if rising_edge(spi_clk) then
            if recv_active = '1' then
                shift_reg_rx <= shift_reg_rx(6 downto 0) & miso;
                if bit_counter_rx = 7 then
                    bit_counter_rx <= 0;
                    recv_active <= '0';  -- signal done to FSM 
                else
                    bit_counter_rx <= bit_counter_rx + 1;
                end if;
            end if;
        end if;
    end process;

end Behavioral;
