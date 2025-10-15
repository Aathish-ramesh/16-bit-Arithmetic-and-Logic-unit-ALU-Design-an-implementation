library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Solution_Shifter is
    port(
        A      : in  std_logic_vector(15 downto 0);
        SHAMT  : in  integer range 0 to 15;
        MODE   : in  std_logic_vector(1 downto 0);  -- 00: LSL, 01: LSR, 10: ROL, 11: ROR
        Y      : out std_logic_vector(15 downto 0)
    );
end Solution_Shifter;

architecture Behavioral of Solution_Shifter is
begin
    process(A, SHAMT, MODE)
        variable a_u    : unsigned(15 downto 0);
        variable r_u    : unsigned(15 downto 0);
        variable rot_tmp : std_logic_vector(15 downto 0);
    begin
        a_u := unsigned(A);
        r_u := (others => '0');
        rot_tmp := std_logic_vector(a_u);

        case MODE is
            when "00" =>  -- Logical shift left
                r_u := shift_left(a_u, SHAMT);

            when "01" =>  -- Logical shift right
                r_u := shift_right(a_u, SHAMT);

            when "10" =>  -- Rotate left
                for i in 1 to (SHAMT mod 16) loop
                    rot_tmp := rot_tmp(14 downto 0) & rot_tmp(15);
                end loop;
                r_u := unsigned(rot_tmp);

            when "11" =>  -- Rotate right
                for i in 1 to (SHAMT mod 16) loop
                    rot_tmp := rot_tmp(0) & rot_tmp(15 downto 1);
                end loop;
                r_u := unsigned(rot_tmp);

            when others =>
                r_u := a_u;
        end case;

        Y <= std_logic_vector(r_u);
    end process;
end Behavioral;
