library ieee;
use ieee.std_logic_1164.all;

-- Nucleo da CPU (Problema 05): liga controle, PC, IR, memorias, banco, ULA e MUX.
-- Usado pelo top-level da DE2 (CPU_DE2) e, depois, pelos testbenches.
--
-- ck  : clock da CPU
-- rst : reset assincrono, ativo em '0' (zera PC, IR, banco e leva o controle a BUSCA)
--
-- As duas RAMs (ram256_16b do professor) recebem o clock INVERTIDO (ck_n):
-- elas leem/escrevem na borda de DESCIDA, no meio do ciclo, e o IR e o banco
-- gravam o dado lido na borda de SUBIDA seguinte. Assim cada instrucao continua
-- com 3 ciclos (BUSCA, DECODE, EXECUCAO).
entity CPU_nucleo is
  port (
    ck, rst    : in  std_logic;
    pc_out     : out std_logic_vector(7 downto 0);
    ir_out     : out std_logic_vector(15 downto 0);
    estado_out : out std_logic_vector(4 downto 0);
    ula_out    : out std_logic_vector(7 downto 0);
    dado_banco : out std_logic_vector(7 downto 0);   -- valor que entra no banco (r_data)
    carry_out, zero_out : out std_logic
  );
end CPU_nucleo;

architecture Structure of CPU_nucleo is

  component bloco_controle
    port (
      ck, rst              : in  std_logic;
      alu_carry, alu_zero  : in  std_logic;
      opcode               : in  std_logic_vector(3 downto 0);
      data                 : in  std_logic_vector(11 downto 0);
      clr                  : out std_logic;
      IR_en, PC_w, S_pc    : out std_logic;
      RW_wr, S0, S1, D_wr  : out std_logic;
      Value, D_addr        : out std_logic_vector(7 downto 0);
      RW_addr, RP_addr,
      RQ_addr              : out std_logic_vector(3 downto 0);
      S_ula                : out std_logic_vector(3 downto 0);
      estado_out           : out std_logic_vector(4 downto 0)
    );
  end component;

  component PC
    port ( ck, clr, PC_w, S_pc: in std_logic;
           Value: in std_logic_vector(7 downto 0);
           Q: out std_logic_vector(7 downto 0));
  end component;

  component IR
    port ( ck, clr, IR_en: in std_logic;
           I_data: in std_logic_vector(15 downto 0);
           OPCODE: out std_logic_vector(3 downto 0);
           DATA: out std_logic_vector(11 downto 0));
  end component;

  component ram256_16b
    port ( clk   : in  std_logic;
           we    : in  std_logic;
           raddr : in  std_logic_vector( 7 downto 0);
           waddr : in  std_logic_vector( 7 downto 0);
           datai : in  std_logic_vector(15 downto 0);
           datao : out std_logic_vector(15 downto 0));
  end component;
  
  component ram256_8b
    port (
      clk   : in  std_logic;
      we    : in  std_logic;
      raddr : in  std_logic_vector( 7 downto 0);
      waddr : in  std_logic_vector( 7 downto 0);    
      datai : in  std_logic_vector(7 downto 0);
      datao : out std_logic_vector(7 downto 0)
    );
  end component;

  component Banco_Registradores
    port ( ck, clr, RW_wr: in std_logic;
           RW_addr, RP_addr, RQ_addr: in std_logic_vector(3 downto 0);
           r_data: in std_logic_vector(7 downto 0);
           Rp, Rq: out std_logic_vector(7 downto 0));
  end component;

  component ULA_CPU
    port (A, B: in std_logic_vector(7 downto 0);
          Key: in std_logic_vector(3 downto 0);
          C, Z: out std_logic;
          S: out std_logic_vector(7 downto 0));
  end component;

  component Multiplexador_2E_8B
    port ( i0, i1: in std_logic_vector(7 downto 0);
           sh: in std_logic;
           s: out std_logic_vector(7 downto 0));
  end component;

  signal ck_n : std_logic;

  -- Controle
  signal IR_en, PC_w, S_pc, RW_wr, S0, S1, D_wr, clr_int : std_logic;
  signal Value, D_addr : std_logic_vector(7 downto 0);
  signal RW_addr, RP_addr, RQ_addr, S_ula : std_logic_vector(3 downto 0);

  -- Caminho de instrucao
  signal pc_q : std_logic_vector(7 downto 0);
  signal auxOpcode: std_logic_vector(3 downto 0);
  signal auxData: std_logic_vector(11 downto 0);
  signal i_data : std_logic_vector(15 downto 0);

  -- Caminho de dados
  signal Rp, Rq, ula_s, aux_mux_s1, r_data : std_logic_vector(7 downto 0);
  signal ula_c, ula_z : std_logic;
  signal d_out8 : std_logic_vector(7 downto 0);

begin
  ck_n <= not ck;

  -- Memoria de instrucao (RAM do professor, so leitura na pratica: we = '0')
  MEM_INSTR: ram256_16b port map (
    clk => ck_n, we => '0', raddr => pc_q, waddr => "00000000",
    datai => "0000000000000000", datao => i_data);

  U_PC: PC port map (ck, clr_int, PC_w, S_pc, Value, pc_q);

  U_IR: IR port map (ck, clr_int, IR_en, i_data, auxOpcode, auxData);

  U_CTRL: bloco_controle port map (
    ck, rst, ula_c, ula_z, auxOpcode, auxData, clr_int,
    IR_en, PC_w, S_pc, RW_wr, S0, S1, D_wr,
    Value, D_addr, RW_addr, RP_addr, RQ_addr, S_ula, estado_out);

  U_BANCO: Banco_Registradores port map (
    ck, clr_int, RW_wr, RW_addr, RP_addr, RQ_addr, r_data, Rp, Rq);

  U_ULA: ULA_CPU port map (Rp, Rq, S_ula, ula_c, ula_z, ula_s);

  -- MUX S1: '0' = saida da ULA ; '1' = Rq (MOV)
  MUX_S1: Multiplexador_2E_8B port map (ula_s, Rq, S1, aux_mux_s1);

  -- Memoria de dados: mesma RAM de 16 bits do professor, usando so os 8 bits de baixo
  MEM_DADOS: ram256_8b port map (
    clk => ck_n, we => D_wr, raddr => D_addr, waddr => D_addr,
    datai => Rp, datao => d_out8);

  -- MUX S0: '0' = saida do MUX S1 ; '1' = dado da memoria (LDR)
  MUX_S0: Multiplexador_2E_8B port map (aux_mux_s1, d_out8, S0, r_data);

  -- Saidas de depuracao
  pc_out     <= pc_q;
  ir_out     <= auxOpcode & auxData;
  ula_out    <= ula_s;
  dado_banco <= r_data;
  carry_out  <= ula_c;
  zero_out   <= ula_z;
end Structure;
