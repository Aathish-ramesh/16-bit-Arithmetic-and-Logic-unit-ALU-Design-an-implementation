-- File: Solution.vhd
-- Top-level: instantiates Control and Datapath and wires them
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Solution is
    port(
        CLK   : in  std_logic;
        RST   : in  std_logic;
        INST  : in  std_logic_vector(3 downto 0);
        IMM   : in  std_logic_vector(15 downto 0);
        -- outputs
        ALU_Out : out std_logic_vector(15 downto 0);
        Zero    : out std_logic;
        Sign    : out std_logic;
        Carry   : out std_logic;
        OVF     : out std_logic
    );
end Solution;

architecture Structural of Solution is
    signal ALU_Sel_sig : std_logic_vector(3 downto 0);
    signal LD_A_sig, LD_B_sig, LD_OUT_sig, B_SEL_sig : std_logic;
    signal SHAMT_sig : integer range 0 to 15;
begin
    Ctrl: entity work.Solution_Control
        port map(INST => INST, ALU_Sel => ALU_Sel_sig,
                 LD_A => LD_A_sig, LD_B => LD_B_sig, LD_OUT => LD_OUT_sig,
                 B_SEL => B_SEL_sig, SHAMT => SHAMT_sig);

    DP: entity work.Solution_Datapath
        port map(CLK => CLK, RST => RST, INST => INST, IMM => IMM,
                 ALU_Sel => ALU_Sel_sig, LD_A => LD_A_sig, LD_B => LD_B_sig,
                 LD_OUT => LD_OUT_sig, B_SEL => B_SEL_sig, SHAMT => SHAMT_sig,
                 ALU_Out => ALU_Out, Zero => Zero, Sign => Sign, Carry => Carry, OVF => OVF);
end Structural;
