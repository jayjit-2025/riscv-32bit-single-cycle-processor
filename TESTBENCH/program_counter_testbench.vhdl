library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity program_counter_tb is
end program_counter_tb;

architecture Behavioral of program_counter_tb is
    signal clk     : STD_LOGIC := '0';
    signal reset   : STD_LOGIC := '1';
    signal next_pc : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal pc      : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.program_counter
    port map (clk => clk, reset => reset, next_pc => next_pc, pc => pc);

    stim: process
    begin
        reset <= '1'; wait for 5 ns;
        assert pc = x"00000000" report "PC reset failed" severity error;

        reset <= '0'; next_pc <= x"00000004";
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        assert pc = x"00000004" report "PC update to 0x04 failed" severity error;

        next_pc <= x"00000014";
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        assert pc = x"00000014" report "PC branch update to 0x14 failed" severity error;

        -- Asynchronous reset mid-execution
        reset <= '1'; wait for 5 ns;
        assert pc = x"00000000" report "PC async reset mid-execution failed" severity error;

        report "All program_counter tests passed!" severity note;
        wait;
    end process;
end Behavioral;
