library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity immediate_generator_tb is
end immediate_generator_tb;

architecture Behavioral of immediate_generator_tb is
    signal instruction : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal immediate   : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.immediate_generator
    port map (
        instruction => instruction,
        immediate   => immediate
    );

    stim: process
    begin
        -- I-type: ADDI x10, x1, 5 (0x00508513) -> +5
        instruction <= x"00508513";
        wait for 10 ns;
        assert immediate = x"00000005" report "I-type positive imm failed" severity error;

        -- I-type negative: ADDI x1, x1, -1 (0xFFF08093) -> -1
        instruction <= x"FFF08093";
        wait for 10 ns;
        assert immediate = x"FFFFFFFF" report "I-type negative imm failed" severity error;

        -- S-type: SW x3, 0(x0) (0x00302023) -> 0
        instruction <= x"00302023";
        wait for 10 ns;
        assert immediate = x"00000000" report "S-type imm failed" severity error;

        -- B-type: BEQ x3, x4, +8 (0x00418463) -> +8
        instruction <= x"00418463";
        wait for 10 ns;
        assert immediate = x"00000008" report "B-type imm failed" severity error;

        -- J-type: JAL x1, +8 (0x008000EF) -> +8
        instruction <= x"008000EF";
        wait for 10 ns;
        assert immediate = x"00000008" report "J-type imm failed" severity error;

        -- U-type: LUI x1, 0x12345 (0x123450B7) -> 0x12345000
        instruction <= x"123450B7";
        wait for 10 ns;
        assert immediate = x"12345000" report "U-type imm failed" severity error;

        report "All immediate_generator tests passed!" severity note;
        wait;
    end process;
end Behavioral;
