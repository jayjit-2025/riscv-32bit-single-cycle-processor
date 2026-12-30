library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity riscv_testbench is
end riscv_testbench;

architecture Behavioral of riscv_testbench is

    signal clk : STD_LOGIC := '0';

    signal reset : STD_LOGIC := '1';

    signal debug_pc : STD_LOGIC_VECTOR(31 downto 0);

    signal debug_instruction : STD_LOGIC_VECTOR(31 downto 0);

    signal debug_alu_result : STD_LOGIC_VECTOR(31 downto 0);

    signal debug_reg_write : STD_LOGIC;

    signal debug_mem_write : STD_LOGIC;

    signal debug_zero : STD_LOGIC;

begin

    -- Clock Generation

    clk <= not clk after 5 ns;


    -- Processor Instance

    DUT: entity work.riscv_processor

    port map (
        clk => clk,
        reset => reset,

        debug_pc => debug_pc,
        debug_instruction => debug_instruction,
        debug_alu_result => debug_alu_result,

        debug_reg_write => debug_reg_write,
        debug_mem_write => debug_mem_write,
        debug_zero => debug_zero
    );


    -- Simulation Process

    process
    begin

        reset <= '1';

        wait for 20 ns;

        reset <= '0';

        wait for 2 ns; -- t = 22 ns (PC = 0x00: ADD x3, x1, x2)
        assert debug_pc = x"00000000" and debug_alu_result = x"0000001E" and debug_reg_write = '1'
            report "ADD x3, x1, x2 assertion failed" severity error;

        wait for 5 ns; -- t = 27 ns (PC = 0x04: SW x3, 0(x0))
        assert debug_pc = x"00000004" and debug_mem_write = '1'
            report "SW x3, 0(x0) assertion failed" severity error;

        wait for 10 ns; -- t = 37 ns (PC = 0x08: LW x4, 0(x0))
        assert debug_pc = x"00000008" and debug_reg_write = '1'
            report "LW x4, 0(x0) assertion failed" severity error;

        wait for 10 ns; -- t = 47 ns (PC = 0x0C: BEQ x3, x4, +8)
        assert debug_pc = x"0000000C" and debug_zero = '1'
            report "BEQ x3, x4, +8 assertion failed" severity error;

        wait for 10 ns; -- t = 57 ns (PC = 0x14: branch taken, skipped 0x10)
        assert debug_pc = x"00000014" and debug_alu_result = x"0000001E"
            report "BEQ branch target 0x14 assertion failed" severity error;

        wait for 10 ns; -- t = 67 ns (PC = 0x18: SUB x7, x2, x1)
        assert debug_pc = x"00000018" and debug_alu_result = x"0000000A"
            report "SUB x7, x2, x1 assertion failed" severity error;

        wait for 10 ns; -- t = 77 ns (PC = 0x1C: AND x8, x2, x1)
        assert debug_pc = x"0000001C" and debug_alu_result = x"00000000" and debug_zero = '1'
            report "AND x8, x2, x1 assertion failed" severity error;

        wait for 10 ns; -- t = 87 ns (PC = 0x20: OR x9, x2, x1)
        assert debug_pc = x"00000020" and debug_alu_result = x"0000001E"
            report "OR x9, x2, x1 assertion failed" severity error;

        wait for 10 ns; -- t = 97 ns (PC = 0x24: ADDI x10, x1, 5)
        assert debug_pc = x"00000024" and debug_alu_result = x"0000000F"
            report "ADDI x10, x1, 5 assertion failed" severity error;

        wait for 10 ns; -- t = 107 ns (PC = 0x28: ANDI x11, x1, 15)
        assert debug_pc = x"00000028" and debug_alu_result = x"0000000A"
            report "ANDI x11, x1, 15 assertion failed" severity error;

        wait for 10 ns; -- t = 117 ns (PC = 0x2C: ORI x12, x1, 5)
        assert debug_pc = x"0000002C" and debug_alu_result = x"0000000F"
            report "ORI x12, x1, 5 assertion failed" severity error;

        wait for 10 ns; -- t = 127 ns (PC = 0x30: XORI x13, x1, 15)
        assert debug_pc = x"00000030" and debug_alu_result = x"00000005"
            report "XORI x13, x1, 15 assertion failed" severity error;

        report "RISC-V Processor Simulation Completed!"
        severity note;

        wait;

    end process;

end Behavioral;