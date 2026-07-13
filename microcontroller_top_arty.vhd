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

entity microcontroller_top_arty is
    port(
        clk100 : in  std_logic;
        btn0   : in  std_logic;
        btn1   : in  std_logic;
        sw     : in  std_logic_vector(7 downto 0);
        led    : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of microcontroller_top_arty is
    signal r, r1, r2, r3 : signed(7 downto 0);
    signal done_s : std_logic;
begin
    u_core: entity work.microcontroller_core
        port map(clk=>clk100, rst=>btn0, start=>btn1, A_in=>signed(sw(3 downto 0)),
                 B_in=>signed(sw(7 downto 4)), result=>r, res_out_1=>r1, res_out_2=>r2, res_out_3=>r3, done=>done_s);
    led(6 downto 0) <= std_logic_vector(r1(6 downto 0));
    led(7) <= done_s;
end architecture;
