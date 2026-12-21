library ieee;
use ieee.std_logic_1164.all;

-- Banco de registradores 16 x 8 bits
--   Escrita: na borda de clock, se RW_wr = '1', Reg[RW_addr] <= r_data
--   Leitura: combinacional, Rp = Reg[RP_addr] ; Rq = Reg[RQ_addr]
--   clr = '0' -> zera os 16 registradores imediatamente (assincrono)
entity Banco_Registradores is
  port ( ck, clr, RW_wr: in std_logic;
         RW_addr, RP_addr, RQ_addr: in std_logic_vector(3 downto 0);
         r_data: in std_logic_vector(7 downto 0);
         Rp, Rq: out std_logic_vector(7 downto 0)
  );
end Banco_Registradores;

architecture Structure of Banco_Registradores is
  component Decodificador_4E_16S
    port ( a: in std_logic_vector(3 downto 0);
           en: in std_logic;
           s: out std_logic_vector(15 downto 0)
    );
  end component;

  component Registrador_8B
    port ( ck, clr, en: in std_logic;
           d: in std_logic_vector(7 downto 0);
           q: out std_logic_vector(7 downto 0)
    );
  end component;

  component Multiplexador_16E_8B
    port (E15, E14, E13, E12, E11, E10, E9, E8, E7, E6, E5, E4, E3, E2, E1, E0: in std_logic_vector(7 downto 0);
          k: in std_logic_vector(3 downto 0);
          s: out std_logic_vector(7 downto 0)
    );
  end component;

  signal R0, R1, R2, R3, R4, R5, R6, R7,
         R8, R9, R10, R11, R12, R13, R14, R15: std_logic_vector(7 downto 0);
  signal en: std_logic_vector(15 downto 0);

begin
  -- Decodificador de escrita: habilita apenas o registrador enderecado quando RW_wr = '1'
  Decod_Escrita: Decodificador_4E_16S port map (RW_addr, RW_wr, en);

  Reg_0:  Registrador_8B port map (ck, clr, en(0),  r_data, R0);
  Reg_1:  Registrador_8B port map (ck, clr, en(1),  r_data, R1);
  Reg_2:  Registrador_8B port map (ck, clr, en(2),  r_data, R2);
  Reg_3:  Registrador_8B port map (ck, clr, en(3),  r_data, R3);
  Reg_4:  Registrador_8B port map (ck, clr, en(4),  r_data, R4);
  Reg_5:  Registrador_8B port map (ck, clr, en(5),  r_data, R5);
  Reg_6:  Registrador_8B port map (ck, clr, en(6),  r_data, R6);
  Reg_7:  Registrador_8B port map (ck, clr, en(7),  r_data, R7);
  Reg_8:  Registrador_8B port map (ck, clr, en(8),  r_data, R8);
  Reg_9:  Registrador_8B port map (ck, clr, en(9),  r_data, R9);
  Reg_10: Registrador_8B port map (ck, clr, en(10), r_data, R10);
  Reg_11: Registrador_8B port map (ck, clr, en(11), r_data, R11);
  Reg_12: Registrador_8B port map (ck, clr, en(12), r_data, R12);
  Reg_13: Registrador_8B port map (ck, clr, en(13), r_data, R13);
  Reg_14: Registrador_8B port map (ck, clr, en(14), r_data, R14);
  Reg_15: Registrador_8B port map (ck, clr, en(15), r_data, R15);

  MUX_Rp: Multiplexador_16E_8B port map (R15, R14, R13, R12, R11, R10, R9, R8,
                                         R7,  R6,  R5,  R4,  R3,  R2,  R1, R0,
                                         RP_addr, Rp);

  MUX_Rq: Multiplexador_16E_8B port map (R15, R14, R13, R12, R11, R10, R9, R8,
                                         R7,  R6,  R5,  R4,  R3,  R2,  R1, R0,
                                         RQ_addr, Rq);
end Structure;