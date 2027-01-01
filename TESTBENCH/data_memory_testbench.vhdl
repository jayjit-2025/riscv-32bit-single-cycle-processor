library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity data_memory_tb is
end data_memory_tb;

architecture Behavioral of data_memory_tb is
    signal clk        : STD_LOGIC := '0';
    signal mem_read   : STD_LOGIC := '0';
    signal mem_write  : STD_LOGIC := '0';
    signal address    : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal read_data  : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.data_memory
    port map (
        clk => clk, mem_read => mem_read, mem_write => mem_write,
        address => address, write_data => write_data, read_data => read_data
    );

    stim: process
    begin
        address <= x"00000000"; write_data <= x"0000001E"; mem_write <= '1';
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        mem_write <= '0'; mem_read <= '1';
        wait for 5 ns;
        assert read_data = x"0000001E" report "data_memory write/read failed" severity error;

        mem_read <= '0'; wait for 5 ns;
        assert read_data = x"00000000" report "data_memory mem_read=0 failed" severity error;

        -- Multi-address write/read check at 0x04 and 0x08
        address <= x"00000004"; write_data <= x"12345678"; mem_write <= '1';
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        address <= x"00000008"; write_data <= x"AABBCCDD";
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        mem_write <= '0'; mem_read <= '1';

        address <= x"00000004"; wait for 5 ns;
        assert read_data = x"12345678" report "data_memory 0x04 failed" severity error;
        address <= x"00000008"; wait for 5 ns;
        assert read_data = x"AABBCCDD" report "data_memory 0x08 failed" severity error;
        address <= x"00000000"; wait for 5 ns;
        assert read_data = x"0000001E" report "data_memory 0x00 persistence failed" severity error;

        report "All data_memory tests passed!" severity note;
        wait;
    end process;
end Behavioral;
