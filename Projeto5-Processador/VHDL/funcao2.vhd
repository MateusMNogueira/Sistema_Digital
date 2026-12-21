library ieee;
use ieee.std_logic_1164.all;

entity Subtrator8bits is
port(
A_sub, B_sub : in std_logic_vector (7 downto 0);
Carrysub_out: out std_logic;
S_sub: out std_logic_vector (7 downto 0)
);
end Subtrator8bits;

architecture ckt of Subtrator8bits is
component somador1bit
port(
A_1bit,B_1bit,Carry_in: in std_logic;
S_1bit,Carry_out: out std_logic
);
end component;

signal Carry: std_logic_vector(6 downto 0);
signal Carrysub_in: std_logic :='1'; --Carry inicial para a sub
signal BN: std_logic_vector(7 downto 0);-- Sinal p/ armazenar os bits invertidos de B

begin
BN<= not B_sub; --Inverte os bits p/ a sub

U0: somador1bit port map(A_1bit=>A_sub(0),B_1bit=>BN(0),Carry_in=>Carrysub_in,S_1bit=>S_sub(0),Carry_out=>Carry(0));
U1: somador1bit port map(A_1bit=>A_sub(1),B_1bit=>BN(1),Carry_in=>Carry(0),S_1bit=>S_sub(1),Carry_out=>Carry(1));
U2: somador1bit port map(A_1bit=>A_sub(2),B_1bit=>BN(2),Carry_in=>Carry(1),S_1bit=>S_sub(2),Carry_out=>Carry(2));
U3: somador1bit port map(A_1bit=>A_sub(3),B_1bit=>BN(3),Carry_in=>Carry(2),S_1bit=>S_sub(3),Carry_out=>Carry(3));
U4: somador1bit port map(A_1bit=>A_sub(4),B_1bit=>BN(4),Carry_in=>Carry(3),S_1bit=>S_sub(4),Carry_out=>Carry(4));
U5: somador1bit port map(A_1bit=>A_sub(5),B_1bit=>BN(5),Carry_in=>Carry(4),S_1bit=>S_sub(5),Carry_out=>Carry(5));
U6: somador1bit port map(A_1bit=>A_sub(6),B_1bit=>BN(6),Carry_in=>Carry(5),S_1bit=>S_sub(6),Carry_out=>Carry(6));
U7: somador1bit port map(A_1bit=>A_sub(7),B_1bit=>BN(7),Carry_in=>Carry(6),S_1bit=>S_sub(7),Carry_out=>Carrysub_out);
end ckt;
