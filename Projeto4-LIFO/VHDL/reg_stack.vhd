library ieee;
use ieee.std_logic_1164.all;

entity reg_stack is
  port (w_data: in std_logic_vector(12 downto 0);
        en, push, lmp, clk: in std_logic;
        Q: out std_logic_vector(12 downto 0)
  );
end reg_stack;

architecture Hybrid of reg_stack is
  component ffd
    port (ck, clr, set, d : in  std_logic;
          q : out std_logic);
  end component;
  
  component Multiplexador_2E_13B
    port ( i0, i1: in std_logic_vector(12 downto 0);
           key: in std_logic;
           s: out std_logic_vector(12 downto 0)
    );
  end component;
  signal auxMuxData, auxQ: std_logic_vector(12 downto 0);
  signal auxMuxKey: std_logic;
begin
  auxMuxKey <= en and push;
  Mux: Multiplexador_2E_13B port map(auxQ, w_data, auxMuxKey, auxMuxData);
    
  ffd_12: ffd port map(clk, lmp, '1', auxMuxData(12), auxQ(12));
  ffd_11: ffd port map(clk, lmp, '1', auxMuxData(11), auxQ(11));
  ffd_10: ffd port map(clk, lmp, '1', auxMuxData(10), auxQ(10));
  ffd_9: ffd port map(clk, lmp, '1', auxMuxData(9), auxQ(9));
  ffd_8: ffd port map(clk, lmp, '1', auxMuxData(8), auxQ(8));
  ffd_7: ffd port map(clk, lmp, '1', auxMuxData(7), auxQ(7));
  ffd_6: ffd port map(clk, lmp, '1', auxMuxData(6), auxQ(6));
  ffd_5: ffd port map(clk, lmp, '1', auxMuxData(5), auxQ(5));
  ffd_4: ffd port map(clk, lmp, '1', auxMuxData(4), auxQ(4));
  ffd_3: ffd port map(clk, lmp, '1', auxMuxData(3), auxQ(3));
  ffd_2: ffd port map(clk, lmp, '1', auxMuxData(2), auxQ(2));
  ffd_1: ffd port map(clk, lmp, '1', auxMuxData(1), auxQ(1));
  ffd_0: ffd port map(clk, lmp, '1', auxMuxData(0), auxQ(0));
  
  Q <= auxQ;
end Hybrid;

