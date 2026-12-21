library ieee;
use ieee.std_logic_1164.all;

entity bloco_funcoes is
port (
A, B : in std_logic_vector(7 downto 0);

-- Função 1: ADD
S_1    : out std_logic_vector(7 downto 0);
Cout_1 : out std_logic;

-- Função 2: SUB
S_2    : out std_logic_vector(7 downto 0);
Cout_2 : out std_logic;

-- Função 3: MULT
S_3    : out std_logic_vector(7 downto 0);
Cout_3 : out std_logic;

-- Função 4: INC
S_4    : out std_logic_vector(7 downto 0);
Cout_4 : out std_logic;

-- Função 5: DEC
S_5    : out std_logic_vector(7 downto 0);
Cout_5 : out std_logic;

-- Função 6: SHL
S_6    : out std_logic_vector(7 downto 0);
Cout_6 : out std_logic;

-- Função 7: SHR
S_7    : out std_logic_vector(7 downto 0);
Cout_7 : out std_logic;

-- Funções diretas e lógicas (8WP, 8WA, AND, OR, XOR, NOT)
S_8    : out std_logic_vector(7 downto 0); -- 8WP (A)
S_9    : out std_logic_vector(7 downto 0); -- 8WA (B)
S_10   : out std_logic_vector(7 downto 0); -- AND
S_11   : out std_logic_vector(7 downto 0); -- OR
S_12   : out std_logic_vector(7 downto 0); -- XOR
S_13   : out std_logic_vector(7 downto 0)  -- NOT
);
end bloco_funcoes;

architecture ckt of bloco_funcoes is
component Somador_8bits
port (
A_8bits, B_8bits : in  std_logic_vector(7 downto 0);
Carry8_in        : in  std_logic;
S8_bits          : out std_logic_vector(7 downto 0);
Carry8_out       : out std_logic
);
end component;

component Subtrator8bits
port (
A_sub, B_sub : in  std_logic_vector(7 downto 0);
Carrysub_out : out std_logic;
S_sub        : out std_logic_vector(7 downto 0)
);
end component;

component Mult_8b
port (
A_mult, B_mult : in  std_logic_vector(7 downto 0);
S_mult         : out std_logic_vector(7 downto 0);
Carry_outmult  : out std_logic
);
end component;

component Incrementador8b
port (
A_inc: in  std_logic_vector(7 downto 0);
Carry_outinc : out std_logic;
S_inc: out std_logic_vector(7 downto 0)
);
end component;

component Decrementador8b
port (
A_dec        : in  std_logic_vector(7 downto 0);
S_dec        : out std_logic_vector(7 downto 0);
Carry_outdec : out std_logic
);
end component;

component shl_8b
port (
A_shl, B_shl  : in  std_logic_vector(7 downto 0);
S_shl         : out std_logic_vector(7 downto 0);
Carry_out_shl : out std_logic
);
end component;

component shr_8b
port (
A_shr, B_shr  : in  std_logic_vector(7 downto 0);
S_shr         : out std_logic_vector(7 downto 0);
Carry_out_shr : out std_logic
);
end component;
begin

-- ADD (+)
U_ADD : Somador_8bits port map (
A_8bits    => A,
B_8bits    => B,
Carry8_in  => '0',
S8_bits    => S_1,
Carry8_out => Cout_1
);

-- SUB (-)
U_SUB : Subtrator8bits port map (
A_sub        => A,
B_sub        => B,
Carrysub_out => Cout_2,
S_sub        => S_2
);

-- MULT (X)
U_MULT : Mult_8b port map (
A_mult        => A,
B_mult        => B,
S_mult        => S_3,
Carry_outmult => Cout_3
);

-- INC (++)
U_INC : Incrementador8b port map (
A_inc        => A,
Carry_outinc => Cout_4,
S_inc        => S_4
);

-- DEC (--)
U_DEC : Decrementador8b port map (
A_dec        => A,
S_dec        => S_5,
Carry_outdec => Cout_5
);

-- SHL (<<)
U_SHL : shl_8b port map (
A_shl         => A,
B_shl         => B,
S_shl         => S_6,
Carry_out_shl => Cout_6
  );

-- SHR (>>)
U_SHR : shr_8b port map (
A_shr         => A,
B_shr         => B,
S_shr         => S_7,
Carry_out_shr => Cout_7
);

-- Passagens e operações lógicas diretas
S_8  <= A;       -- 8WP
S_9  <= B;       -- 8WA
S_10 <= A and B; -- AND
S_11 <= A or B;  -- OR
S_12 <= A xor B; -- XOR
S_13 <= not A;   -- NOT

end ckt;