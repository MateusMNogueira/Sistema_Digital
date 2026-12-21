library ieee;
use ieee.std_logic_1164.all;

entity Multiplexador_4E_1B is
  port ( i0, i1, i2, i3, s1, s0: in std_logic;
         q: out std_logic
  );
end Multiplexador_4E_1B;

architecture Structure of Multiplexador_4E_1B is
  component Multiplexador_2E_1B
    port ( i0, i1, sh: in std_logic;
           s: out std_logic
    );
  end component;
  signal auxD0, auxD1: std_logic;
begin
  MUX_0: Multiplexador_2E_1B port map(i0, i1, s0, auxD0);
  MUX_1: Multiplexador_2E_1B port map(i2, i3, s0, auxD1);
    
  MUX_2: Multiplexador_2E_1B port map(auxD0, auxD1, s1, q);
end Structure;


