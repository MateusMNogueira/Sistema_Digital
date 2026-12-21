library ieee;
use ieee.std_logic_1164.all;

entity PORTA_AND is
port(
A : in STD_LOGIC_VECTOR(7 DOWNTO 0);
B : in STD_LOGIC_VECTOR(7 DOWNTO 0);
S : out STD_LOGIC_VECTOR(7 DOWNTO 0));
end PORTA_AND;

architecture ckt OF PORTA_AND IS

BEGIN
S(0) <= A(0) AND B(0);
S(1) <= A(1) AND B(1);
S(2) <= A(2) AND B(2);
S(3) <= A(3) AND B(3);
S(4) <= A(4) AND B(4);
S(5) <= A(5) AND B(5);
S(6) <= A(6) AND B(6);
S(7) <= A(7) AND B(7);

end ckt;
