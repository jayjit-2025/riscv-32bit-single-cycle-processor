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
    signal alu_sel    : STD_LOGIC_VECTOR(3 downto 0);
begin
    uut: entity work.control_unit
    port map (
        opcode => opcode, funct3 => funct3, funct7 => funct7,
        reg_write => reg_write, mem_read => mem_read, mem_write => mem_write,
        mem_to_reg => mem_to_reg, alu_src => alu_src, branch => branch, alu_sel => alu_sel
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

        report "All control_unit tests passed!" severity note;
        wait;
    end process;
end Behavioral;
