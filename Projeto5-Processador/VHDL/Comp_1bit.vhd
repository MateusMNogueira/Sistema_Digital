
library ieee;
use ieee.std_logic_1164.all;

entity comparador1bit is
  
    port( A_compara_1bit: in std_logic;
          B_compara_1bit: in std_logic;
          InGreater: in std_logic;
          InEqual: in std_logic;
          InLower: in std_logic;
          OutGreater: out std_logic;
          OutEqual: out std_logic;
          OutLower: out std_logic
          );
          
end comparador1bit;

--Foram adicionados os nomes das entradas e qual o tipo das mesmas

architecture estrutura of comparador1bit is
  begin
    
    OutGreater <= InGreater or (A_compara_1bit and (not B_compara_1bit));
    
    OutEqual <= InEqual and (A_compara_1bit XNOR B_compara_1bit);
    
    OutLower <= InLower or ((not A_compara_1bit) and B_compara_1bit);
  
  end estrutura;
  
  -- Gt = ingt + (A * B')
  -- Eq = ineq * (A XNOR B)
  -- Lt = inlt + (A' * B)

