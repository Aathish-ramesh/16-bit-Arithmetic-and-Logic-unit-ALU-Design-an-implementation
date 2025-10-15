-- File: Solution_Mux2x16.vhd
library ieee;
use ieee.std_logic_1164.all;

entity Solution_Mux2x16 is
    port(
        A   : in  std_logic_vector(15 downto 0);
        B   : in  std_logic_vector(15 downto 0);
        SEL : in  std_logic;
        Y   : out std_logic_vector(15 downto 0)
    );
end Solution_Mux2x16;

architecture Behavioral of Solution_Mux2x16 is
begin
    Y <= A when SEL = '0' else B;
end Behavioral;
