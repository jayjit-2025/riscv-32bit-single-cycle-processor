library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
end alu_tb;

architecture Behavioral of alu_tb is

    signal A       : STD_LOGIC_VECTOR(31 downto 0);
    signal B       : STD_LOGIC_VECTOR(31 downto 0);
    signal ALU_Sel : STD_LOGIC_VECTOR(3 downto 0);
    signal Result  : STD_LOGIC_VECTOR(31 downto 0);
    signal Zero    : STD_LOGIC;

begin

    uut: entity work.alu
    port map (
        A       => A,
        B       => B,
        ALU_Sel => ALU_Sel,
        Result  => Result,
        Zero    => Zero
    );

    stimulus: process
    begin

        -- Test 1: ADD
        A <= x"0000000A";
        B <= x"00000014";
        ALU_Sel <= "0000";
        wait for 10 ns;

        assert Result = x"0000001E"
        report "ADD test failed"
        severity error;

        -- Test 2: SUB
        A <= x"00000032";
        B <= x"00000014";
        ALU_Sel <= "0001";
        wait for 10 ns;

        assert Result = x"0000001E"
        report "SUB test failed"
        severity error;

        -- Test 3: Zero detection
        A <= x"0000000A";
        B <= x"0000000A";
        ALU_Sel <= "0001";
        wait for 10 ns;

        assert Zero = '1'
        report "Zero detection failed"
        severity error;

        -- Test 4: AND
        A <= x"0000000F";
        B <= x"00000003";
        ALU_Sel <= "0010";
        wait for 10 ns;
        assert Result = x"00000003" report "AND test failed" severity error;

        -- Test 5: OR
        A <= x"0000000C";
        B <= x"00000003";
        ALU_Sel <= "0011";
        wait for 10 ns;
        assert Result = x"0000000F" report "OR test failed" severity error;

        -- Test 6: XOR
        A <= x"0000000F";
        B <= x"00000003";
        ALU_Sel <= "0100";
        wait for 10 ns;
        assert Result = x"0000000C" report "XOR test failed" severity error;

        -- Test 7: SLT (signed: -5 < 3)
        A <= x"FFFFFFFB";
        B <= x"00000003";
        ALU_Sel <= "0101";
        wait for 10 ns;
        assert Result = x"00000001" report "SLT test failed" severity error;

        -- Test 8: SLL (1 << 4 = 16)
        A <= x"00000001";
        B <= x"00000004";
        ALU_Sel <= "0110";
        wait for 10 ns;
        assert Result = x"00000010" report "SLL test failed" severity error;

        -- Test 9: SRL (16 >> 2 = 4)
        A <= x"00000010";
        B <= x"00000002";
        ALU_Sel <= "0111";
        wait for 10 ns;
        assert Result = x"00000004" report "SRL test failed" severity error;

        -- Test 10: SRA (0xFFFFFFF0 >>> 2 = 0xFFFFFFFC)
        A <= x"FFFFFFF0";
        B <= x"00000002";
        ALU_Sel <= "1000";
        wait for 10 ns;
        assert Result = x"FFFFFFFC" report "SRA test failed" severity error;

        -- Test 11: SLTU (unsigned: 3 < 0xFFFFFFFB)
        A <= x"00000003";
        B <= x"FFFFFFFB";
        ALU_Sel <= "1001";
        wait for 10 ns;
        assert Result = x"00000001" report "SLTU test failed" severity error;

        report "All ALU tests passed!" severity note;

        wait;

    end process;

end Behavioral;