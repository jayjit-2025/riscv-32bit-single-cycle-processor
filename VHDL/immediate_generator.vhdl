library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity immediate_generator is
    Port (
        instruction : in  STD_LOGIC_VECTOR(31 downto 0);
        immediate   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end immediate_generator;

architecture Behavioral of immediate_generator is
begin

    process(instruction)
    begin

        case instruction(6 downto 0) is

            -- I-type: LW, ADDI/ANDI/ORI/XORI, JALR
            when "0000011" | "0010011" | "1100111" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31 downto 20)), 32));

            -- J-type: JAL
            when "1101111" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31) &
                                  instruction(19 downto 12) &
                                  instruction(20) &
                                  instruction(30 downto 21) & '0'), 32));

            -- S-type: SW
            when "0100011" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31 downto 25) &
                                  instruction(11 downto 7)), 32));

            -- B-type: BEQ, BNE, BLT
            when "1100011" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31) &
                                  instruction(7) &
                                  instruction(30 downto 25) &
                                  instruction(11 downto 8) & '0'), 32));

            -- U-type: LUI, AUIPC
            when "0110111" | "0010111" =>
                immediate <= instruction(31 downto 12) & x"000";

            when others =>
                immediate <= (others => '0');

        end case;

    end process;

end Behavioral;
