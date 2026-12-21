library ieee;
use ieee.std_logic_1164.all;

-- Instruction Register (16 bits)
--   IR_en = '1' -> carrega I_data (saida da memoria de instrucao) ; '0' -> mantem
--   clr = '0' -> zera imediatamente (assincrono)
entity IR is
  port ( ck, clr, IR_en: in std_logic;
         I_data: in std_logic_vector(15 downto 0);
         OPCODE: out std_logic_vector(3 downto 0);
         DATA: out std_logic_vector(11 downto 0)
  );
end IR;

architecture Structure of IR is
  component Registrador_8B
    port ( ck, clr, en: in std_logic;
           d: in std_logic_vector(7 downto 0);
           q: out std_logic_vector(7 downto 0)
    );
  end component;
  signal auxQ: std_logic_vector(15 downto 0);
begin
  Reg_Alto:  Registrador_8B port map (ck, clr, IR_en, I_data(15 downto 8), auxQ(15 downto 8));
  Reg_Baixo: Registrador_8B port map (ck, clr, IR_en, I_data(7 downto 0),  auxQ(7 downto 0));

  OPCODE <= auxQ(15 downto 12);
  DATA   <= auxQ(11 downto 0);
end Structure;
