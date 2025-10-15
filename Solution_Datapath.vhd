-- File: Solution_Datapath.vhd
-- Structural datapath: registers A, B, ALU, flags, output register
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Solution_Datapath is
    port(
        CLK     : in  std_logic;
        RST     : in  std_logic;
        INST    : in  std_logic_vector(3 downto 0);
        IMM     : in  std_logic_vector(15 downto 0); -- immediate input
        -- control inputs from Control module (could be connected externally)
        ALU_Sel : in  std_logic_vector(3 downto 0);
        LD_A    : in  std_logic;
        LD_B    : in  std_logic;
        LD_OUT  : in  std_logic;
        B_SEL   : in  std_logic; -- 0 = reg B, 1 = immediate
        SHAMT   : in  integer range 0 to 15;
        -- outputs
        ALU_Out : out std_logic_vector(15 downto 0);
        Zero    : out std_logic;
        Sign    : out std_logic;
        Carry   : out std_logic;
        OVF     : out std_logic
    );
end Solution_Datapath;

architecture Structural of Solution_Datapath is
    -- internal signals
    signal A_reg, B_reg      : std_logic_vector(15 downto 0);
    signal B_mux_out         : std_logic_vector(15 downto 0);
    signal alu_result        : std_logic_vector(15 downto 0);
    signal alu_carry, alu_ov : std_logic;
    signal OUT_reg           : std_logic_vector(15 downto 0);
begin
    -- Register A
    Areg: entity work.Solution_Reg16
        port map(CLK => CLK, RST => RST, LD => LD_A, D => OUT_reg, Q => A_reg);
        -- Note: common pattern: ALU inputs can come from registers or previous result. 
        -- Here: For simplicity A loads OUT_reg (previous result) when LD_A asserted.
        -- If you prefer A to load from some external bus, change D => external.

    -- Register B
    Breg: entity work.Solution_Reg16
        port map(CLK => CLK, RST => RST, LD => LD_B, D => IMM, Q => B_reg);
        -- B loads immediate when LD_B asserted. If you prefer B from bus, wire accordingly.

    -- B mux: choose reg B or immediate directly (B_SEL selects immediate)
    Bmux: entity work.Solution_Mux2x16
        port map(A => B_reg, B => IMM, SEL => B_SEL, Y => B_mux_out);

    -- ALU instantiation
    ALU: entity work.Solution_ALU
        port map(
            A => A_reg,
            B => B_mux_out,
            SHAMT => SHAMT,
            ALU_Sel => ALU_Sel,
            Result => alu_result,
            Cout => alu_carry,
            Overflow => alu_ov
        );

    -- Output register to store/forward ALU result
    OutReg: entity work.Solution_Reg16
        port map(CLK => CLK, RST => RST, LD => LD_OUT, D => alu_result, Q => OUT_reg);

    -- Flags unit
    Flags: entity work.Solution_Flags
        port map(Result => alu_result, Cout => alu_carry, Overflow => alu_ov,
                 Zero => Zero, Sign => Sign, Carry => Carry, OVF => OVF);

    -- expose ALU_Out as current ALU result (could be OUT_reg if you want registered)
    ALU_Out <= OUT_reg; -- registered output (result after LD_OUT)
end Structural;
