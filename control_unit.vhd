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

entity control_unit is
    port(
        clk       : in  std_logic;
        rst       : in  std_logic;
        start     : in  std_logic;
        sel_fct   : out std_logic_vector(3 downto 0);
        sel_out   : out std_logic_vector(1 downto 0);
        sel_route : out std_logic_vector(1 downto 0);
        load_ab   : out std_logic;
        we_result : out std_logic;
        done      : out std_logic
    );
end entity;

architecture rtl of control_unit is
    type state_t is (IDLE, LOAD, EXEC1, EXEC2, EXEC3, DONE_S);
    signal state : state_t;
begin
    process(clk, rst)
    begin
        if rst='1' then
            state <= IDLE;
        elsif rising_edge(clk) then
            case state is
                when IDLE => if start='1' then state <= LOAD; end if;
                when LOAD => state <= EXEC1;
                when EXEC1 => state <= EXEC2;
                when EXEC2 => state <= EXEC3;
                when EXEC3 => state <= DONE_S;
                when DONE_S => if start='0' then state <= IDLE; end if;
            end case;
        end if;
    end process;

    process(state)
    begin
        sel_fct <= "0000"; sel_out <= "00"; sel_route <= "00";
        load_ab <= '0'; we_result <= '0'; done <= '0';
        case state is
            when LOAD => load_ab <= '1';
            when EXEC1 => sel_fct <= "1011"; sel_out <= "01"; we_result <= '1'; -- A*B
            when EXEC2 => sel_fct <= "1001"; sel_out <= "10"; we_result <= '1'; -- function 2 handled in datapath
            when EXEC3 => sel_fct <= "0101"; sel_out <= "11"; we_result <= '1'; -- function 3 handled in datapath
            when DONE_S => done <= '1';
            when others => null;
        end case;
    end process;
end architecture;
