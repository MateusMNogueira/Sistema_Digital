library ieee;
use ieee.std_logic_1164.all;

entity somador1bit is
port(
A_1bit,B_1bit,Carry_in: in std_logic;
S_1bit,Carry_out: out std_logic
);
end somador1bit;

architecture ckt of somador1bit is
begin
S_1bit <= A_1bit xor B_1bit xor Carry_in;
Carry_out <= (A_1bit and B_1bit) or (B_1bit and Carry_in) or (A_1bit and Carry_in);
end ckt;
