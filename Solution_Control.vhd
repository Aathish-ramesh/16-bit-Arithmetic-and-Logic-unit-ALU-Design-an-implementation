-- File: Solution_Control.vhd
-- Simple combinational decoder producing datapath control signals from instruction code
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Solution_Control is
    port(
        INST   : in  std_logic_vector(3 downto 0); -- instruction / ALU opcode
        -- datapath control outputs:
        ALU_Sel : out std_logic_vector(3 downto 0);
        LD_A    : out std_logic;
        LD_B    : out std_logic;
        LD_OUT  : out std_logic;
        B_SEL   : out std_logic; -- 0 = register B, 1 = immediate
        SHAMT   : out integer range 0 to 15
    );
end Solution_Control;

architecture Behavioral of Solution_Control is
begin
    process(INST)
    begin
        -- defaults
        ALU_Sel <= (others => '0');
        LD_A <= '0';
        LD_B <= '0';
        LD_OUT <= '0';
        B_SEL <= '0';
        SHAMT <= 1;

        -- simple mapping: instruction directly becomes ALU_Sel
        ALU_Sel <= INST;

        -- define which instructions load which regs and whether to use immediate:
        case INST is
            when "0000" => -- ADD    : use reg A & reg B; write result to OUT
                LD_A <= '1';
                LD_B <= '1';
                LD_OUT <= '1';
                B_SEL <= '0';
            when "0001" => -- SUB
                LD_A <= '1'; LD_B <= '1'; LD_OUT <= '1'; B_SEL <= '0';
            when "0010" => -- INC_A : load A, write OUT
                LD_A <= '1'; LD_OUT <= '1'; B_SEL <= '0';
            when "0011" => -- DEC_A
                LD_A <= '1'; LD_OUT <= '1';
            when "0100" => -- AND
                LD_A <= '1'; LD_B <= '1'; LD_OUT <= '1';
            when "0101" => -- OR
                LD_A <= '1'; LD_B <= '1'; LD_OUT <= '1';
            when "0110" => -- XOR
                LD_A <= '1'; LD_B <= '1'; LD_OUT <= '1';
            when "0111" => -- NOT_A
                LD_A <= '1'; LD_OUT <= '1';
            when "1000" => -- SHL : uses SHAMT 1 (can be extended)
                LD_A <= '1'; LD_OUT <= '1'; SHAMT <= 1;
            when "1001" => -- SHR_L
                LD_A <= '1'; LD_OUT <= '1'; SHAMT <= 1;
            when "1010" => -- ROL
                LD_A <= '1'; LD_OUT <= '1'; SHAMT <= 1;
            when "1011" => -- ROR
                LD_A <= '1'; LD_OUT <= '1'; SHAMT <= 1;
            when "1100" => -- PASS_A
                LD_A <= '1'; LD_OUT <= '1';
            when "1101" => -- PASS_B (example: load B immediate)
                LD_B <= '1'; LD_OUT <= '1'; B_SEL <= '0';
            when "1110" => -- CMP (A - B) : set flags
                LD_A <= '1'; LD_B <= '1';
            when "1111" => -- CLR
                LD_OUT <= '1';
            when others =>
                null;
        end case;
    end process;
end Behavioral;
