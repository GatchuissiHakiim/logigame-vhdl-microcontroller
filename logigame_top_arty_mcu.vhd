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

entity logigame_top_arty_mcu is
    generic(CLK_FREQ_HZ: natural := 100000000; SIM_DIVISOR: natural := 1000000);
    port(clk100: in std_logic; btn: in std_logic_vector(3 downto 0); sw: in std_logic_vector(3 downto 0); led: out std_logic_vector(7 downto 0));
end entity;
architecture rtl of logigame_top_arty_mcu is
    signal rnd: std_logic_vector(3 downto 0); signal color: std_logic_vector(1 downto 0);
    signal timeout, running, valid, wrong, answered, lfsr_en, timer_start, new_round, game_over, win: std_logic;
    signal score: unsigned(3 downto 0); signal state_code: std_logic_vector(2 downto 0);
begin
    color <= rnd(1 downto 0) when rnd(1 downto 0) /= "11" else "10";
    u_lfsr: entity work.lfsr4_mcu port map(clk=>clk100, rst=>btn(0), en=>lfsr_en, rnd=>rnd);
    u_timer: entity work.difficulty_timer generic map(CLK_FREQ_HZ=>CLK_FREQ_HZ, SIM_DIVISOR=>SIM_DIVISOR) port map(clk=>clk100, rst=>btn(0), start=>timer_start, sw=>sw(3 downto 2), timeout=>timeout, running=>running);
    u_resp: entity work.response_checker port map(clk=>clk100, rst=>btn(0), new_round=>new_round, color=>color, btn_blue=>btn(1), btn_green=>btn(2), btn_red=>btn(3), timeout=>timeout, valid_hit=>valid, wrong_hit=>wrong, answered=>answered);
    u_score: entity work.score_counter port map(clk=>clk100, rst=>btn(0), valid_hit=>valid, game_over=>game_over, score=>score, win=>win);
    u_ctrl: entity work.game_controller port map(clk=>clk100, rst=>btn(0), start_btn=>btn(0), valid_hit=>valid, wrong_hit=>wrong, timeout=>timeout, score=>score, lfsr_en=>lfsr_en, timer_start=>timer_start, new_round=>new_round, game_over=>game_over, state_code=>state_code);
    led(3 downto 0) <= std_logic_vector(score);
    led(5 downto 4) <= color;
    led(6) <= game_over;
    led(7) <= win;
end architecture;
