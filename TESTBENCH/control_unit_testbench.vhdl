library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit_tb is
end control_unit_tb;

architecture Behavioral of control_unit_tb is
    signal opcode     : STD_LOGIC_VECTOR(6 downto 0) := (others => '0');
    signal funct3     : STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal funct7     : STD_LOGIC_VECTOR(6 downto 0) := (others => '0');
    signal reg_write  : STD_LOGIC;
    signal mem_read   : STD_LOGIC;
    signal mem_write  : STD_LOGIC;
    signal mem_to_reg : STD_LOGIC;
    signal alu_src    : STD_LOGIC;
    signal branch     : STD_LOGIC;
    signal jump       : STD_LOGIC;
    signal jalr       : STD_LOGIC;
    signal lui        : STD_LOGIC;
    signal auipc      : STD_LOGIC;
    signal alu_sel    : STD_LOGIC_VECTOR(3 downto 0);
begin
    uut: entity work.control_unit
    port map (
        opcode => opcode, funct3 => funct3, funct7 => funct7,
        reg_write => reg_write, mem_read => mem_read, mem_write => mem_write,
        mem_to_reg => mem_to_reg, alu_src => alu_src, branch => branch,
        jump => jump, jalr => jalr, lui => lui, auipc => auipc, alu_sel => alu_sel
    );

    stim: process
    begin
        -- ADD
        opcode <= "0110011"; funct3 <= "000"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and alu_sel = "0000" report "ADD control failed" severity error;

        -- SUB
        funct7 <= "0100000";
        wait for 10 ns;
        assert reg_write = '1' and alu_sel = "0001" report "SUB control failed" severity error;

        -- SLTU
        funct3 <= "011"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and alu_sel = "1001" report "SLTU control failed" severity error;

        -- SRA
        funct3 <= "101"; funct7 <= "0100000";
        wait for 10 ns;
        assert reg_write = '1' and alu_sel = "1000" report "SRA control failed" severity error;

        -- LW
        opcode <= "0000011"; funct3 <= "010"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and mem_read = '1' and mem_to_reg = '1' and alu_src = '1' report "LW control failed" severity error;

        -- SW
        opcode <= "0100011";
        wait for 10 ns;
        assert mem_write = '1' and alu_src = '1' and reg_write = '0' report "SW control failed" severity error;

        -- BEQ
        opcode <= "1100011"; funct3 <= "000";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "0001" report "BEQ control failed" severity error;

        -- ADDI
        opcode <= "0010011"; funct3 <= "000";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "0000" report "ADDI control failed" severity error;

        -- SLTI
        opcode <= "0010011"; funct3 <= "010"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "0101" report "SLTI control failed" severity error;

        -- SLTIU
        opcode <= "0010011"; funct3 <= "011";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "1001" report "SLTIU control failed" severity error;

        -- SLLI
        opcode <= "0010011"; funct3 <= "001"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "0110" report "SLLI control failed" severity error;

        -- SRLI
        opcode <= "0010011"; funct3 <= "101"; funct7 <= "0000000";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "0111" report "SRLI control failed" severity error;

        -- SRAI
        opcode <= "0010011"; funct3 <= "101"; funct7 <= "0100000";
        wait for 10 ns;
        assert reg_write = '1' and alu_src = '1' and alu_sel = "1000" report "SRAI control failed" severity error;

        -- BNE
        opcode <= "1100011"; funct3 <= "001";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "0001" report "BNE control failed" severity error;

        -- BLT
        opcode <= "1100011"; funct3 <= "100";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "0101" report "BLT control failed" severity error;

        -- BGE
        opcode <= "1100011"; funct3 <= "101";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "0101" report "BGE control failed" severity error;

        -- BLTU
        opcode <= "1100011"; funct3 <= "110";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "1001" report "BLTU control failed" severity error;

        -- BGEU
        opcode <= "1100011"; funct3 <= "111";
        wait for 10 ns;
        assert branch = '1' and alu_sel = "1001" report "BGEU control failed" severity error;

        -- JAL
        opcode <= "1101111"; funct3 <= "000";
        wait for 10 ns;
        assert reg_write = '1' and jump = '1' report "JAL control failed" severity error;

        -- JALR
        opcode <= "1100111"; funct3 <= "000";
        wait for 10 ns;
        assert reg_write = '1' and jalr = '1' and alu_src = '1' report "JALR control failed" severity error;

        -- LUI
        opcode <= "0110111";
        wait for 10 ns;
        assert reg_write = '1' and lui = '1' report "LUI control failed" severity error;

        -- AUIPC
        opcode <= "0010111";
        wait for 10 ns;
        assert reg_write = '1' and auipc = '1' report "AUIPC control failed" severity error;

        report "All control_unit tests passed!" severity note;
        wait;
    end process;
end Behavioral;
