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

            when others =>
                instruction <= x"00000000";

        end case;

    end process;

end Behavioral;