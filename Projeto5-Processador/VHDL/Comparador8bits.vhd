library ieee;
use ieee.std_logic_1164.all;

-- Comparador de 8 bits em cadeia (carry-ripple), do bit 7 (MSB) ao bit 0 (LSB),
-- montado com 8 celulas comparador1bit, como no slide "CMP".
--
-- Entrada da cadeia: in_gt = '0', in_eq = '1', in_lt = '0'
-- Saidas:
--   S(i) = out_eq da celula do bit i
--          = '1' se os bits 7..i de A e B sao todos iguais
--   S(0) = '1' se A = B (os 8 bits iguais)
--   Co   = S(0) (vai para o carry da ULA: C = '1' quando A = B)
-- As saidas out_gt e out_lt nao sao usadas (ficam abertas, como no slide).
entity Comparador8bits is
  port ( A, B: in std_logic_vector(7 downto 0);
         S: out std_logic_vector(7 downto 0);
         Co: out std_logic
  );
end Comparador8bits;

architecture estrutura of Comparador8bits is
  component comparador1bit
    port( A_compara_1bit: in std_logic;
          B_compara_1bit: in std_logic;
          InGreater: in std_logic;
          InEqual: in std_logic;
          InLower: in std_logic;
          OutGreater: out std_logic;
          OutEqual: out std_logic;
          OutLower: out std_logic
    );
  end component;

  -- carryXX(i) = saida da celula do bit i
  signal carryGt, carryEq, carryLt: std_logic_vector(7 downto 0);
begin
  Compara7: comparador1bit port map (A(7), B(7), '0', '1', '0',
                                     carryGt(7), carryEq(7), carryLt(7));
  Compara6: comparador1bit port map (A(6), B(6), carryGt(7), carryEq(7), carryLt(7),
                                     carryGt(6), carryEq(6), carryLt(6));
  Compara5: comparador1bit port map (A(5), B(5), carryGt(6), carryEq(6), carryLt(6),
                                     carryGt(5), carryEq(5), carryLt(5));
  Compara4: comparador1bit port map (A(4), B(4), carryGt(5), carryEq(5), carryLt(5),
                                     carryGt(4), carryEq(4), carryLt(4));
  Compara3: comparador1bit port map (A(3), B(3), carryGt(4), carryEq(4), carryLt(4),
                                     carryGt(3), carryEq(3), carryLt(3));
  Compara2: comparador1bit port map (A(2), B(2), carryGt(3), carryEq(3), carryLt(3),
                                     carryGt(2), carryEq(2), carryLt(2));
  Compara1: comparador1bit port map (A(1), B(1), carryGt(2), carryEq(2), carryLt(2),
                                     carryGt(1), carryEq(1), carryLt(1));
  Compara0: comparador1bit port map (A(0), B(0), carryGt(1), carryEq(1), carryLt(1),
                                     carryGt(0), carryEq(0), carryLt(0));

  S  <= carryEq;
  Co <= carryEq(0);
end estrutura;
