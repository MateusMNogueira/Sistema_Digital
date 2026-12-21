library ieee;
use ieee.std_logic_1164.all;

-- Decodificador 4 -> 16 com enable.
--   s(n) = '1' somente quando en = '1' e a = n
entity Decodificador_4E_16S is
  port ( a: in std_logic_vector(3 downto 0);
         en: in std_logic;
         s: out std_logic_vector(15 downto 0)
  );
end Decodificador_4E_16S;

architecture Behaviour of Decodificador_4E_16S is
  signal na: std_logic_vector(3 downto 0);
begin
  na <= not a;
  s(0)  <= en and na(3) and na(2) and na(1) and na(0);
  s(1)  <= en and na(3) and na(2) and na(1) and  a(0);
  s(2)  <= en and na(3) and na(2) and  a(1) and na(0);
  s(3)  <= en and na(3) and na(2) and  a(1) and  a(0);
  s(4)  <= en and na(3) and  a(2) and na(1) and na(0);
  s(5)  <= en and na(3) and  a(2) and na(1) and  a(0);
  s(6)  <= en and na(3) and  a(2) and  a(1) and na(0);
  s(7)  <= en and na(3) and  a(2) and  a(1) and  a(0);
  s(8)  <= en and  a(3) and na(2) and na(1) and na(0);
  s(9)  <= en and  a(3) and na(2) and na(1) and  a(0);
  s(10) <= en and  a(3) and na(2) and  a(1) and na(0);
  s(11) <= en and  a(3) and na(2) and  a(1) and  a(0);
  s(12) <= en and  a(3) and  a(2) and na(1) and na(0);
  s(13) <= en and  a(3) and  a(2) and na(1) and  a(0);
  s(14) <= en and  a(3) and  a(2) and  a(1) and na(0);
  s(15) <= en and  a(3) and  a(2) and  a(1) and  a(0);
end Behaviour;
