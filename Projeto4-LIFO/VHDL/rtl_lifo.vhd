library ieee;
use ieee.std_logic_1164.all;

entity rtl_lifo is
  port (w_data: in std_logic_vector(12 downto 0);
        wr, rd, clr_lifo, ck: in std_logic;
        fu, em: out std_logic;
        out_data: out std_logic_vector(12 downto 0)
  );
end rtl_lifo;

architecture Structure of rtl_lifo is
  component unidade_controle
    port (
       clock    : in  std_logic;
        clr_lifo : in  std_logic; -- Ativo em nivel baixo ('0')
        wr       : in  std_logic; -- Pedido de escrita
        rd       : in  std_logic; -- Pedido de leitura
        fu       : in  std_logic; -- Pilha cheia (sp = 16)
        em       : in  std_logic; -- Pilha vazia (sp = 0)
        lmp      : out std_logic; -- Limpa o bloco operacional
        push     : out std_logic; -- Guarda um dado e soma 1 em sp
        pop      : out std_logic  -- Retira um dado e subtrai 1 de sp
    );
  end component;
  component Datapath
    port (w_data: in std_logic_vector(12 downto 0);
          push, pop, lmp, clk: in std_logic;
          out_data: out std_logic_vector(12 downto 0);
          fu, em: out std_logic
    );
  end component;
  signal auxFu, auxEm, auxPush, auxPop, auxLmp: std_logic;
begin
  MDE: unidade_controle port map
           (ck,clr_lifo, wr, rd, auxFu, auxEm, auxLmp, auxPush, auxPop);
  Dataway: Datapath port map
           (w_data, auxPush, auxPop, auxLmp, ck, out_data, auxFu, auxEm);

fu<=auxFU;
em<= auxEm;
end Structure;
        
