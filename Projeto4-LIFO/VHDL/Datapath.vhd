library ieee;
use ieee.std_logic_1164.all;

entity Datapath is
  port (w_data: in std_logic_vector(12 downto 0);
        push, pop, lmp, clk: in std_logic;
        out_data: out std_logic_vector(12 downto 0);
        fu, em: out std_logic
  );
end Datapath;

architecture Hybrid of Datapath is
  component reg_cont
    port (inc, dec: in std_logic_vector(4 downto 0);
          pop, push, lmp, clk: in std_logic;
          sp: out std_logic_vector(4 downto 0)
    );
  end component;
  component Incrementador_5b
    port(
    A_5b: in std_logic_vector(4 downto 0);
    B_5b: out std_logic_vector(4 downto 0);
    Cout: out std_logic
    );
  end component;
  component Decrementador_5b
    port(
    A_5b: in std_logic_vector(4 downto 0);
    B_5b: out std_logic_vector(4 downto 0);
    Cout: out std_logic
    );
  end component;
  component Decodificador_4E_16O
    port (s3, s2, s1, s0: in std_logic;
          en: out std_logic_vector(15 downto 0)
    );
  end component;
  component banco_reg
    port (w_data: in std_logic_vector(12 downto 0);
	  en: in std_logic_vector(15 downto 0);
          push, lmp, clk: in std_logic;
	  Q15, Q14, Q13, Q12, Q11, Q10, Q9,
	  Q8, Q7, Q6, Q5, Q4, Q3, Q2,
	  Q1, Q0: out std_logic_vector(12 downto 0)
    );
  end component;
  component Multiplexador_16E_13B
    port (
    E15, E14, E13, E12, E11, E10, E9, E8, 
    E7,  E6,  E5,  E4,  E3,  E2,  E1, E0: in std_logic_vector(12 downto 0);
    k: in std_logic_vector(3 downto 0);
    s: out std_logic_vector(12 downto 0)
    );
  end component;
  component reg_out
    port (r_data: in std_logic_vector(12 downto 0);
          pop, lmp, clk: in std_logic;
          out_data: out std_logic_vector(12 downto 0)
    );
  end component;
  signal auxInc, auxDec, auxSP: std_logic_vector(4 downto 0);
  signal auxEn: std_logic_vector(15 downto 0);
  signal auxQ15, auxQ14, auxQ13, auxQ12, auxQ11, auxQ10,
         auxQ9, auxQ8, auxQ7, auxQ6, auxQ5, auxQ4, auxQ3, auxQ2,
         auxQ1, auxQ0: std_logic_vector(12 downto 0);
  signal auxKeyMux: std_logic_vector(3 downto 0);
  signal r_data, rout_data: std_logic_vector(12 downto 0);
begin
  Contador: reg_cont port map(auxInc, auxDec, pop, push, lmp, clk, auxSP);
  
  Incre: Incrementador_5b port map(auxSP, auxInc, open);
  Decre: Decrementador_5b port map(auxSP, auxDec, open);
  
  DeMux: Decodificador_4E_16O port map(auxSP(3), auxSP(2), auxSP(1), auxSP(0), auxEn);
  Banco: banco_reg port map(w_data, auxEn, push, lmp, clk, auxQ15, auxQ14, 
           auxQ13, auxQ12, auxQ11, auxQ10, auxQ9, auxQ8, auxQ7, 
           auxQ6, auxQ5, auxQ4, auxQ3, auxQ2, auxQ1, auxQ0);

  auxKeyMux <= auxDec(3 downto 0);
  Mux16E13B: Multiplexador_16E_13B port map(auxQ15, auxQ14, auxQ13, auxQ12, auxQ11, 
               auxQ10, auxQ9, auxQ8, auxQ7, auxQ6, auxQ5, auxQ4, auxQ3, 
               auxQ2, auxQ1, auxQ0, auxKeyMux, r_data);
  
  RegOut: reg_out port map(r_data, pop, lmp, clk, rout_data);
out_data <= rout_data;
  fu <= auxSP(4);
  em <= not(auxSP(4) or auxSP(3) or auxSP(2) or auxSP(1) or auxSP(0));
end Hybrid;
