library ieee;
use ieee.std_logic_1164.all;

entity PORTA_XOR is
PORT(
A: in std_logic_vector(7 DOWNTO 0);
B : in std_logic_vector(7 DOWNTO 0);
S : out std_logic_vector(7 DOWNTO 0));
END PORTA_XOR;

ARCHITECTURE ckt OF PORTA_XOR IS

BEGIN
S(7 DOWNTO 0) <= A(7 DOWNTO 0) XOR B(7 DOWNTO 0);

END ckt;
