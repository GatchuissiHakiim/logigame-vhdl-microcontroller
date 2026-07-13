-- ============================================================
-- Projet      : LogiGame FPGA + Microcontroleur VHDL
-- Auteur      : Projet etudiant
-- Date        : 2026-05-24
-- Description : Module VHDL synthetisable / testbench associe
-- Remarque    : Utilise ieee.std_logic_1164 et ieee.numeric_std
-- ============================================================

library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
entity tb_instruction_memory is end; architecture sim of tb_instruction_memory is
signal addr: unsigned(3 downto 0); signal f: std_logic_vector(3 downto 0); signal o: std_logic_vector(1 downto 0); signal d: std_logic;
begin dut: entity work.instruction_memory port map(addr=>addr,sel_fct=>f,sel_out=>o,done_instr=>d);
process begin addr<="0000"; wait for 1 ns; assert f="1011" and o="01" report "instr0" severity error; addr<="0100"; wait for 1 ns; assert d='1' report "done" severity error; report "tb_instruction_memory OK" severity note; wait; end process;
end;
