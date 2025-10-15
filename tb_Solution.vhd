-- File: tb_Solution.vhd
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_Solution is
end tb_Solution;

architecture Behavioral of tb_Solution is
    signal CLK  : std_logic := '0';
    signal RST  : std_logic := '1';
    signal INST : std_logic_vector(3 downto 0) := (others => '0');
    signal IMM  : std_logic_vector(15 downto 0) := (others => '0');
    signal ALU_Out : std_logic_vector(15 downto 0);
    signal Zero, Sign, Carry, OVF : std_logic;

    constant CLK_PERIOD : time := 20 ns;
begin
    -- instantiate DUT
    UUT: entity work.Solution
        port map(CLK => CLK, RST => RST, INST => INST, IMM => IMM,
                 ALU_Out => ALU_Out, Zero => Zero, Sign => Sign, Carry => Carry, OVF => OVF);

    -- clock
    clk_proc: process
    begin
        while now < 2000 ns loop
            CLK <= '0'; wait for CLK_PERIOD/2;
            CLK <= '1'; wait for CLK_PERIOD/2;
        end loop;
        wait;
    end process;

    stim_proc: process
    begin
        -- release reset
        wait for 40 ns;
        RST <= '0';

        -- Test1: ADD  (A and B first loaded)
        IMM <= x"0005"; -- will be loaded into B when LD_B asserted
        INST <= "0000"; -- ADD (LD_A=1,LD_B=1,LD_OUT=1 per control)
        wait for 40 ns;

        -- Test2: SUB (A - B)
        IMM <= x"0002";
        INST <= "0001";
        wait for 40 ns;

        -- Test3: INC_A
        IMM <= x"0001";
        INST <= "0010";
        wait for 40 ns;

        -- Test4: AND
        IMM <= x"00FF";
        INST <= "0100";
        wait for 40 ns;

        -- Test5: SHL
        IMM <= x"0001";
        INST <= "1000";
        wait for 40 ns;

        -- Test6: ROL
        IMM <= x"8001";
        INST <= "1010";
        wait for 40 ns;

        -- Test7: CMP
        IMM <= x"0002";
        INST <= "1110";
        wait for 40 ns;

        -- Test8: CLR
        INST <= "1111";
        wait for 40 ns;

        wait;
    end process;
end Behavioral;
