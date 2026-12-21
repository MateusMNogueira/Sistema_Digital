library ieee;
use ieee.std_logic_1164.all;

-- Top-level para o kit DE2 (os nomes dos pinos seguem o arquivo de pinos da Terasic)
--
-- KEY(0) : reset (apertado = '0')
-- KEY(1) : clock manual (cada aperto = 1 ciclo), usado quando SW(0) = '0'
-- SW(0)  : '1' = clock automatico lento (ck_div do professor, ~1 Hz com 27 MHz)
--          '0' = clock manual pelo KEY(1)
--
-- LEDG(7..0)  : PC
-- LEDG(8)     : clock da CPU
-- LEDR(15..0) : IR (instrucao atual)
-- LEDR(16)    : ZERO
-- LEDR(17)    : CARRY
entity CPU_DE2 is
  port (
    CLOCK_27 : in  std_logic;
    KEY      : in  std_logic_vector(3 downto 0);
    SW       : in  std_logic_vector(17 downto 0);
    LEDR     : out std_logic_vector(17 downto 0);
    LEDG     : out std_logic_vector(8 downto 0)
  );
end CPU_DE2;

architecture Structure of CPU_DE2 is
  component ck_div
    port (ck_in : in  std_logic;
          ck_out: out std_logic);
  end component;

  component CPU_nucleo
    port (
      ck, rst    : in  std_logic;
      pc_out     : out std_logic_vector(7 downto 0);
      ir_out     : out std_logic_vector(15 downto 0);
      estado_out : out std_logic_vector(4 downto 0);
      ula_out    : out std_logic_vector(7 downto 0);
      dado_banco : out std_logic_vector(7 downto 0);
      carry_out, zero_out : out std_logic
    );
  end component;

  signal ck_lento, ck_manual, ck_cpu : std_logic;
  signal pc_s  : std_logic_vector(7 downto 0);
  signal ir_s  : std_logic_vector(15 downto 0);
  signal c_s, z_s : std_logic;
begin
  DIV: ck_div port map (CLOCK_27, ck_lento);

  ck_manual <= not KEY(1);                       -- botao apertado = borda de subida
  ck_cpu    <= ck_lento when SW(0) = '1' else ck_manual;

  CPU: CPU_nucleo port map (
    ck => ck_cpu, rst => KEY(0),
    pc_out => pc_s, ir_out => ir_s, estado_out => open,
    ula_out => open, dado_banco => open,
    carry_out => c_s, zero_out => z_s);

  LEDG(7 downto 0)  <= pc_s;
  LEDG(8)           <= ck_cpu;
  LEDR(15 downto 0) <= ir_s;
  LEDR(16)          <= z_s;
  LEDR(17)          <= c_s;
end Structure;
