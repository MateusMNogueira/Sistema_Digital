library ieee;
use ieee.std_logic_1164.all;

entity Incrementador8b is
port(
A_inc: in std_logic_vector(7 downto 0);
Carry_outinc: out std_logic;
S_inc: out std_logic_vector(7 downto 0)
);
end Incrementador8b;

architecture ckt of Incrementador8b is
component somador1bit is
port(
A_1bit,B_1bit,Carry_in: in std_logic;
S_1bit,Carry_out: out std_logic
);
end component;

signal Carry: std_logic_vector(6 downto 0);
signal Carry_inc: std_logic :='1'; --Fornece Carry inicial para o incremento

begin 
U0: somador1bit port map(A_inc(0),'0',Carry_inc,S_inc(0),Carry(0));
U1: somador1bit port map(A_inc(1),'0',Carry(0),S_inc(1),Carry(1));
U2: somador1bit port map(A_inc(2),'0',Carry(1),S_inc(2),Carry(2));
U3: somador1bit port map(A_inc(3),'0',Carry(2),S_inc(3),Carry(3));
U4: somador1bit port map(A_inc(4),'0',Carry(3),S_inc(4),Carry(4));
U5: somador1bit port map(A_inc(5),'0',Carry(4),S_inc(5),Carry(5));
U6: somador1bit port map(A_inc(6),'0',Carry(5),S_inc(6),Carry(6));
U7: somador1bit port map(A_inc(7),'0',Carry(6),S_inc(7),Carry_outinc);
end ckt;



