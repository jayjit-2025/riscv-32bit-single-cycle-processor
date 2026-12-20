library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity register_file is
    Port (
        clk        : in STD_LOGIC;
        reset      : in STD_LOGIC;
        read_reg1  : in STD_LOGIC_VECTOR(4 downto 0);
        read_reg2  : in STD_LOGIC_VECTOR(4 downto 0);
        write_reg  : in STD_LOGIC_VECTOR(4 downto 0);
        write_data : in STD_LOGIC_VECTOR(31 downto 0);
        reg_write  : in STD_LOGIC;
        read_data1 : out STD_LOGIC_VECTOR(31 downto 0);
        read_data2 : out STD_LOGIC_VECTOR(31 downto 0)
    );
end register_file;

architecture Behavioral of register_file is

    type reg_array is array (0 to 31)
        of STD_LOGIC_VECTOR(31 downto 0);

    signal registers : reg_array := (others => (others => '0'));

begin

    process(clk, reset)
    begin
        if reset = '1' then

            registers <= (others => (others => '0'));

            registers(1) <= x"0000000A";
            registers(2) <= x"00000014";

        elsif rising_edge(clk) then

            if reg_write = '1' and write_reg /= "00000" then
                registers(to_integer(unsigned(write_reg)))
                    <= write_data;
            end if;

        end if;
    end process;

    read_data1 <= registers(to_integer(unsigned(read_reg1)))
                  when read_reg1 /= "00000"
                  else x"00000000";

    read_data2 <= registers(to_integer(unsigned(read_reg2)))
                  when read_reg2 /= "00000"
                  else x"00000000";

end Behavioral;