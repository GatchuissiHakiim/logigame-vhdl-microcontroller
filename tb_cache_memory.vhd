-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_cache_memory is end; architecture sim of tb_cache_memory is
signal clk,rst,we1,we2,wesf,weso: std_logic:='0'; signal din,c1,c2: signed(7 downto 0); signal sfi,sfo: std_logic_vector(3 downto 0); signal soi,soo: std_logic_vector(1 downto 0);
begin
clk<=not clk after 5 ns; dut: entity work.cache_memory port map(clk=>clk,rst=>rst,we_cache1=>we1,we_cache2=>we2,we_sel_fct=>wesf,we_sel_out=>weso,data_in=>din,sel_fct_in=>sfi,sel_out_in=>soi,mem_cache_1=>c1,mem_cache_2=>c2,mem_sel_fct=>sfo,mem_sel_out=>soo);
process begin rst<='1'; wait for 12 ns; rst<='0'; din<=to_signed(7,8); sfi<="1011"; soi<="10"; we1<='1'; we2<='1'; wesf<='1'; weso<='1'; wait for 10 ns; assert c1=7 and c2=7 and sfo="1011" and soo="10" report "cache write" severity error; report "tb_cache_memory OK" severity note; wait; end process;
end;
