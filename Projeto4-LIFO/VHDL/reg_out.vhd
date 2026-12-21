library ieee;
use ieee.std_logic_1164.all;

entity reg_out is
  port (r_data: in std_logic_vector(12 downto 0);
        pop, lmp, clk: in std_logic;
        out_data: out std_logic_vector(12 downto 0)
  );
end reg_out;

architecture Structure of reg_out is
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
  signal auxMuxData, auxOutData: std_logic_vector(12 downto 0);
begin
  Mux: Multiplexador_2E_13B port map(auxOutData, r_data, pop, auxMuxData);
    
  ffd_12: ffd port map(clk, lmp, '1', auxMuxData(12), auxOutData(12));
  ffd_11: ffd port map(clk, lmp, '1', auxMuxData(11), auxOutData(11));
  ffd_10: ffd port map(clk, lmp, '1', auxMuxData(10), auxOutData(10));
  ffd_9: ffd port map(clk, lmp, '1', auxMuxData(9),   auxOutData(9));
  ffd_8: ffd port map(clk, lmp, '1', auxMuxData(8),   auxOutData(8));
  ffd_7: ffd port map(clk, lmp, '1', auxMuxData(7),   auxOutData(7));
  ffd_6: ffd port map(clk, lmp, '1', auxMuxData(6),   auxOutData(6));
  ffd_5: ffd port map(clk, lmp, '1', auxMuxData(5),   auxOutData(5));
  ffd_4: ffd port map(clk, lmp, '1', auxMuxData(4),   auxOutData(4));
  ffd_3: ffd port map(clk, lmp, '1', auxMuxData(3),   auxOutData(3));
  ffd_2: ffd port map(clk, lmp, '1', auxMuxData(2),   auxOutData(2));
  ffd_1: ffd port map(clk, lmp, '1', auxMuxData(1),   auxOutData(1));
  ffd_0: ffd port map(clk, lmp, '1', auxMuxData(0),   auxOutData(0));
  
  out_data <= auxOutData;
end Structure;
