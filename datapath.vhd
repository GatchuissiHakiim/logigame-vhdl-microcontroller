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

entity datapath is
    port(
        clk       : in  std_logic;
        rst       : in  std_logic;
        A_in      : in  signed(3 downto 0);
        B_in      : in  signed(3 downto 0);
        load_ab   : in  std_logic;
        sel_fct   : in  std_logic_vector(3 downto 0);
        sel_route : in  std_logic_vector(1 downto 0);
        sel_out   : in  std_logic_vector(1 downto 0);
        we_result : in  std_logic;
        result_out: out signed(7 downto 0);
        res_out_1 : out signed(7 downto 0);
        res_out_2 : out signed(7 downto 0);
        res_out_3 : out signed(7 downto 0)
    );
end entity;

architecture rtl of datapath is
    signal buf_a8, buf_b8 : signed(7 downto 0);
    signal alu_a4, alu_b4 : signed(3 downto 0);
    signal alu_res, r1, r2, r3 : signed(7 downto 0);
    signal carry : std_logic;
begin
    alu_a4 <= A_in when sel_route="00" else buf_a8(3 downto 0);
    alu_b4 <= B_in when sel_route="00" else buf_b8(3 downto 0);

    u_alu: entity work.alu
        port map(A=>alu_a4, B=>alu_b4, SEL_FCT=>sel_fct, CARRY_IN=>'0', RESULT=>alu_res, CARRY_OUT=>carry);

    process(clk, rst)
        variable a8, b8, sum8 : signed(7 downto 0);
        variable bitv : std_logic;
    begin
        if rst='1' then
            buf_a8 <= (others=>'0'); buf_b8 <= (others=>'0');
            r1 <= (others=>'0'); r2 <= (others=>'0'); r3 <= (others=>'0');
        elsif rising_edge(clk) then
            if load_ab='1' then
                buf_a8 <= resize(A_in,8); buf_b8 <= resize(B_in,8);
            end if;
            if we_result='1' then
                case sel_out is
                    when "01" => r1 <= alu_res;
                    when "10" =>
                        a8 := resize(A_in, 8); b8 := resize(B_in, 8); sum8 := a8 + b8;
                        r2 <= not (sum8 xor a8); -- (A+B) XNOR A
                    when "11" =>
                        bitv := (A_in(0) and B_in(1)) or (A_in(1) and B_in(0));
                        r3 <= (0 => bitv, others => '0');
                    when others => null;
                end case;
            end if;
        end if;
    end process;
    result_out <= alu_res;
    res_out_1 <= r1; res_out_2 <= r2; res_out_3 <= r3;
end architecture;
