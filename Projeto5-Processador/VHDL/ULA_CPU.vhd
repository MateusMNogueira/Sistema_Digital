library ieee;
use ieee.std_logic_1164.all;

-- ULA da CPU (Problema 05)
--   A = Rp, B = Rq (saidas do banco de registradores)
--   Key = proprio OPCODE da instrucao:
--     0100 ADD : S = A + B        C = carry da soma
--     0101 SUB : S = A - B        C = '1' se A >= B (sem emprestimo)
--     0110 AND : S = A and B      C = '0'
--     0111 OR  : S = A or B       C = '0'
--     1000 NOT : S = not B        C = '0'   (NOT usa o campo C -> Rq)
--     1001 XOR : S = A xor B      C = '0'
--     1010 CMP : S = Comparador8bits(A, B)   C = '1' se A = B
--     demais codigos: S = 0, C = 0
--   Z = '1' quando S = 00000000
entity ULA_CPU is
  port (A, B: in std_logic_vector(7 downto 0);
        Key: in std_logic_vector(3 downto 0);
        C, Z: out std_logic;
        S: out std_logic_vector(7 downto 0)
  );
end ULA_CPU;

architecture Structure of ULA_CPU is
  component Somador_8bits
    port(
    A_8bits,B_8bits: in std_logic_vector(7 downto 0);
    Carry8_in: in std_logic;
    S8_bits: out std_logic_vector(7 downto 0);
    Carry8_out: out std_logic
    );
  end component;
  component Subtrator8bits
    port(
    A_sub, B_sub : in std_logic_vector (7 downto 0);
    Carrysub_out: out std_logic;
    S_sub: out std_logic_vector (7 downto 0)
    );
  end component;
  component PORTA_AND
    port(
    A : in STD_LOGIC_VECTOR(7 DOWNTO 0);
    B : in STD_LOGIC_VECTOR(7 DOWNTO 0);
    S : out STD_LOGIC_VECTOR(7 DOWNTO 0));
  end component;
  component PORTA_OR
    port (
    A : in std_logic_vector(7 downto 0);
    B : in std_logic_vector(7 downto 0);
    S : out std_logic_vector(7 DOWNTO 0));
  end component;
  component PORTA_XOR
    PORT(
    A: in std_logic_vector(7 DOWNTO 0);
    B : in std_logic_vector(7 DOWNTO 0);
    S : out std_logic_vector(7 DOWNTO 0));
  end component;
  component PORTA_NOT
    PORT (
    A : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    S : OUT STD_LOGIC_VECTOR(7 DOWNTO 0));
  end component;
  component Comparador8bits
    port ( A, B: in std_logic_vector(7 downto 0);
           S: out std_logic_vector(7 downto 0);
           Co: out std_logic);
  end component;
  component Multiplexador_16E_8B
    port (E15, E14, E13, E12, E11, E10, E9, E8, E7, E6, E5, E4, E3, E2, E1, E0: in std_logic_vector(7 downto 0);
          k: in std_logic_vector(3 downto 0);
          s: out std_logic_vector(7 downto 0));
  end component;
  component Multiplexador_16E_1B
    port (i: in std_logic_vector(15 downto 0);
          k: in std_logic_vector(3 downto 0);
          o: out std_logic);
  end component;
  component NOR_8E_1B_1S
    port (a: in std_logic_vector(7 downto 0);
          s: out std_logic);
  end component;

  signal sADD, sSUB, sAND, sOR, sNOT, sXOR, sCMP, sZERO, auxS: std_logic_vector(7 downto 0);
  signal cADD, cSUB, cCMP: std_logic;
  signal auxC: std_logic_vector(15 downto 0);
begin
  F_ADD: Somador_8bits   port map (A, B, '0', sADD, cADD);
  F_SUB: Subtrator8bits  port map (A, B, cSUB, sSUB);
  F_AND: PORTA_AND       port map (A, B, sAND);
  F_OR:  PORTA_OR        port map (A, B, sOR);
  F_NOT: PORTA_NOT       port map (B, sNOT);
  F_XOR: PORTA_XOR       port map (A, B, sXOR);
  F_CMP: Comparador8bits port map (A, B, sCMP, cCMP);

  sZERO <= "00000000";

  -- Entradas do MUX: E15 ... E0 (Ek e escolhida quando Key = k)
  Saida: Multiplexador_16E_8B port map (
    sZERO, sZERO, sZERO, sZERO, sZERO,   -- E15..E11 (saltos): nao usados
    sCMP,                                -- E10 = 1010 CMP
    sXOR,                                -- E9  = 1001 XOR
    sNOT,                                -- E8  = 1000 NOT
    sOR,                                 -- E7  = 0111 OR
    sAND,                                -- E6  = 0110 AND
    sSUB,                                -- E5  = 0101 SUB
    sADD,                                -- E4  = 0100 ADD
    sZERO, sZERO, sZERO, sZERO,          -- E3..E0 (HLT, LDR, STR, MOV): nao usados
    Key, auxS);

  -- Carry: auxC(k) e escolhido quando Key = k
  auxC <= "00000" & cCMP & "0000" & cSUB & cADD & "0000";
  Carry: Multiplexador_16E_1B port map (auxC, Key, C);

  Zero: NOR_8E_1B_1S port map (auxS, Z);

  S <= auxS;
end Structure;
