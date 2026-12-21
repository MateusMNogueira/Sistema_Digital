library ieee;
use ieee.std_logic_1164.all;
entity Decrementador_5b is
port(
A_5b: in std_logic_vector(4 downto 0);
B_5b: out std_logic_vector(4 downto 0);
Cout: out std_logic
);
end Decrementador_5b;

architecture ckt of Decrementador_5b is
component somador1bit is
port(
A: in std_logic;
B: in std_logic;
Cin: in std_logic;
Cout: out std_logic;
S: out std_logic
);
end component;

signal C0,C1,C2,C3,C4: std_logic;
signal Carry_in: std_logic:='0';

begin 
U0: somador1bit port map(A=>A_5b(0),B=>'1',Cin=>Carry_in, Cout=>C1,S=>B_5b(0));
U1: somador1bit port map(A=>A_5b(1),B=>'1',Cin=>C1, Cout=>C2,S=>B_5b(1));
U2: somador1bit port map(A=>A_5b(2),B=>'1',Cin=>C2, Cout=>C3,S=>B_5b(2));
U3: somador1bit port map(A=>A_5b(3),B=>'1',Cin=>C3, Cout=>C4,S=>B_5b(3));
U4: somador1bit port map(A=>A_5b(4),B=>'1',Cin=>C4, Cout=>Cout,S=>B_5b(4));
end ckt;


