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

entity difficulty_timer is
    generic(CLK_FREQ_HZ: natural := 100000000; SIM_DIVISOR: natural := 1000000);
    port(clk: in std_logic; rst: in std_logic; start: in std_logic; sw: in std_logic_vector(1 downto 0); timeout: out std_logic; running: out std_logic);
end entity;
architecture rtl of difficulty_timer is
    signal cnt, limit_v : natural := 0;
    signal run, to_s : std_logic := '0';
    function lim(sw: std_logic_vector(1 downto 0)) return natural is
        variable base : natural;
    begin
        case sw is
            when "00" => base := 4*CLK_FREQ_HZ;
            when "01" => base := 2*CLK_FREQ_HZ;
            when "10" => base := CLK_FREQ_HZ;
            when others => base := CLK_FREQ_HZ/2;
        end case;
        if SIM_DIVISOR > 1 then return base / SIM_DIVISOR; else return base; end if;
    end function;
begin
    process(clk, rst)
    begin
        if rst='1' then cnt<=0; limit_v<=0; run<='0'; to_s<='0';
        elsif rising_edge(clk) then
            to_s <= '0';
            if start='1' then cnt<=0; limit_v<=lim(sw); run<='1';
            elsif run='1' then
                if cnt >= limit_v then run<='0'; to_s<='1'; else cnt <= cnt + 1; end if;
            end if;
        end if;
    end process;
    timeout <= to_s; running <= run;
end architecture;
