-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_score_counter is end; architecture sim of tb_score_counter is
signal clk,rst,v,go,win: std_logic:='0'; signal score: unsigned(3 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.score_counter port map(clk=>clk,rst=>rst,valid_hit=>v,game_over=>go,score=>score,win=>win);
process begin rst<='1'; wait for 12 ns; rst<='0'; v<='1'; wait for 10 ns; v<='0'; assert score=1 report "increment" severity error; go<='1'; v<='1'; wait for 10 ns; assert score=1 report "freeze" severity error; report "tb_score_counter OK" severity note; wait; end process;
end;
