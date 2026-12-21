library ieee;
use ieee.std_logic_1164.all;

entity Somador_8bits is
port(
A_8bits,B_8bits: in std_logic_vector(7 downto 0);
Carry8_in: in std_logic;
S8_bits: out std_logic_vector(7 downto 0);
Carry8_out: out std_logic
);
end Somador_8bits;

architecture ckt of Somador_8bits is
component somador1bit
port(
A_1bit,B_1bit,Carry_in: in std_logic;
S_1bit, Carry_out: out std_logic
);
end component;

signal Carry: std_logic_vector(6 downto 0);
begin
U0: somador1bit port map(A_8bits(0),B_8bits(0),Carry8_in,S8_bits(0),Carry(0));
U1: somador1bit port map(A_8bits(1),B_8bits(1),Carry(0),S8_bits(1),Carry(1));
U2: somador1bit port map(A_8bits(2),B_8bits(2),Carry(1),S8_bits(2),Carry(2));
U3: somador1bit port map(A_8bits(3),B_8bits(3),Carry(2),S8_bits(3),Carry(3));
U4: somador1bit port map(A_8bits(4),B_8bits(4),Carry(3),S8_bits(4),Carry(4));
U5: somador1bit port map(A_8bits(5),B_8bits(5),Carry(4),S8_bits(5),Carry(5));
U6: somador1bit port map(A_8bits(6),B_8bits(6),Carry(5),S8_bits(6),Carry(6));
U7: somador1bit port map(A_8bits(7),B_8bits(7),Carry(6),S8_bits(7),Carry8_out);
end ckt;
