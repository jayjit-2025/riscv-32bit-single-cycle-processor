library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity instruction_memory_tb is
end instruction_memory_tb;

architecture Behavioral of instruction_memory_tb is
    signal address     : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal instruction : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.instruction_memory
    port map (
        address     => address,
        instruction => instruction
    );

    stim: process
    begin
        address <= x"00000000"; wait for 10 ns;
        assert instruction = x"002081B3" report "0x00 ADD failed" severity error;

        address <= x"00000004"; wait for 10 ns;
        assert instruction = x"00302023" report "0x04 SW failed" severity error;

        address <= x"00000008"; wait for 10 ns;
        assert instruction = x"00002203" report "0x08 LW failed" severity error;

        address <= x"0000000C"; wait for 10 ns;
        assert instruction = x"00418463" report "0x0C BEQ failed" severity error;

        address <= x"00000034"; wait for 10 ns;
        assert instruction = x"00209463" report "0x34 BNE failed" severity error;

        address <= x"00000040"; wait for 10 ns;
        assert instruction = x"0020C463" report "0x40 BLT failed" severity error;

        address <= x"0000004C"; wait for 10 ns;
        assert instruction = x"0080086F" report "0x4C JAL failed" severity error;

        address <= x"00000054"; wait for 10 ns;
        assert instruction = x"00C80967" report "0x54 JALR failed" severity error;

        address <= x"0000005C"; wait for 10 ns;
        assert instruction = x"12345A37" report "0x5C LUI failed" severity error;

        address <= x"00000060"; wait for 10 ns;
        assert instruction = x"00001A97" report "0x60 AUIPC failed" severity error;

        address <= x"000000FC"; wait for 10 ns;
        assert instruction = x"00000000" report "Default NOP failed" severity error;

        report "All instruction_memory tests passed!" severity note;
        wait;
    end process;
end Behavioral;
