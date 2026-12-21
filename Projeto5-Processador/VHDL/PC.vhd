library ieee;
use ieee.std_logic_1164.all;

-- Program Counter (8 bits)
--   S_pc = '0' -> proximo valor = PC + 1 ; S_pc = '1' -> proximo valor = Value
--   PC_w = '1' -> grava ; PC_w = '0' -> mantem
--   clr  = '0' -> PC = 0 imediatamente (assincrono)
entity PC is
  port ( ck, clr, PC_w, S_pc: in std_logic;
         Value: in std_logic_vector(7 downto 0);
         Q: out std_logic_vector(7 downto 0)
  );
end PC;

architecture Structure of PC is
  component somador8bits
    port( A: in std_logic_vector(7 downto 0);
          B: in std_logic_vector(7 downto 0);
          Cin: in std_logic;
          Cout: out std_logic;
          S: out std_logic_vector(7 downto 0)
    );
  end component;
  component Multiplexador_2E_8B
    port ( i0, i1: in std_logic_vector(7 downto 0);
           sh: in std_logic;
           s: out std_logic_vector(7 downto 0)
    );
  end component;
  component Registrador_8B
    port ( ck, clr, en: in std_logic;
           d: in std_logic_vector(7 downto 0);
           q: out std_logic_vector(7 downto 0)
    );
  end component;
  signal auxQ, auxSoma, auxProx: std_logic_vector(7 downto 0);
  signal auxCo: std_logic;  -- carry do +1 (nao usado: 255 + 1 volta a 0)
begin
  Incremento: somador8bits port map ("00000001", auxQ, '0', auxCo, auxSoma);
  MUX_S_pc:   Multiplexador_2E_8B port map (auxSoma, Value, S_pc, auxProx);
  Reg_PC:     Registrador_8B port map (ck, clr, PC_w, auxProx, auxQ);  -- MUX PC_w fica dentro
  Q <= auxQ;
end Structure;
