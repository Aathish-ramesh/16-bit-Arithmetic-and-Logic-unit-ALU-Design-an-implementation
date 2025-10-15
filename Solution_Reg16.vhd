library ieee;
use ieee.std_logic_1164.all;

entity Solution_Reg16 is
    port(
        CLK   : in  std_logic;
        RST   : in  std_logic; -- synchronous active-high reset
        LD    : in  std_logic; -- load enable
        D     : in  std_logic_vector(15 downto 0);
        Q     : out std_logic_vector(15 downto 0)
    );
end Solution_Reg16;

architecture Behavioral of Solution_Reg16 is
    signal reg_q : std_logic_vector(15 downto 0) := (others => '0');
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            if RST = '1' then
                reg_q <= (others => '0');
            elsif LD = '1' then
                reg_q <= D;
            end if;
        end if;
    end process;
    Q <= reg_q;
end Behavioral;
