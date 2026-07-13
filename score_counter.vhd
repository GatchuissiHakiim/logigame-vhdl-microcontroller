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

entity score_counter is
    port(clk: in std_logic; rst: in std_logic; valid_hit: in std_logic; game_over: in std_logic; score: out unsigned(3 downto 0); win: out std_logic);
end entity;
architecture rtl of score_counter is
    signal s: unsigned(3 downto 0);
begin
    process(clk, rst)
    begin
        if rst='1' then s <= (others=>'0');
        elsif rising_edge(clk) then
            if game_over='0' and valid_hit='1' and s < 15 then s <= s + 1; end if;
        end if;
    end process;
    score <= s; win <= '1' when s=15 else '0';
end architecture;
