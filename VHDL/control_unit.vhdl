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
        jump       : out STD_LOGIC;
        jalr       : out STD_LOGIC;
        lui        : out STD_LOGIC;
        auipc      : out STD_LOGIC;
        alu_sel    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end control_unit;

architecture Behavioral of control_unit is
begin

    process(opcode, funct3, funct7)
    begin

        reg_write  <= '0';
        mem_read   <= '0';
        mem_write  <= '0';
        mem_to_reg <= '0';
        alu_src    <= '0';
        branch     <= '0';
        jump       <= '0';
        jalr       <= '0';
        lui        <= '0';
        auipc      <= '0';
        alu_sel    <= "0000";

        case opcode is

            -- R-type (ADD, SUB, AND, OR, XOR, SLT, SLTU, SLL, SRL, SRA)
            when "0110011" =>
                reg_write <= '1';
                case funct3 is
                    when "000" =>
                        if funct7 = "0100000" then
                            alu_sel <= "0001"; -- SUB
                        else
                            alu_sel <= "0000"; -- ADD
                        end if;
                    when "111" => alu_sel <= "0010"; -- AND
                    when "110" => alu_sel <= "0011"; -- OR
                    when "100" => alu_sel <= "0100"; -- XOR
                    when "010" => alu_sel <= "0101"; -- SLT
                    when "011" => alu_sel <= "1001"; -- SLTU
                    when "001" => alu_sel <= "0110"; -- SLL
                    when "101" =>
                        if funct7 = "0100000" then
                            alu_sel <= "1000"; -- SRA
                        else
                            alu_sel <= "0111"; -- SRL
                        end if;
                    when others => alu_sel <= "0000";
                end case;

            -- I-type arithmetic/logical (ADDI, SLTI, SLTIU, ANDI, ORI, XORI)
            when "0010011" =>
                reg_write <= '1';
                alu_src <= '1';
                case funct3 is
                    when "001" => alu_sel <= "0110"; -- SLLI
                    when "010" => alu_sel <= "0101"; -- SLTI
                    when "011" => alu_sel <= "1001"; -- SLTIU
                    when "101" =>
                        if funct7 = "0100000" then
                            alu_sel <= "1000"; -- SRAI
                        else
                            alu_sel <= "0111"; -- SRLI
                        end if;
                    when "111" => alu_sel <= "0010"; -- ANDI
                    when "110" => alu_sel <= "0011"; -- ORI
                    when "100" => alu_sel <= "0100"; -- XORI
                    when others => alu_sel <= "0000"; -- ADDI
                end case;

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

            -- Branch instructions (BEQ, BNE, BLT, BGE, BLTU, BGEU)
            when "1100011" =>
                branch <= '1';
                case funct3 is
                    when "001" => alu_sel <= "0001"; -- BNE (SUB, check zero = 0)
                    when "100" => alu_sel <= "0101"; -- BLT (SLT, check lt = 1)
                    when "101" => alu_sel <= "0101"; -- BGE (SLT, check lt = 0)
                    when "110" => alu_sel <= "1001"; -- BLTU (SLTU, check ltu = 1)
                    when "111" => alu_sel <= "1001"; -- BGEU (SLTU, check ltu = 0)
                    when others => alu_sel <= "0001"; -- BEQ (SUB, check zero = 1)
                end case;

            -- JAL (Jump and Link)
            when "1101111" =>
                reg_write <= '1';
                jump <= '1';

            -- JALR (Jump and Link Register)
            when "1100111" =>
                reg_write <= '1';
                alu_src <= '1';
                jalr <= '1';

            -- LUI (Load Upper Immediate)
            when "0110111" =>
                reg_write <= '1';
                lui <= '1';

            -- AUIPC (Add Upper Immediate to PC)
            when "0010111" =>
                reg_write <= '1';
                auipc <= '1';

            when others =>
                null;

        end case;

    end process;

end Behavioral;