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

entity lfsr4 is
    port(clk: in std_logic; rst: in std_logic; en: in std_logic; rnd: out std_logic_vector(3 downto 0));
end entity;
architecture rtl of lfsr4 is
    signal reg_q : std_logic_vector(3 downto 0) := "1011";
begin
    process(clk, rst)
        variable fb : std_logic;
    begin
        if rst='1' then reg_q <= "1011";
        elsif rising_edge(clk) then
            if en='1' then
                fb := reg_q(3) xor reg_q(2);
                reg_q <= reg_q(2 downto 0) & fb;
            end if;
        end if;
    end process;
    rnd <= reg_q;
end architecture;
