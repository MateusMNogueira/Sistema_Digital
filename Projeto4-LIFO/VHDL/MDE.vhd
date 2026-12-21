--
-- Unidade de Controle - Circuito LIFO (Problema 04)
-- Baseado no template mde_moore2p do Prof. Samaherni M. D. (ELE3515 - UFRN)
--

library ieee;
use ieee.std_logic_1164.all;

entity unidade_controle is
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
end unidade_controle;

architecture logica of unidade_controle is
   type state_type is (clear, idle, status, write_st, read_st);                           
   signal y_present, y_next : state_type;

begin
   process (clr_lifo, wr, rd, fu, em, y_present)
   begin
      case y_present is
         
         when clear =>
            if clr_lifo = '0' then 
               y_next <= clear;
            else                   
               y_next <= idle; 
            end if;

         when idle =>
            if clr_lifo = '0' then 
               y_next <= clear;
            elsif (wr = '1' or rd = '1') then 
               y_next <= status;
            else                   
               y_next <= idle; 
            end if;

         when status =>
            if (wr = '1' and fu = '0') then 
               y_next <= write_st;
            elsif (wr = '0' and rd = '1' and em = '0') then 
               y_next <= read_st;
            else                   
               y_next <= idle; 
            end if;

         when write_st =>
            y_next <= idle;

         when read_st =>
            y_next <= idle;

      end case;
   end process;

   process (clock)
   begin
      if (clock'event and clock = '1') then
         y_present <= y_next;
      end if;
   end process;
   lmp  <= '0' when y_present = clear    else '1';
   push <= '1' when y_present = write_st else '0';
   pop  <= '1' when y_present = read_st  else '0';

end logica;