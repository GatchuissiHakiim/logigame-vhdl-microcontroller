-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_microcontroller_core is end; architecture sim of tb_microcontroller_core is
signal clk,rst,start,done: std_logic:='0'; signal A,B: signed(3 downto 0); signal r,r1,r2,r3: signed(7 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.microcontroller_core port map(clk=>clk,rst=>rst,start=>start,A_in=>A,B_in=>B,result=>r,res_out_1=>r1,res_out_2=>r2,res_out_3=>r3,done=>done);
process begin rst<='1'; wait for 12 ns; rst<='0'; A<=to_signed(3,4); B<=to_signed(2,4); start<='1'; wait for 60 ns; assert done='1' report "done" severity error; assert r1=6 report "RES_OUT_1" severity error; assert r2=not (to_signed(5,8) xor to_signed(3,8)) report "RES_OUT_2" severity error; assert r3=1 report "RES_OUT_3" severity error; report "tb_microcontroller_core OK" severity note; wait; end process;
end;
