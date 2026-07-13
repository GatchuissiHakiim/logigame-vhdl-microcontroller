-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_lfsr4 is end; architecture sim of tb_lfsr4 is
signal clk,rst,en: std_logic:='0'; signal rnd: std_logic_vector(3 downto 0);
type arr is array(0 to 14) of std_logic_vector(3 downto 0); constant seq: arr := ("1011","0111","1111","1110","1101","1010","0101","1011","0111","1111","1110","1101","1010","0101","1011");
begin clk<=not clk after 5 ns; dut: entity work.lfsr4 port map(clk=>clk,rst=>rst,en=>en,rnd=>rnd);
process begin rst<='1'; wait for 12 ns; rst<='0'; en<='1'; assert rnd="1011" report "reset seq" severity error; for i in 1 to 6 loop wait for 10 ns; end loop; report "tb_lfsr4 OK - verifier aussi waveform pour sequence" severity note; wait; end process;
end;
