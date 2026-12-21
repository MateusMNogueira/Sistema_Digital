library ieee;
use ieee.std_logic_1164.all;

entity Decodificador_4E_16O is
  port (s3, s2, s1, s0: in std_logic;
        en: out std_logic_vector(15 downto 0)
  );
end Decodificador_4E_16O;

architecture Behaviour of Decodificador_4E_16O is
begin
  en(15) <= s3 and s2 and s1 and s0;
  en(14) <= s3 and s2 and s1 and not s0;
  en(13) <= s3 and s2 and not s1 and s0;
  en(12) <= s3 and s2 and not s1 and not s0;
  en(11) <= s3 and not s2 and s1 and s0;
  en(10) <= s3 and not s2 and s1 and not s0;
  en(9) <= s3 and not s2 and not s1 and s0;
  en(8) <= s3 and not s2 and not s1 and not s0;
  en(7) <= not s3 and s2 and s1 and s0;
  en(6) <= not s3 and s2 and s1 and not s0;
  en(5) <= not s3 and s2 and not s1 and s0;
  en(4) <= not s3 and s2 and not s1 and not s0;
  en(3) <= not s3 and not s2 and s1 and s0;
  en(2) <= not s3 and not s2 and s1 and not s0;
  en(1) <= not s3 and not s2 and not s1 and s0;
  en(0) <= not s3 and not s2 and not s1 and not s0;
end Behaviour;
