library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity ram256_16b is
  port (
    clk   : in  std_logic;
    we    : in  std_logic;
    raddr : in  std_logic_vector( 7 downto 0);
    waddr : in  std_logic_vector( 7 downto 0);    
    datai : in  std_logic_vector(15 downto 0);
    datao : out std_logic_vector(15 downto 0)
  );
end ram256_16b;

architecture ckt of ram256_16b is

   type memoria_ram is array (0 to 255) of std_logic_vector (15 downto 0);
   signal RAM : memoria_ram := (
        0      => "0001000100110000", -- LDR R1, [0x30] : 0001 | 0001 | 00110000
        1      => "0001001000110001", -- LDR R2, [0x31] : 0001 | 0010 | 00110001
        2      => "0001011000110010", -- LDR R6, [0x32] : 0001 | 0110 | 00110010
        3      => "0001001100110011", -- LDR R3, [0x33] : 0001 | 0011 | 00110011
        4      => "0011000001000110", -- MOV R4, R6     : 0011 | 0000 | 0100 | 0110
        5      => "0011000001010110", -- MOV R5, R6     : 0011 | 0000 | 0101 | 0110
        6      => "1010000000100110", -- CMP R0, R2, R6 : 1010 | 0000 | 0010 | 0110
        7      => "1101000000001110", -- JC 0x0E        : 1101 | 0000 | 00001110
        8      => "0100011101000001", -- ADD R7, R4, R1 : 0100 | 0111 | 0100 | 0001
        9      => "1100000000001011", -- JNC 0x0B       : 1100 | 0000 | 00001011
        10     => "0100010101010011", -- ADD R5, R5, R3 : 0100 | 0101 | 0101 | 0011
        11     => "0011000001000111", -- MOV R4, R7     : 0011 | 0000 | 0100 | 0111
        12     => "0101001000100011", -- SUB R2, R2, R3 : 0101 | 0010 | 0010 | 0011
        13     => "1011000000000110", -- JMP 0x06       : 1011 | 0000 | 00000110
        14     => "0010010100110100", -- STR [0x34], R5 : 0010 | 0101 | 00110100
        15     => "0010010000110101", -- STR [0x35], R4 : 0010 | 0100 | 00110101
        16     => "0000000000000000", -- HLT            : 0000 | 0000 | 0000 | 0000
        48     => "0000000000011001", -- 0x30: multiplicando = 25
        49     => "0000000000010100", -- 0x31: multiplicador = 20
        50     => "0000000000000000", -- 0x32: constante 0
        51     => "0000000000000001", -- 0x33: constante 1
        others => "0000000000000000");
begin

    process (clk) begin
        if rising_edge(clk) then
            if we = '1' then
                RAM(conv_integer(waddr))<=datai;
            end if;
            datao <= RAM(conv_integer(raddr));
        end if;
    end process;

end ckt;
