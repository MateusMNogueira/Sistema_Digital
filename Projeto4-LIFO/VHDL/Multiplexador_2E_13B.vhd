library ieee;
use ieee.std_logic_1164.all;

entity Multiplexador_2E_13B is
  port ( i0, i1: in std_logic_vector(12 downto 0);
         key: in std_logic;
         s: out std_logic_vector(12 downto 0)
  );
end Multiplexador_2E_13B;

architecture Structure of Multiplexador_2E_13B is
  component Multiplexador_2E_1B
    port ( i0, i1, sh: in std_logic;
           s: out std_logic
    );
  end component;
begin
  Mux2E1B_0: Multiplexador_2E_1B port map(i0(0),  i1(0),  key,  s(0));
  Mux2E1B_1: Multiplexador_2E_1B port map(i0(1),  i1(1),  key,  s(1));
  Mux2E1B_2: Multiplexador_2E_1B port map(i0(2),  i1(2),  key,  s(2));
  Mux2E1B_3: Multiplexador_2E_1B port map(i0(3),  i1(3),  key,  s(3)); 
  Mux2E1B_4: Multiplexador_2E_1B port map(i0(4),  i1(4),  key,  s(4));
  Mux2E1B_5: Multiplexador_2E_1B port map(i0(5),  i1(5),  key,  s(5)); 
  Mux2E1B_6: Multiplexador_2E_1B port map(i0(6),  i1(6),  key,  s(6));
  Mux2E1B_7: Multiplexador_2E_1B port map(i0(7),  i1(7),  key,  s(7)); 
  Mux2E1B_8: Multiplexador_2E_1B port map(i0(8),  i1(8),  key,  s(8));
  Mux2E1B_9: Multiplexador_2E_1B port map(i0(9),  i1(9),  key,  s(9));
  Mux2E1B_10: Multiplexador_2E_1B port map(i0(10), i1(10), key,  s(10));
  Mux2E1B_11: Multiplexador_2E_1B port map(i0(11), i1(11), key,  s(11));
  Mux2E1B_12: Multiplexador_2E_1B port map(i0(12), i1(12), key,  s(12));
end Structure;


