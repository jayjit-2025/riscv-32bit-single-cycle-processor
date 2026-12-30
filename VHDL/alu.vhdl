library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        A       : in  STD_LOGIC_VECTOR(31 downto 0);
        B       : in  STD_LOGIC_VECTOR(31 downto 0);
        ALU_Sel    : in  STD_LOGIC_VECTOR(3 downto 0);
        Result     : out STD_LOGIC_VECTOR(31 downto 0);
        XOR_Result : out STD_LOGIC_VECTOR(31 downto 0);
        Zero       : out STD_LOGIC;
        LessThan   : out STD_LOGIC;
        LessThanU  : out STD_LOGIC
    );
end alu;

architecture Behavioral of alu is
begin

    process(A, B, ALU_Sel)

        variable temp : UNSIGNED(31 downto 0);

    begin

        case ALU_Sel is

            when "0000" =>
                temp := UNSIGNED(A) + UNSIGNED(B);

            when "0001" =>
                temp := UNSIGNED(A) - UNSIGNED(B);

            when "0010" =>
                temp := UNSIGNED(A and B);

            when "0011" =>
                temp := UNSIGNED(A or B);

            when "0100" =>
                temp := UNSIGNED(A xor B);

            when "0101" =>
                if SIGNED(A) < SIGNED(B) then
                    temp := to_unsigned(1, 32);
                else
                    temp := (others => '0');
                end if;

            when "0110" =>
                temp := shift_left(UNSIGNED(A), to_integer(UNSIGNED(B(4 downto 0))));

            when "0111" =>
                temp := shift_right(UNSIGNED(A), to_integer(UNSIGNED(B(4 downto 0))));

            when "1000" =>
                temp := UNSIGNED(shift_right(SIGNED(A), to_integer(UNSIGNED(B(4 downto 0)))));

            when "1001" =>
                if UNSIGNED(A) < UNSIGNED(B) then
                    temp := to_unsigned(1, 32);
                else
                    temp := (others => '0');
                end if;

            when others =>
                temp := (others => '0');

        end case;

        Result <= STD_LOGIC_VECTOR(temp);
        XOR_Result <= A xor B;

        if temp = 0 then
            Zero <= '1';
        else
            Zero <= '0';
        end if;

        if SIGNED(A) < SIGNED(B) then
            LessThan <= '1';
        else
            LessThan <= '0';
        end if;

        if UNSIGNED(A) < UNSIGNED(B) then
            LessThanU <= '1';
        else
            LessThanU <= '0';
        end if;

    end process;

end Behavioral;