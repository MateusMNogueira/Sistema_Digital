library ieee;
use ieee.std_logic_1164.all;

entity PORTA_OR is
port (
A : in std_logic_vector(7 downto 0);
B : in std_logic_vector(7 downto 0);
S : out std_logic_vector(7 DOWNTO 0));
end PORTA_OR;

architecture ckt of PORTA_OR is

BEGIN

S(7 DOWNTO 0) <= A(7 DOWNTO 0) OR B(7 DOWNTO 0);
end ckt;
