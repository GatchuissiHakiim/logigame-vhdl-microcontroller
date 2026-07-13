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

entity instruction_memory is
    port(
        addr      : in  unsigned(3 downto 0);
        sel_fct   : out std_logic_vector(3 downto 0);
        sel_out   : out std_logic_vector(1 downto 0);
        done_instr: out std_logic
    );
end entity;

architecture rtl of instruction_memory is
    type instr_t is record
        fct  : std_logic_vector(3 downto 0);
        outp : std_logic_vector(1 downto 0);
        done : std_logic;
    end record;
    type rom_t is array(0 to 15) of instr_t;
    constant ROM : rom_t := (
        0 => ("1011", "01", '0'), -- RES_OUT_1 = A*B
        1 => ("1001", "10", '0'), -- base RES_OUT_2 = A+B
        2 => ("0111", "11", '0'), -- XOR helper
        3 => ("0101", "11", '0'), -- AND helper
        4 => ("0110", "11", '1'), -- OR helper / DONE
        others => ("0000", "00", '1')
    );
begin
    sel_fct <= ROM(to_integer(addr)).fct;
    sel_out <= ROM(to_integer(addr)).outp;
    done_instr <= ROM(to_integer(addr)).done;
end architecture;
