library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        opcode     : in STD_LOGIC_VECTOR(6 downto 0);
        funct3     : in STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
        funct7     : in STD_LOGIC_VECTOR(6 downto 0) := (others => '0');
        reg_write  : out STD_LOGIC;
        mem_read   : out STD_LOGIC;
        mem_write  : out STD_LOGIC;
        mem_to_reg : out STD_LOGIC;
        alu_src    : out STD_LOGIC;
        branch     : out STD_LOGIC;
        alu_sel    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end control_unit;

architecture Behavioral of control_unit is
begin

    process(opcode)
    begin

        reg_write  <= '0';
        mem_read   <= '0';
        mem_write  <= '0';
        mem_to_reg <= '0';
        alu_src    <= '0';
        branch     <= '0';
        alu_sel    <= "0000";

        case opcode is

            -- ADD
            when "0110011" =>
                reg_write <= '1';
                alu_sel <= "0000";

            -- LW
            when "0000011" =>
                reg_write <= '1';
                mem_read <= '1';
                mem_to_reg <= '1';
                alu_src <= '1';
                alu_sel <= "0000";

            -- SW
            when "0100011" =>
                mem_write <= '1';
                alu_src <= '1';
                alu_sel <= "0000";

            -- BEQ
            when "1100011" =>
                branch <= '1';
                alu_sel <= "0001";

            when others =>
                null;

        end case;

    end process;

end Behavioral;