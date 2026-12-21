library ieee;
use ieee.std_logic_1164.all;

-- MUX 2x1 de 8 bits: sh = '0' -> i0 ; sh = '1' -> i1
entity Multiplexador_2E_8B is
  port ( i0, i1: in std_logic_vector(7 downto 0);
         sh: in std_logic;
         s: out std_logic_vector(7 downto 0)
  );
end Multiplexador_2E_8B;

architecture Structure of Multiplexador_2E_8B is
  component Multiplexador_2E_4B
    port ( i0, i1: in std_logic_vector(3 downto 0);
           sh: in std_logic;
           s: out std_logic_vector(3 downto 0)
    );
  end component;
begin
  MUX_Baixo: Multiplexador_2E_4B port map (i0(3 downto 0), i1(3 downto 0), sh, s(3 downto 0));
  MUX_Alto:  Multiplexador_2E_4B port map (i0(7 downto 4), i1(7 downto 4), sh, s(7 downto 4));
end Structure;
