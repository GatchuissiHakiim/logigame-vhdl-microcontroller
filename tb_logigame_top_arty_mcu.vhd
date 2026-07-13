-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_logigame_top_arty_mcu is end; architecture sim of tb_logigame_top_arty_mcu is
signal clk: std_logic:='0'; signal btn: std_logic_vector(3 downto 0):=(others=>'0'); signal sw: std_logic_vector(3 downto 0):=(others=>'0'); signal led: std_logic_vector(7 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.logigame_top_arty_mcu generic map(CLK_FREQ_HZ=>100, SIM_DIVISOR=>100) port map(clk100=>clk,btn=>btn,sw=>sw,led=>led);
process begin btn(0)<='1'; wait for 12 ns; btn(0)<='0'; wait for 10 ns; report "tb_logigame_top_arty_mcu OK - integration compile/simulation" severity note; wait; end process;
end;
