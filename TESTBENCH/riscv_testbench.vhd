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

        wait for 100 ns;

        report "RISC-V Processor Simulation Completed!"
        severity note;

        wait;

    end process;

end Behavioral;