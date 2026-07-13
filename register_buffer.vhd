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

entity register_buffer is
    generic(WIDTH : positive := 8);
    port(
        clk   : in  std_logic;
        rst   : in  std_logic;
        en    : in  std_logic;
        din   : in  signed(WIDTH-1 downto 0);
        dout  : out signed(WIDTH-1 downto 0)
    );
end entity;

architecture rtl of register_buffer is
    signal reg_q : signed(WIDTH-1 downto 0);
begin
    process(clk, rst)
    begin
        if rst = '1' then
            reg_q <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then reg_q <= din; end if;
        end if;
    end process;
    dout <= reg_q;
end architecture;
