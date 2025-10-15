-- File: Solution_ALU.vhd
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Solution_ALU is
    port(
        A        : in  std_logic_vector(15 downto 0);
        B        : in  std_logic_vector(15 downto 0);
        SHAMT    : in  integer range 0 to 15 := 1;
        ALU_Sel  : in  std_logic_vector(3 downto 0);
        Result   : out std_logic_vector(15 downto 0);
        Cout     : out std_logic;
        Overflow : out std_logic
    );
end Solution_ALU;

architecture Behavioral of Solution_ALU is
    signal a_u, b_u : unsigned(15 downto 0);
    signal r_u      : unsigned(15 downto 0);
    signal tmp17    : unsigned(16 downto 0);
begin
    a_u <= unsigned(A);
    b_u <= unsigned(B);

    process(a_u, b_u, ALU_Sel, SHAMT)
        variable rot_tmp : std_logic_vector(15 downto 0);
    begin
        tmp17 := (others => '0');
        r_u   <= (others => '0');
        Cout  <= '0';
        Overflow <= '0';

        case ALU_Sel is
            when "0000" => -- ADD
                tmp17 := ('0' & a_u) + ('0' & b_u);
                r_u   <= tmp17(15 downto 0);
                Cout  <= tmp17(16);
                -- signed overflow detection (two's complement)
                Overflow <= (A(15) and B(15) and (not std_logic(r_u(15)))) or
                            ((not A(15)) and (not B(15)) and std_logic(r_u(15)));

            when "0001" => -- SUB
                tmp17 := ('0' & a_u) - ('0' & b_u);
                r_u   <= tmp17(15 downto 0);
                Cout  <= not tmp17(16);
                Overflow <= (A(15) and (not B(15)) and (not std_logic(r_u(15)))) or
                            ((not A(15)) and B(15) and std_logic(r_u(15)));

            when "0010" => -- INC A
                tmp17 := ('0' & a_u) + 1;
                r_u   <= tmp17(15 downto 0);
                Cout  <= tmp17(16);

            when "0011" => -- DEC A
                tmp17 := ('0' & a_u) - 1;
                r_u   <= tmp17(15 downto 0);
                Cout  <= not tmp17(16);

            when "0100" => r_u <= a_u and b_u; -- AND
            when "0101" => r_u <= a_u or b_u;  -- OR
            when "0110" => r_u <= a_u xor b_u; -- XOR
            when "0111" => r_u <= not a_u;     -- NOT_A

            when "1000" => -- SHL logical by SHAMT
                if SHAMT = 0 then r_u <= a_u;
                else r_u <= shift_left(a_u, SHAMT);
                end if;
                Cout <= A(15 - (SHAMT - 1)) when (SHAMT > 0 and SHAMT <= 16) else '0';

            when "1001" => -- SHR logical
                if SHAMT = 0 then r_u <= a_u;
                else r_u <= shift_right(a_u, SHAMT);
                end if;
                Cout <= A( (SHAMT - 1) ) when (SHAMT > 0 and SHAMT <= 16) else '0';

            when "1010" => -- ROL
                if SHAMT = 0 then r_u <= a_u;
                else
                    rot_tmp := std_logic_vector(a_u);
                    for i in 1 to (SHAMT mod 16) loop
                        rot_tmp := rot_tmp(14 downto 0) & rot_tmp(15);
                    end loop;
                    r_u <= unsigned(rot_tmp);
                end if;

            when "1011" => -- ROR
                if SHAMT = 0 then r_u <= a_u;
                else
                    rot_tmp := std_logic_vector(a_u);
                    for i in 1 to (SHAMT mod 16) loop
                        rot_tmp := rot_tmp(0) & rot_tmp(15 downto 1);
                    end loop;
                    r_u <= unsigned(rot_tmp);
                end if;

            when "1100" => r_u <= a_u; -- PASS A
            when "1101" => r_u <= b_u; -- PASS B

            when "1110" => -- CMP (A - B) -> produce subtraction result and flags
                tmp17 := ('0' & a_u) - ('0' & b_u);
                r_u <= tmp17(15 downto 0);
                Cout <= not tmp17(16);
                Overflow <= (A(15) and (not B(15)) and (not std_logic(r_u(15)))) or
                            ((not A(15)) and B(15) and std_logic(r_u(15)));

            when "1111" =>
                r_u <= (others => '0');
            when others =>
                r_u <= (others => '0');
        end case;
        Result <= std_logic_vector(r_u);
    end process;
end Behavioral;
