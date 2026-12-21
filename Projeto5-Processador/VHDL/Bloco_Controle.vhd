library ieee;
use ieee.std_logic_1164.all;

-- Bloco de controle da CPU (Problema 05) - estilo de 2 processos (MDE)
--
-- Cada instrucao: BUSCA -> DECODE -> EXECUCAO (3 ciclos).
-- Saltos condicionais verdadeiros passam por JMP (4 ciclos), como no slide.
--
-- Decisao do grupo: flags SEM registrador. Para isso, RP_addr, RQ_addr e S_ula
-- ficam guardados em registradores internos e so mudam no DECODE das
-- instrucoes que precisam deles. Assim a ULA continua calculando a ultima
-- operacao enquanto os saltos leem ZERO e CARRY.
--
-- rst: assincrono, ativo em '0' (mesmo botao que zera PC, IR e banco).


entity bloco_controle is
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
    estado_out           : out std_logic_vector(4 downto 0)    -- para depuracao (LEDs)(saber o estado)
  );
end bloco_controle;

architecture logica of bloco_controle is

  type state_type is (INIT, BUSC, DECO, HALT, DLDR, DSTR, DMOV,
                      DADD, DSUB, DAND, DOR, DNOT, DXOR, DCMP,
                      DJMP, DJNC, DJC, DJNZ, DJZ);
  signal y_present, y_next : state_type;

  -- Campos da instrucao
  signal campoA, campoB, campoC : std_logic_vector(3 downto 0);

  -- Registradores internos (mantem o valor entre instrucoes)
  signal rp_reg, rq_reg, op_reg : std_logic_vector(3 downto 0);
  signal rp_ld, rq_ld, op_ld    : std_logic;
  signal rp_sel                 : std_logic;  -- '0' = campo B (ULA), '1' = campo A (STR)
  signal rw_sel                 : std_logic;  -- '0' = campo A, '1' = campo B (MOV)

begin
  campoA <= data(11 downto 8);
  campoB <= data(7 downto 4);
  campoC <= data(3 downto 0);

  -- Endereco de salto e de memoria: sempre os 8 bits de baixo da instrucao
  Value  <= data(7 downto 0);
  D_addr <= data(7 downto 0);

  ----------------------------------------------------------------------------
  -- Processo combinacional: proximo estado e saidas
  ----------------------------------------------------------------------------
  process (y_present, opcode, alu_zero, alu_carry)
  begin
    -- Valores padrao (nada e gravado)
    IR_en  <= '0';  PC_w  <= '0';  S_pc  <= '0';
    RW_wr  <= '0';  S0    <= '0';  S1    <= '0';  D_wr <= '0';
    rp_ld  <= '0';  rq_ld <= '0';  op_ld <= '0';
    rp_sel <= '0';  rw_sel <= '0'; clr   <= '1';
    y_next <= BUSC;

    case y_present is
      when INIT =>
        clr    <= '0';
        y_next <= BUSC; 

      when BUSC =>                      -- IR <= MemI[PC] ; PC <= PC + 1
        IR_en  <= '1';
        PC_w   <= '1';
        S_pc   <= '0';
        y_next <= DECO;

      when DECO =>                      -- le o opcode e carrega os registradores internos
        case opcode is
          when "0000" => y_next <= HALT;
          when "0001" => y_next <= DLDR;
          when "0010" => y_next <= DSTR; rp_sel <= '1'; rp_ld <= '1';              
          when "0011" => y_next <= DMOV; rq_ld <= '1';                              
          when "0100" => y_next <= DADD; rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "0101" => y_next <= DSUB; rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "0110" => y_next <= DAND; rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "0111" => y_next <= DOR;  rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "1000" => y_next <= DNOT;               rq_ld <= '1'; op_ld <= '1';
          when "1001" => y_next <= DXOR; rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "1010" => y_next <= DCMP; rp_ld <= '1'; rq_ld <= '1'; op_ld <= '1';
          when "1011" => y_next <= DJMP;
          when "1100" => y_next <= DJNC;
          when "1101" => y_next <= DJC;
          when "1110" => y_next <= DJNZ;
          when "1111" => y_next <= DJZ;
          when others => y_next <= BUSC;
        end case;

      when HALT =>                      -- PC nao e gravado: CPU parada
        y_next <= HALT;

      when DLDR =>                      -- Reg[A] <= MemD[addr]
        RW_wr  <= '1';
        S0     <= '1';
        y_next <= BUSC;

      when DSTR =>                      -- MemD[addr] <= Reg[A] (Rp)
        D_wr   <= '1';
        y_next <= BUSC;

      when DMOV =>                      -- Reg[B] <= Reg[C] (Rq)
        rw_sel <= '1';
        RW_wr  <= '1';
        S1     <= '1';
        y_next <= BUSC;

      when DADD | DSUB | DAND | DOR | DNOT | DXOR | DCMP =>   -- Reg[A] <= resultado da ULA
        RW_wr  <= '1';
        y_next <= BUSC;

      when DJMP =>                      -- PC <= value
        PC_w   <= '1';
        S_pc   <= '1';
        y_next <= BUSC;

      when DJNC =>
        if alu_carry = '0' then y_next <= DJMP; else y_next <= BUSC; end if;

      when DJC =>
        if alu_carry = '1' then y_next <= DJMP; else y_next <= BUSC; end if;

      when DJNZ =>
        if alu_zero = '0' then y_next <= DJMP; else y_next <= BUSC; end if;

      when DJZ =>
        if alu_zero = '1' then y_next <= DJMP; else y_next <= BUSC; end if;

    end case;
  end process;

  -- Endereco de escrita: campo A, ou campo B no MOV
  RW_addr <= campoB when rw_sel = '1' else campoA;

  ----------------------------------------------------------------------------
  -- Processo sequencial: estado e registradores internos
  ----------------------------------------------------------------------------
  process (ck, rst)
  begin
    if rst = '0' then
      y_present <= BUSC;
      rp_reg <= "0000";
      rq_reg <= "0000";
      op_reg <= "0000";
    elsif (ck'event and ck = '1') then
      y_present <= y_next;
      if rp_ld = '1' then
        if rp_sel = '1' then rp_reg <= campoA; else rp_reg <= campoB; end if;
      end if;
      if rq_ld = '1' then rq_reg <= campoC; end if;
      if op_ld = '1' then op_reg <= opcode; end if;   -- Key da ULA = opcode
    end if;
  end process;

  RP_addr <= rp_reg;
  RQ_addr <= rq_reg;
  S_ula   <= op_reg;

  -- Codigo do estado para depuracao
  with y_present select estado_out <=
    "10000" when INIT,
    "00000" when BUSC,  "00001" when DECO,  "00010" when HALT,
    "10001" when DLDR,  "10010" when DSTR,  "10011" when DMOV,
    "10100" when DADD,  "10101" when DSUB,  "10110" when DAND,
    "10111" when DOR,   "11000" when DNOT,  "11001" when DXOR,
    "11010" when DCMP,  "11011" when DJMP,  "11100" when DJNC,
    "11101" when DJC,   "11110" when DJNZ,  "11111" when DJZ;
end logica;
