-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_lfsr4_mcu is end; architecture sim of tb_lfsr4_mcu is
signal clk,rst,en: std_logic:='0'; signal rnd_hw,rnd_mcu: std_logic_vector(3 downto 0);
begin clk<=not clk after 5 ns; u1: entity work.lfsr4 port map(clk=>clk,rst=>rst,en=>en,rnd=>rnd_hw); u2: entity work.lfsr4_mcu port map(clk=>clk,rst=>rst,en=>en,rnd=>rnd_mcu);
process begin rst<='1'; wait for 12 ns; rst<='0'; en<='1'; for i in 0 to 15 loop wait for 10 ns; assert rnd_hw=rnd_mcu report "sequence MCU differente" severity error; end loop; report "tb_lfsr4_mcu OK" severity note; wait; end process;
end;
