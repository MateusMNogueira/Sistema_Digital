library ieee;
use ieee.std_logic_1164.all;

entity Multiplexador_4E_5B is
  port ( i0, i1, i2, i3: in std_logic_vector(4 downto 0);
         s1, s0: in std_logic;
         q: out std_logic_vector(4 downto 0)
  );
end Multiplexador_4E_5B;

architecture Structure of Multiplexador_4E_5B is
  component Multiplexador_4E_1B
    port ( i0, i1, i2, i3, s1, s0: in std_logic;
           q: out std_logic
    );
  end component;
begin
  Mux2E1B_0: Multiplexador_4E_1B port map
      (i0(0),  i1(0),  i2(0),  i3(0), s1, s0,  q(0));
  Mux2E1B_1: Multiplexador_4E_1B port map
      (i0(1),  i1(1),  i2(1),  i3(1), s1, s0,  q(1));
  Mux2E1B_2: Multiplexador_4E_1B port map
      (i0(2),  i1(2),  i2(2),  i3(2), s1, s0,  q(2));
  Mux2E1B_3: Multiplexador_4E_1B port map
      (i0(3),  i1(3),  i2(3),  i3(3), s1, s0,  q(3)); 
  Mux2E1B_4: Multiplexador_4E_1B port map
      (i0(4),  i1(4),  i2(4),  i3(4), s1, s0,  q(4));
end Structure;




