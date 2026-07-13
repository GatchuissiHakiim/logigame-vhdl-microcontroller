-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_datapath is end; architecture sim of tb_datapath is
signal clk,rst,load,we: std_logic:='0'; signal A,B: signed(3 downto 0); signal sf: std_logic_vector(3 downto 0); signal sr,so: std_logic_vector(1 downto 0); signal r,r1,r2,r3: signed(7 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.datapath port map(clk=>clk,rst=>rst,A_in=>A,B_in=>B,load_ab=>load,sel_fct=>sf,sel_route=>sr,sel_out=>so,we_result=>we,result_out=>r,res_out_1=>r1,res_out_2=>r2,res_out_3=>r3);
process begin rst<='1'; wait for 12 ns; rst<='0'; A<=to_signed(3,4); B<=to_signed(2,4); sr<="00"; sf<="1011"; so<="01"; we<='1'; wait for 10 ns; assert r1=6 report "res1" severity error; sf<="1001"; so<="10"; wait for 10 ns; assert r2 = not (to_signed(5,8) xor to_signed(3,8)) report "res2" severity error; so<="11"; wait for 10 ns; assert r3(0)='1' report "res3" severity error; report "tb_datapath OK" severity note; wait; end process;
end;
