library ieee;
use ieee.std_logic_1164.all;

entity banco_reg is
  port (w_data: in std_logic_vector(12 downto 0);
	en: in std_logic_vector(15 downto 0);
        push, lmp, clk: in std_logic;
	Q15, Q14, Q13, Q12, Q11, Q10, Q9,
	Q8, Q7, Q6, Q5, Q4, Q3, Q2,
	Q1, Q0: out std_logic_vector(12 downto 0)
  );
end banco_reg;

architecture Structure of banco_reg is
  component reg_stack
    port (w_data: in std_logic_vector(12 downto 0);
          en, push, lmp, clk: in std_logic;
          Q: out std_logic_vector(12 downto 0)
    );
  end component;
begin
  R15: reg_stack port map(w_data, en(15), push, lmp, clk, Q15);
  R14: reg_stack port map(w_data, en(14), push, lmp, clk, Q14);
  R13: reg_stack port map(w_data, en(13), push, lmp, clk, Q13);
  R12: reg_stack port map(w_data, en(12), push, lmp, clk, Q12);
  R11: reg_stack port map(w_data, en(11), push, lmp, clk, Q11);
  R10: reg_stack port map(w_data, en(10), push, lmp, clk, Q10);
  R9: reg_stack port map(w_data, en(9), push, lmp, clk, Q9);
  R8: reg_stack port map(w_data, en(8), push, lmp, clk, Q8);
  R7: reg_stack port map(w_data, en(7), push, lmp, clk, Q7);
  R6: reg_stack port map(w_data, en(6), push, lmp, clk, Q6);
  R5: reg_stack port map(w_data, en(5), push, lmp, clk, Q5);
  R4: reg_stack port map(w_data, en(4), push, lmp, clk, Q4);
  R3: reg_stack port map(w_data, en(3), push, lmp, clk, Q3);
  R2: reg_stack port map(w_data, en(2), push, lmp, clk, Q2);
  R1: reg_stack port map(w_data, en(1), push, lmp, clk, Q1);
  R0: reg_stack port map(w_data, en(0), push, lmp, clk, Q0);
end Structure;