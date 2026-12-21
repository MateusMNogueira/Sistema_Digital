library ieee;
use ieee.std_logic_1164.all;

entity lifo_completa is
  port (w_data: in std_logic_vector(12 downto 0);
        wr, rd, clr_lifo, ck: in std_logic;
        fu, em: out std_logic;
        HEX3, HEX2, HEX1, HEX0: out std_logic_vector(6 downto 0)
  );
end lifo_completa;

architecture Structure of lifo_completa is
  component rtl_lifo is
    port (w_data: in std_logic_vector(12 downto 0);
          wr, rd, clr_lifo, ck: in std_logic;
          fu, em: out std_logic;
          out_data: out std_logic_vector(12 downto 0)
    );
  end component;
  component bin_bcd_13b is
    port (
        A       : in  std_logic_vector(12 downto 0); -- Entrada binaria (r_data[12:0])
        Milhar  : out std_logic_vector(3 downto 0);  -- M3 M2 M1 M0 (HEX3)
        Centena : out std_logic_vector(3 downto 0);  -- C3 C2 C1 C0 (HEX2)
        Dezena  : out std_logic_vector(3 downto 0);  -- D3 D2 D1 D0 (HEX1)
        Unidade : out std_logic_vector(3 downto 0)   -- U3 U2 U1 U0 (HEX0)
    );
  end component;
  component BCD_to_Display_7Seg is 
    port (w,x,y,z: in std_logic;
          a,b,c,d,e,f,g: out std_logic
    );
  end component;
  signal auxOutData: std_logic_vector(12 downto 0);
  signal auxQ3, auxQ2, auxQ1, auxQ0: std_logic_vector(3 downto 0);
  signal auxHEX3,auxHEX2, auxHEX1, auxHEX0: std_logic_vector(6 downto 0);
begin
  RTL: rtl_lifo port map
    (w_data, wr, rd, clr_lifo, ck, fu, em, auxOutData);
  
  BINBCD: bin_bcd_13b port map
    (auxOutData, auxQ3, auxQ2, auxQ1, auxQ0);
    
  Display_HEX3: BCD_to_Display_7Seg port map
    (auxQ3(3),auxQ3(2),auxQ3(1),auxQ3(0), 
     auxHEX3(0), auxHEX3(1), auxHEX3(2), auxHEX3(3), auxHEX3(4), auxHEX3(5), auxHEX3(6));
  Display_HEX2: BCD_to_Display_7Seg port map
    (auxQ2(3),auxQ2(2),auxQ2(1),auxQ2(0), 
     auxHEX2(0), auxHEX2(1), auxHEX2(2), auxHEX2(3), auxHEX2(4), auxHEX2(5), auxHEX2(6));
  Display_HEX1: BCD_to_Display_7Seg port map
    (auxQ1(3),auxQ1(2),auxQ1(1),auxQ1(0), 
     auxHEX1(0), auxHEX1(1), auxHEX1(2), auxHEX1(3), auxHEX1(4), auxHEX1(5), auxHEX1(6));
  Display_HEX0: BCD_to_Display_7Seg port map
    (auxQ0(3),auxQ0(2),auxQ0(1),auxQ0(0), 
     auxHEX0(0), auxHEX0(1), auxHEX0(2), auxHEX0(3), auxHEX0(4), auxHEX0(5), auxHEX0(6));
  
  HEX3 <= not auxHEX3;
  HEX2 <= not auxHEX2;
  HEX1 <= not auxHEX1;
  HEX0 <= not auxHEX0;
end Structure;
  
  
  
  