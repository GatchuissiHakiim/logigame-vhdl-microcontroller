-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity tb_alu is end;
architecture sim of tb_alu is
    signal A,B: signed(3 downto 0); signal SEL: std_logic_vector(3 downto 0); signal R: signed(7 downto 0); signal C: std_logic;
    procedure check(signal s: out std_logic_vector(3 downto 0); constant code: std_logic_vector(3 downto 0); signal r: in signed(7 downto 0); constant exp: integer; constant msg: string) is
    begin s <= code; wait for 1 ns; assert r = to_signed(exp,8) report msg severity error; end procedure;
begin
    dut: entity work.alu port map(A=>A,B=>B,SEL_FCT=>SEL,CARRY_IN=>'0',RESULT=>R,CARRY_OUT=>C);
    process
    begin
        A<=to_signed(3,4); B<=to_signed(2,4); wait for 1 ns;
        check(SEL,"0000",R,0,"NOP"); check(SEL,"0001",R,3,"A"); check(SEL,"0011",R,2,"B");
        check(SEL,"0101",R,2,"AND"); check(SEL,"0110",R,3,"OR"); check(SEL,"0111",R,1,"XOR");
        check(SEL,"1001",R,5,"ADD"); check(SEL,"1010",R,1,"SUB"); check(SEL,"1011",R,6,"MUL");
        check(SEL,"1100",R,6,"SHL A"); check(SEL,"1101",R,1,"SHR A"); check(SEL,"1110",R,4,"SHL B"); check(SEL,"1111",R,1,"SHR B");
        A<=to_signed(-3,4); B<=to_signed(2,4); SEL<="1011"; wait for 1 ns; assert R=to_signed(-6,8) report "MUL negatif" severity error;
        report "tb_alu termine OK" severity note; wait;
    end process;
end;
