library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity register_file_tb is
end register_file_tb;

architecture Behavioral of register_file_tb is
    signal clk        : STD_LOGIC := '0';
    signal reset      : STD_LOGIC := '1';
    signal read_reg1  : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal read_reg2  : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal write_reg  : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal write_data : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal reg_write  : STD_LOGIC := '0';
    signal read_data1 : STD_LOGIC_VECTOR(31 downto 0);
    signal read_data2 : STD_LOGIC_VECTOR(31 downto 0);
begin
    uut: entity work.register_file
    port map (
        clk => clk, reset => reset,
        read_reg1 => read_reg1, read_reg2 => read_reg2,
        write_reg => write_reg, write_data => write_data,
        reg_write => reg_write, read_data1 => read_data1, read_data2 => read_data2
    );

    stim: process
    begin
        reset <= '1';
        wait for 10 ns;
        reset <= '0';

        read_reg1 <= "00001"; -- x1 = 10
        read_reg2 <= "00010"; -- x2 = 20
        wait for 5 ns;
        assert read_data1 = x"0000000A" report "x1 reset value failed" severity error;
        assert read_data2 = x"00000014" report "x2 reset value failed" severity error;

        -- Attempt write to x0 (must remain 0)
        write_reg <= "00000"; write_data <= x"FFFFFFFF"; reg_write <= '1';
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        read_reg1 <= "00000"; wait for 5 ns;
        assert read_data1 = x"00000000" report "x0 hardwired zero failed" severity error;

        -- Write to x5
        write_reg <= "00101"; write_data <= x"0000002A"; reg_write <= '1';
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        read_reg1 <= "00101"; wait for 5 ns;
        assert read_data1 = x"0000002A" report "x5 write/read failed" severity error;

        -- Attempt write to x5 with reg_write = '0' (must not change)
        write_reg <= "00101"; write_data <= x"DEADBEEF"; reg_write <= '0';
        clk <= '1'; wait for 5 ns; clk <= '0'; wait for 5 ns;
        read_reg1 <= "00101"; wait for 5 ns;
        assert read_data1 = x"0000002A" report "reg_write=0 protection failed" severity error;

        report "All register_file tests passed!" severity note;
        wait;
    end process;
end Behavioral;
