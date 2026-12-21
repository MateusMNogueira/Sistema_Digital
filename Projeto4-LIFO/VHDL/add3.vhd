
library ieee;
use ieee.std_logic_1164.all;

entity add3 is
   port (
      a  : in  std_logic_vector(3 downto 0); -- Entrada a3, a2, a1, a0
      s  : out std_logic_vector(3 downto 0); -- Saida s3, s2, s1, s0 (pino d do mux)
      Co : out std_logic                     -- Carry out do somador
   );
end add3;

architecture logica of add3 is
 
   signal and_esq, and_dir, or_meio, sh : std_logic;
   constant b  : std_logic_vector(3 downto 0) := "0011";
   constant ci : std_logic := '0';
   signal soma : std_logic_vector(3 downto 0);
   signal c    : std_logic_vector(4 downto 0);

begin

   and_esq <= a(2) and a(1);
   and_dir <= a(2) and a(0);
   or_meio <= and_esq or and_dir;
   sh      <= a(3) or or_meio;

   c(0) <= ci;

   soma(0) <= a(0) xor b(0) xor c(0);
   c(1)    <= (a(0) and b(0)) or (a(0) and c(0)) or (b(0) and c(0));

   soma(1) <= a(1) xor b(1) xor c(1);
   c(2)    <= (a(1) and b(1)) or (a(1) and c(1)) or (b(1) and c(1));

   soma(2) <= a(2) xor b(2) xor c(2);
   c(3)    <= (a(2) and b(2)) or (a(2) and c(2)) or (b(2) and c(2));

   soma(3) <= a(3) xor b(3) xor c(3);
   c(4)    <= (a(3) and b(3)) or (a(3) and c(3)) or (b(3) and c(3));

   Co <= c(4);

   s <= a when sh = '0' else soma;

end logica;