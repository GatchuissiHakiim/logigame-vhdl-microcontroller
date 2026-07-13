-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_difficulty_timer is end; architecture sim of tb_difficulty_timer is
signal clk,rst,start,timeout,running: std_logic:='0'; signal sw: std_logic_vector(1 downto 0);
begin clk<=not clk after 5 ns; dut: entity work.difficulty_timer generic map(CLK_FREQ_HZ=>100, SIM_DIVISOR=>100) port map(clk=>clk,rst=>rst,start=>start,sw=>sw,timeout=>timeout,running=>running);
process begin rst<='1'; wait for 12 ns; rst<='0'; for i in 0 to 3 loop sw<=std_logic_vector(to_unsigned(i,2)); start<='1'; wait for 10 ns; start<='0'; wait until timeout='1'; report "timer niveau OK" severity note; end loop; report "tb_difficulty_timer OK" severity note; wait; end process;
end;
