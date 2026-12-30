library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    Port (
        address     : in STD_LOGIC_VECTOR(31 downto 0);
        instruction : out STD_LOGIC_VECTOR(31 downto 0)
    );
end instruction_memory;

architecture Behavioral of instruction_memory is
begin

    process(address)
    begin

        case address(7 downto 2) is

            -- ADD x3, x1, x2
            when "000000" =>
                instruction <= x"002081B3";

            -- SW x3, 0(x0)
            when "000001" =>
                instruction <= x"00302023";

            -- LW x4, 0(x0)
            when "000010" =>
                instruction <= x"00002203";

            -- BEQ x3, x4, +8
            when "000011" =>
                instruction <= x"00418463";

            -- ADD x5, x1, x1 (should be skipped)
            when "000100" =>
                instruction <= x"001082B3";

            -- ADD x6, x1, x2
            when "000101" =>
                instruction <= x"00208333";

            -- SUB x7, x2, x1 (20 - 10 = 10)
            when "000110" =>
                instruction <= x"401103B3";

            -- AND x8, x2, x1 (20 & 10 = 0)
            when "000111" =>
                instruction <= x"00117433";

            -- OR x9, x2, x1 (20 | 10 = 30)
            when "001000" =>
                instruction <= x"001164B3";

            -- ADDI x10, x1, 5 (10 + 5 = 15)
            when "001001" =>
                instruction <= x"00508513";

            -- ANDI x11, x1, 15 (10 & 15 = 10)
            when "001010" =>
                instruction <= x"00F0F593";

            -- ORI x12, x1, 5 (10 | 5 = 15)
            when "001011" =>
                instruction <= x"0050E613";

            -- XORI x13, x1, 15 (10 ^ 15 = 5)
            when "001100" =>
                instruction <= x"00F0C693";

            -- BNE x1, x2, +8 (taken: 10 != 20 -> 0x3C)
            when "001101" =>
                instruction <= x"00209463";

            -- ADD x14, x1, x1 (skipped by BNE)
            when "001110" =>
                instruction <= x"00108733";

            -- BNE x1, x1, +8 (not taken: 10 == 10 -> 0x40)
            when "001111" =>
                instruction <= x"00109463";

            -- BLT x1, x2, +8 (taken: 10 < 20 -> 0x48)
            when "010000" =>
                instruction <= x"0020C463";

            -- ADD x15, x1, x1 (skipped by BLT)
            when "010001" =>
                instruction <= x"001087B3";

            -- BLT x2, x1, +8 (not taken: 20 < 10 false -> 0x4C)
            when "010010" =>
                instruction <= x"00114463";

            -- JAL x16, +8 (jump to 0x54, link x16 = 0x50)
            when "010011" =>
                instruction <= x"0080086F";

            -- ADD x17, x1, x1 (skipped by JAL)
            when "010100" =>
                instruction <= x"001088B3";

            -- JALR x18, x16, 12 (jump to 0x50 + 12 = 0x5C, link x18 = 0x58)
            when "010101" =>
                instruction <= x"00C80967";

            -- ADD x19, x1, x1 (skipped by JALR)
            when "010110" =>
                instruction <= x"001089B3";

            -- LUI x20, 0x12345 (x20 = 0x12345000)
            when "010111" =>
                instruction <= x"12345A37";

            -- AUIPC x21, 0x00001 (x21 = 0x60 + 0x1000 = 0x1060)
            when "011000" =>
                instruction <= x"00001A97";

            when others =>
                instruction <= x"00000000";

        end case;

    end process;

end Behavioral;