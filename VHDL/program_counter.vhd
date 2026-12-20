library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity program_counter is
    Port (
        clk     : in STD_LOGIC;
        reset   : in STD_LOGIC;
        next_pc : in STD_LOGIC_VECTOR(31 downto 0);
        pc      : out STD_LOGIC_VECTOR(31 downto 0)
    );
end program_counter;

architecture Behavioral of program_counter is

    signal pc_reg : STD_LOGIC_VECTOR(31 downto 0)
                    := (others => '0');

begin

    process(clk, reset)
    begin

        if reset = '1' then
            pc_reg <= (others => '0');

        elsif rising_edge(clk) then
            pc_reg <= next_pc;

        end if;

    end process;

    pc <= pc_reg;

end Behavioral;