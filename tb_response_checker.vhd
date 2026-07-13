-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_response_checker is end; architecture sim of tb_response_checker is
signal clk,rst,nr,bb,bg,br,to,v,w,a: std_logic:='0'; signal color: std_logic_vector(1 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.response_checker port map(clk=>clk,rst=>rst,new_round=>nr,color=>color,btn_blue=>bb,btn_green=>bg,btn_red=>br,timeout=>to,valid_hit=>v,wrong_hit=>w,answered=>a);
process begin rst<='1'; wait for 12 ns; rst<='0'; nr<='1'; color<="00"; wait for 10 ns; nr<='0'; bb<='1'; wait for 10 ns; assert v='1' report "bonne reponse bleu" severity error; bb<='0'; nr<='1'; wait for 10 ns; nr<='0'; br<='1'; wait for 10 ns; assert w='1' report "mauvaise reponse" severity error; report "tb_response_checker OK" severity note; wait; end process;
end;
