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

entity game_controller is
    port(clk: in std_logic; rst: in std_logic; start_btn: in std_logic; valid_hit: in std_logic; wrong_hit: in std_logic; timeout: in std_logic; score: in unsigned(3 downto 0); lfsr_en: out std_logic; timer_start: out std_logic; new_round: out std_logic; game_over: out std_logic; state_code: out std_logic_vector(2 downto 0));
end entity;
architecture rtl of game_controller is
    type state_t is (IDLE, NEW_ROUND, WAIT_RESPONSE, UPDATE_SCORE, END_GAME);
    signal st: state_t;
begin
    process(clk, rst)
    begin
        if rst='1' then st <= IDLE;
        elsif rising_edge(clk) then
            case st is
                when IDLE => if start_btn='1' then st <= NEW_ROUND; end if;
                when NEW_ROUND => st <= WAIT_RESPONSE;
                when WAIT_RESPONSE =>
                    if wrong_hit='1' or timeout='1' then st <= END_GAME;
                    elsif valid_hit='1' then st <= UPDATE_SCORE; end if;
                when UPDATE_SCORE =>
                    if score >= 14 then st <= END_GAME; else st <= NEW_ROUND; end if;
                when END_GAME => null;
            end case;
        end if;
    end process;
    lfsr_en <= '1' when st=NEW_ROUND else '0';
    timer_start <= '1' when st=NEW_ROUND else '0';
    new_round <= '1' when st=NEW_ROUND else '0';
    game_over <= '1' when st=END_GAME else '0';
    with st select state_code <= "000" when IDLE, "001" when NEW_ROUND, "010" when WAIT_RESPONSE, "011" when UPDATE_SCORE, "100" when others;
end architecture;
