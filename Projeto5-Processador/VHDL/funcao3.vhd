library ieee;
use ieee.std_logic_1164.all;

entity Mult_8b is
port(
A_mult,B_mult: in std_logic_vector(7 downto 0);
S_mult: out std_logic_vector(7 downto 0);
Carry_outmult: out std_logic
);
end Mult_8b;

architecture ckt of Mult_8b is
component adder_16b
port(
    A_addr,B_addr: in std_logic_vector(15 downto 0);
    Carry_out_addr: out std_logic;
    S_addr: out std_logic_vector(15 downto 0)
);
end component;

component and_64b
port(  
    a, b : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    s0, s1, s2, s3, s4, s5, s6, s7 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0));
end component;

  SIGNAL t0, t1, t2, t3, t4, t5, t6 : STD_LOGIC_VECTOR(15 DOWNTO 0);
  SIGNAL temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7 : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN

  A0 : and_64b PORT MAP(
    a(7 DOWNTO 0) => A_mult(7 DOWNTO 0),
    b(7 DOWNTO 0) => B_mult(7 DOWNTO 0),
    s0(7 DOWNTO 0) => temp0(7 DOWNTO 0),
    s1(7 DOWNTO 0) => temp1(7 DOWNTO 0),
    s2(7 DOWNTO 0) => temp2(7 DOWNTO 0),
    s3(7 DOWNTO 0) => temp3(7 DOWNTO 0),
    s4(7 DOWNTO 0) => temp4(7 DOWNTO 0),
    s5(7 DOWNTO 0) => temp5(7 DOWNTO 0),
    s6(7 DOWNTO 0) => temp6(7 DOWNTO 0),
    s7(7 DOWNTO 0) => temp7(7 DOWNTO 0)
  );

  U0 : adder_16b PORT MAP(
    A_addr(7 DOWNTO 0) => temp0(7 DOWNTO 0),
    A_addr(15 DOWNTO 8) => (OTHERS => '0'),
    B_addr(0) => '0',
    B_addr(8 DOWNTO 1) => temp1(7 DOWNTO 0),
    B_addr(15 DOWNTO 9) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t0(15 DOWNTO 0)
  );
  U1 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t0(15 DOWNTO 0),
    B_addr(1 DOWNTO 0) => (OTHERS => '0'),
    B_addr(9 DOWNTO 2) => temp2(7 DOWNTO 0),
    B_addr(15 DOWNTO 10) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t1(15 DOWNTO 0)
  );
  U2 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t1(15 DOWNTO 0),
    B_addr(2 DOWNTO 0) => (OTHERS => '0'),
    B_addr(10 DOWNTO 3) => temp3(7 DOWNTO 0),
    B_addr(15 DOWNTO 11) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t2(15 DOWNTO 0)
  );
  U3 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t2(15 DOWNTO 0),
    B_addr(3 DOWNTO 0) => (OTHERS => '0'),
    B_addr(11 DOWNTO 4) => temp4(7 DOWNTO 0),
    B_addr(15 DOWNTO 12) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t3(15 DOWNTO 0)
  );
  U4 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t3(15 DOWNTO 0),
    B_addr(4 DOWNTO 0) => (OTHERS => '0'),
    B_addr(12 DOWNTO 5) => temp5(7 DOWNTO 0),
    B_addr(15 DOWNTO 13) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t4(15 DOWNTO 0)
  );
  U5 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t4(15 DOWNTO 0),
    B_addr(5 DOWNTO 0) => (OTHERS => '0'),
    B_addr(13 DOWNTO 6) => temp6(7 DOWNTO 0),
    B_addr(15 DOWNTO 14) => (OTHERS => '0'),
    S_addr(15 DOWNTO 0) => t5(15 DOWNTO 0)
  );
  U6 : adder_16b PORT MAP(
    A_addr(15 DOWNTO 0) => t5(15 DOWNTO 0),
    B_addr(6 DOWNTO 0) => (OTHERS => '0'),
    B_addr(14 DOWNTO 7) => temp7(7 DOWNTO 0),
    B_addr(15) => '0',
    S_addr(15 DOWNTO 0) => t6(15 DOWNTO 0)
  );

  S_mult <= t6(7 DOWNTO 0);
  Carry_outmult <= '0';

END ckt;
