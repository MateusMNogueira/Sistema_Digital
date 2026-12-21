library ieee;
use ieee.std_logic_1164.all;

entity Decrementador8b is
port(
A_dec: in std_logic_vector(7 downto 0);
S_dec: out std_logic_vector(7 downto 0);
Carry_outdec: out std_logic
);
end Decrementador8b;

architecture ckt of Decrementador8b is
component somador1bit is
port(
A_1bit,B_1bit,Carry_in: in std_logic;
S_1bit,Carry_out: out std_logic
);
end component;

signal Carry: std_logic_vector(6 downto 0);
signal Carry_dec: std_logic:= '0';

begin
U0: somador1bit port map(A_dec(0),'1',Carry_dec,S_dec(0),Carry(0));
U1: somador1bit port map(A_dec(1),'1',Carry(0),S_dec(1),Carry(1));
U2: somador1bit port map(A_dec(2),'1',Carry(1),S_dec(2),Carry(2));
U3: somador1bit port map(A_dec(3),'1',Carry(2),S_dec(3),Carry(3));
U4: somador1bit port map(A_dec(4),'1',Carry(3),S_dec(4),Carry(4));
U5: somador1bit port map(A_dec(5),'1',Carry(4),S_dec(5),Carry(5));
U6: somador1bit port map(A_dec(6),'1',Carry(5),S_dec(6),Carry(6));
U7: somador1bit port map(A_dec(7),'1',Carry(6),S_dec(7),Carry_outdec);
end ckt;
