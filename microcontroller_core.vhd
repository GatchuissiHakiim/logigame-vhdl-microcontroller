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

entity microcontroller_core is
    port(
        clk       : in  std_logic;
        rst       : in  std_logic;
        start     : in  std_logic;
        A_in      : in  signed(3 downto 0);
        B_in      : in  signed(3 downto 0);
        result    : out signed(7 downto 0);
        res_out_1 : out signed(7 downto 0);
        res_out_2 : out signed(7 downto 0);
        res_out_3 : out signed(7 downto 0);
        done      : out std_logic
    );
end entity;

architecture rtl of microcontroller_core is
    signal sel_fct : std_logic_vector(3 downto 0);
    signal sel_out, sel_route : std_logic_vector(1 downto 0);
    signal load_ab, we_result : std_logic;
begin
    u_cu: entity work.control_unit
        port map(clk=>clk, rst=>rst, start=>start, sel_fct=>sel_fct, sel_out=>sel_out,
                 sel_route=>sel_route, load_ab=>load_ab, we_result=>we_result, done=>done);
    u_dp: entity work.datapath
        port map(clk=>clk, rst=>rst, A_in=>A_in, B_in=>B_in, load_ab=>load_ab,
                 sel_fct=>sel_fct, sel_route=>sel_route, sel_out=>sel_out, we_result=>we_result,
                 result_out=>result, res_out_1=>res_out_1, res_out_2=>res_out_2, res_out_3=>res_out_3);
end architecture;
