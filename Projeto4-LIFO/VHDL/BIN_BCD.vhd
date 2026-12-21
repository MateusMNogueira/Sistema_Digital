
library ieee;
use ieee.std_logic_1164.all;

entity bin_bcd_13b is
   port (
      A       : in  std_logic_vector(12 downto 0); -- Entrada binaria (r_data[12:0])
      Milhar  : out std_logic_vector(3 downto 0);  -- M3 M2 M1 M0 (HEX3)
      Centena : out std_logic_vector(3 downto 0);  -- C3 C2 C1 C0 (HEX2)
      Dezena  : out std_logic_vector(3 downto 0);  -- D3 D2 D1 D0 (HEX1)
      Unidade : out std_logic_vector(3 downto 0)   -- U3 U2 U1 U0 (HEX0)
   );
end bin_bcd_13b;

architecture estrutural of bin_bcd_13b is

   component add3 is
      port (
         a  : in  std_logic_vector(3 downto 0);
         s  : out std_logic_vector(3 downto 0);
         Co : out std_logic
      );
   end component;

   -- Fios de saida s(3 downto 0) de cada um dos 21 blocos ADD3
   -- Coluna 1 (Direita - gera Unidade): Linhas 1 a 10
   signal s_1_1, s_2_1, s_3_1, s_4_1, s_5_1 : std_logic_vector(3 downto 0);
   signal s_6_1, s_7_1, s_8_1, s_9_1, s_10_1 : std_logic_vector(3 downto 0);

   -- Coluna 2 (Meio - gera Dezena): Linhas 4 a 10
   signal s_4_2, s_5_2, s_6_2, s_7_2, s_8_2, s_9_2, s_10_2 : std_logic_vector(3 downto 0);

   -- Coluna 3 (Esquerda - gera Centena e Milhar): Linhas 7 a 10
   signal s_7_3, s_8_3, s_9_3, s_10_3 : std_logic_vector(3 downto 0);

begin

   -- Linha 1: i3='0', i2=A(12), i1=A(11), i0=A(10)
   U_L1_C1: add3 port map (
      a(3) => '0', a(2) => A(12), a(1) => A(11), a(0) => A(10),
      s    => s_1_1, Co => open
   );

   -- Linha 2: i3=s_1_1(2), i2=s_1_1(1), i1=s_1_1(0), i0=A(9)
   U_L2_C1: add3 port map (
      a(3) => s_1_1(2), a(2) => s_1_1(1), a(1) => s_1_1(0), a(0) => A(9),
      s    => s_2_1, Co => open
   );

   -- Linha 3: i3=s_2_1(2), i2=s_2_1(1), i1=s_2_1(0), i0=A(8)
   U_L3_C1: add3 port map (
      a(3) => s_2_1(2), a(2) => s_2_1(1), a(1) => s_2_1(0), a(0) => A(8),
      s    => s_3_1, Co => open
   );

   -- Linha 4:
   U_L4_C2: add3 port map (
      a(3) => '0', a(2) => s_1_1(3), a(1) => s_2_1(3), a(0) => s_3_1(3),
      s    => s_4_2, Co => open
   );
   U_L4_C1: add3 port map (
      a(3) => s_3_1(2), a(2) => s_3_1(1), a(1) => s_3_1(0), a(0) => A(7),
      s    => s_4_1, Co => open
   );

   -- Linha 5:
   U_L5_C2: add3 port map (
      a(3) => s_4_2(2), a(2) => s_4_2(1), a(1) => s_4_2(0), a(0) => s_4_1(3),
      s    => s_5_2, Co => open
   );
   U_L5_C1: add3 port map (
      a(3) => s_4_1(2), a(2) => s_4_1(1), a(1) => s_4_1(0), a(0) => A(6),
      s    => s_5_1, Co => open
   );

   -- Linha 6:
   U_L6_C2: add3 port map (
      a(3) => s_5_2(2), a(2) => s_5_2(1), a(1) => s_5_2(0), a(0) => s_5_1(3),
      s    => s_6_2, Co => open
   );
   U_L6_C1: add3 port map (
      a(3) => s_5_1(2), a(2) => s_5_1(1), a(1) => s_5_1(0), a(0) => A(5),
      s    => s_6_1, Co => open
   );

   -- Linha 7:
   U_L7_C3: add3 port map (
      a(3) => '0', a(2) => s_4_2(3), a(1) => s_5_2(3), a(0) => s_6_2(3),
      s    => s_7_3, Co => open
   );
   U_L7_C2: add3 port map (
      a(3) => s_6_2(2), a(2) => s_6_2(1), a(1) => s_6_2(0), a(0) => s_6_1(3),
      s    => s_7_2, Co => open
   );
   U_L7_C1: add3 port map (
      a(3) => s_6_1(2), a(2) => s_6_1(1), a(1) => s_6_1(0), a(0) => A(4),
      s    => s_7_1, Co => open
   );

   -- Linha 8:
   U_L8_C3: add3 port map (
      a(3) => s_7_3(2), a(2) => s_7_3(1), a(1) => s_7_3(0), a(0) => s_7_2(3),
      s    => s_8_3, Co => open
   );
   U_L8_C2: add3 port map (
      a(3) => s_7_2(2), a(2) => s_7_2(1), a(1) => s_7_2(0), a(0) => s_7_1(3),
      s    => s_8_2, Co => open
   );
   U_L8_C1: add3 port map (
      a(3) => s_7_1(2), a(2) => s_7_1(1), a(1) => s_7_1(0), a(0) => A(3),
      s    => s_8_1, Co => open
   );

   -- Linha 9:
   U_L9_C3: add3 port map (
      a(3) => s_8_3(2), a(2) => s_8_3(1), a(1) => s_8_3(0), a(0) => s_8_2(3),
      s    => s_9_3, Co => open
   );
   U_L9_C2: add3 port map (
      a(3) => s_8_2(2), a(2) => s_8_2(1), a(1) => s_8_2(0), a(0) => s_8_1(3),
      s    => s_9_2, Co => open
   );
   U_L9_C1: add3 port map (
      a(3) => s_8_1(2), a(2) => s_8_1(1), a(1) => s_8_1(0), a(0) => A(2),
      s    => s_9_1, Co => open
   );

   -- Linha 10 (Ultima linha de blocos ADD3):
   U_L10_C3: add3 port map (
      a(3) => s_9_3(2), a(2) => s_9_3(1), a(1) => s_9_3(0), a(0) => s_9_2(3),
      s    => s_10_3, Co => open
   );
   U_L10_C2: add3 port map (
      a(3) => s_9_2(2), a(2) => s_9_2(1), a(1) => s_9_2(0), a(0) => s_9_1(3),
      s    => s_10_2, Co => open
   );
   U_L10_C1: add3 port map (
      a(3) => s_9_1(2), a(2) => s_9_1(1), a(1) => s_9_1(0), a(0) => A(1),
      s    => s_10_1, Co => open
   );

   -- Milhar: M3=s3(L7_C3), M2=s3(L8_C3), M1=s3(L9_C3), M0=s3(L10_C3)
   Milhar(3) <= s_7_3(3);
   Milhar(2) <= s_8_3(3);
   Milhar(1) <= s_9_3(3);
   Milhar(0) <= s_10_3(3);

   -- Centena: C3=s2(L10_C3), C2=s1(L10_C3), C1=s0(L10_C3), C0=s3(L10_C2)
   Centena(3) <= s_10_3(2);
   Centena(2) <= s_10_3(1);
   Centena(1) <= s_10_3(0);
   Centena(0) <= s_10_2(3);

   -- Dezena: D3=s2(L10_C2), D2=s1(L10_C2), D1=s0(L10_C2), D0=s3(L10_C1)
   Dezena(3) <= s_10_2(2);
   Dezena(2) <= s_10_2(1);
   Dezena(1) <= s_10_2(0);
   Dezena(0) <= s_10_1(3);

   -- Unidade: U3=s2(L10_C1), U2=s1(L10_C1), U1=s0(L10_C1), U0=A(0)
   Unidade(3) <= s_10_1(2);
   Unidade(2) <= s_10_1(1);
   Unidade(1) <= s_10_1(0);
   Unidade(0) <= A(0);

end estrutural;