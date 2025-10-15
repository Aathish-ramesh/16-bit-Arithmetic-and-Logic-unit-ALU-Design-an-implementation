-- File: Solution_Flags.vhd
library ieee;
use ieee.std_logic_1164.all;

entity Solution_Flags is
    port(
        Result  : in  std_logic_vector(15 downto 0);
        Cout    : in  std_logic;
        Overflow: in  std_logic;
        Zero    : out std_logic;
        Sign    : out std_logic;
        Carry   : out std_logic;
        OVF     : out std_logic
    );
end Solution_Flags;

architecture Behavioral of Solution_Flags is
begin
    Zero <= '1' when Result = (others => '0') else '0';
    Sign <= Result(15);
    Carry <= Cout;
    OVF <= Overflow;
end Behavioral;
