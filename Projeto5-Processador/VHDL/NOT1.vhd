library ieee;
use ieee.std_logic_1164.all;

entity NOT_1 is
  port (A : in std_logic;
        S : out std_logic
  );
end NOT_1;

architecture Behaviour of NOT_1 is
begin
  S <= not A;
end Behaviour;
