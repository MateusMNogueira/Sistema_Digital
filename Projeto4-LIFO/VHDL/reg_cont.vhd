library ieee;
use ieee.std_logic_1164.all;

entity reg_cont is
  port (inc, dec: in std_logic_vector(4 downto 0);
        pop, push, lmp, clk: in std_logic;
        sp: out std_logic_vector(4 downto 0)
  );
end reg_cont;

architecture Structure of reg_cont is
  component ffd
    port (ck, clr, set, d : in  std_logic;
          q : out std_logic);
  end component;
  
  component Multiplexador_4E_5B
    port ( i0, i1, i2, i3: in std_logic_vector(4 downto 0);
           s1, s0: in std_logic;
           q: out std_logic_vector(4 downto 0)
    );
  end component;
  signal auxMux, auxSP: std_logic_vector(4 downto 0);
begin
  Mux: Multiplexador_4E_5B port map(auxSP, inc, dec, "00000", pop, push, auxMux);
    
  ffd_4: ffd port map(clk, lmp, '1', auxMux(4), auxSP(4));
  ffd_3: ffd port map(clk, lmp, '1', auxMux(3), auxSP(3));
  ffd_2: ffd port map(clk, lmp, '1', auxMux(2), auxSP(2));
  ffd_1: ffd port map(clk, lmp, '1', auxMux(1), auxSP(1));
  ffd_0: ffd port map(clk, lmp, '1', auxMux(0), auxSP(0));
  
  sp <= auxSP;
end Structure;



