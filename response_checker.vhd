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

entity response_checker is
    port(clk: in std_logic; rst: in std_logic; new_round: in std_logic; color: in std_logic_vector(1 downto 0); btn_blue: in std_logic; btn_green: in std_logic; btn_red: in std_logic; timeout: in std_logic; valid_hit: out std_logic; wrong_hit: out std_logic; answered: out std_logic);
end entity;
architecture rtl of response_checker is
    signal locked, v, w : std_logic;
begin
    process(clk, rst)
        variable any_btn, correct : std_logic;
    begin
        if rst='1' then locked<='0'; v<='0'; w<='0';
        elsif rising_edge(clk) then
            v<='0'; w<='0';
            if new_round='1' then locked<='0';
            elsif locked='0' then
                any_btn := btn_blue or btn_green or btn_red;
                correct := '0';
                if color="00" and btn_blue='1' then correct:='1'; end if;
                if color="01" and btn_green='1' then correct:='1'; end if;
                if color="10" and btn_red='1' then correct:='1'; end if;
                if timeout='1' then w<='1'; locked<='1';
                elsif any_btn='1' then
                    locked<='1';
                    if correct='1' then v<='1'; else w<='1'; end if;
                end if;
            end if;
        end if;
    end process;
    valid_hit <= v; wrong_hit <= w; answered <= locked;
end architecture;
