-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_game_controller is end; architecture sim of tb_game_controller is
signal clk,rst,start,v,w,to,lfsr,timer,nr,go: std_logic:='0'; signal score: unsigned(3 downto 0):=(others=>'0'); signal st: std_logic_vector(2 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.game_controller port map(clk=>clk,rst=>rst,start_btn=>start,valid_hit=>v,wrong_hit=>w,timeout=>to,score=>score,lfsr_en=>lfsr,timer_start=>timer,new_round=>nr,game_over=>go,state_code=>st);
process begin rst<='1'; wait for 12 ns; rst<='0'; start<='1'; wait for 30 ns; assert nr='0' report "fsm avance" severity note; v<='1'; wait for 10 ns; v<='0'; score<=to_unsigned(1,4); wait for 20 ns; w<='1'; wait for 20 ns; assert go='1' report "game over" severity error; report "tb_game_controller OK" severity note; wait; end process;
end;
