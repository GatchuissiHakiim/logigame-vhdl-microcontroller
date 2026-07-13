-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_register_buffer is end; architecture sim of tb_register_buffer is
signal clk,rst,en: std_logic:='0'; signal din,dout: signed(7 downto 0);
begin
clk<=not clk after 5 ns; dut: entity work.register_buffer port map(clk=>clk,rst=>rst,en=>en,din=>din,dout=>dout);
process begin rst<='1'; wait for 12 ns; rst<='0'; assert dout=0 report "reset" severity error; din<=to_signed(12,8); en<='1'; wait for 10 ns; assert dout=12 report "load" severity error; en<='0'; din<=to_signed(5,8); wait for 10 ns; assert dout=12 report "hold" severity error; report "tb_register_buffer OK" severity note; wait; end process;
end;
