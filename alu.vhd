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

entity alu is
    port(
        A       : in  signed(3 downto 0);
        B       : in  signed(3 downto 0);
        SEL_FCT : in  std_logic_vector(3 downto 0);
        CARRY_IN: in  std_logic;
        RESULT  : out signed(7 downto 0);
        CARRY_OUT: out std_logic
    );
end entity;

architecture rtl of alu is
begin
    process(A, B, SEL_FCT, CARRY_IN)
        variable a8, b8 : signed(7 downto 0);
        variable tmp9   : signed(8 downto 0);
        variable ci     : signed(8 downto 0);
        variable r      : signed(7 downto 0);
    begin
        a8 := resize(A, 8);
        b8 := resize(B, 8);
        r := (others => '0');
        tmp9 := (others => '0');
        ci := (others => '0');
        if CARRY_IN = '1' then ci := to_signed(1, 9); end if;
        case SEL_FCT is
            when "0000" => r := (others => '0');                 -- NOP
            when "0001" => r := a8;                              -- A
            when "0010" => r := not a8;                          -- NOT A
            when "0011" => r := b8;                              -- B
            when "0100" => r := not b8;                          -- NOT B
            when "0101" => r := a8 and b8;                       -- A AND B
            when "0110" => r := a8 or b8;                        -- A OR B
            when "0111" => r := a8 xor b8;                       -- A XOR B
            when "1000" =>                                     -- A+B+Cin
                tmp9 := resize(A,9) + resize(B,9) + ci;
                r := tmp9(7 downto 0);
            when "1001" => r := resize(A,8) + resize(B,8);       -- A+B
            when "1010" => r := resize(A,8) - resize(B,8);       -- A-B
            when "1011" => r := resize(A * B, 8);                -- A*B
            when "1100" => r := shift_left(a8, 1);               -- A << 1
            when "1101" => r := shift_right(a8, 1);              -- A >> 1 arith
            when "1110" => r := shift_left(b8, 1);               -- B << 1
            when others => r := shift_right(b8, 1);              -- B >> 1 arith
        end case;
        RESULT <= r;
        CARRY_OUT <= tmp9(8);
    end process;
end architecture;
