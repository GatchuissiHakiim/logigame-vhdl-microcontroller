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

entity cache_memory is
    port(
        clk           : in  std_logic;
        rst           : in  std_logic;
        we_cache1     : in  std_logic;
        we_cache2     : in  std_logic;
        we_sel_fct    : in  std_logic;
        we_sel_out    : in  std_logic;
        data_in       : in  signed(7 downto 0);
        sel_fct_in    : in  std_logic_vector(3 downto 0);
        sel_out_in    : in  std_logic_vector(1 downto 0);
        mem_cache_1   : out signed(7 downto 0);
        mem_cache_2   : out signed(7 downto 0);
        mem_sel_fct   : out std_logic_vector(3 downto 0);
        mem_sel_out   : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of cache_memory is
    signal c1, c2 : signed(7 downto 0);
    signal sf : std_logic_vector(3 downto 0);
    signal so : std_logic_vector(1 downto 0);
begin
    process(clk, rst)
    begin
        if rst='1' then
            c1 <= (others=>'0'); c2 <= (others=>'0');
            sf <= (others=>'0'); so <= (others=>'0');
        elsif rising_edge(clk) then
            if we_cache1='1' then c1 <= data_in; end if;
            if we_cache2='1' then c2 <= data_in; end if;
            if we_sel_fct='1' then sf <= sel_fct_in; end if;
            if we_sel_out='1' then so <= sel_out_in; end if;
        end if;
    end process;
    mem_cache_1 <= c1; mem_cache_2 <= c2; mem_sel_fct <= sf; mem_sel_out <= so;
end architecture;
