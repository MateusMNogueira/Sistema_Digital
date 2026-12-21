library ieee;
use ieee.std_logic_1164.all;

-- Registrador de 8 bits com enable feito por MUX (como nos desenhos):
--   en = '0' -> i0 = q (mantem) ; en = '1' -> i1 = d (carrega)
--   clr = '0' -> zera imediatamente (assincrono, ffd do professor)
--   set do ffd fica fixo em '1' (inativo)
entity Registrador_8B is
  port ( ck, clr, en: in std_logic;
         d: in std_logic_vector(7 downto 0);
         q: out std_logic_vector(7 downto 0)
  );
end Registrador_8B;

architecture Structure of Registrador_8B is
  component Multiplexador_2E_8B
    port ( i0, i1: in std_logic_vector(7 downto 0);
           sh: in std_logic;
           s: out std_logic_vector(7 downto 0)
    );
  end component;
  component ffd
    port (ck, clr, set, d : in  std_logic;
                        q : out std_logic);
  end component;
  signal auxQ, auxD: std_logic_vector(7 downto 0);
begin
  MUX_Enable: Multiplexador_2E_8B port map (auxQ, d, en, auxD);

  FF0: ffd port map (ck, clr, '1', auxD(0), auxQ(0));
  FF1: ffd port map (ck, clr, '1', auxD(1), auxQ(1));
  FF2: ffd port map (ck, clr, '1', auxD(2), auxQ(2));
  FF3: ffd port map (ck, clr, '1', auxD(3), auxQ(3));
  FF4: ffd port map (ck, clr, '1', auxD(4), auxQ(4));
  FF5: ffd port map (ck, clr, '1', auxD(5), auxQ(5));
  FF6: ffd port map (ck, clr, '1', auxD(6), auxQ(6));
  FF7: ffd port map (ck, clr, '1', auxD(7), auxQ(7));

  q <= auxQ;
end Structure;
