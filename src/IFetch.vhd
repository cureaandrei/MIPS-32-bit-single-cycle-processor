
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity IFetch is
    Port (
        clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        en : in STD_LOGIC;
        BranchAddress : in STD_LOGIC_VECTOR(31 downto 0);
        JumpAddress : in STD_LOGIC_VECTOR(31 downto 0);
        Jump : in STD_LOGIC;
        PCSrc : in STD_LOGIC;
        Instruction : out STD_LOGIC_VECTOR(31 downto 0);
        PCp4 : out STD_LOGIC_VECTOR(31 downto 0)
    );
end IFetch;

architecture Behavioral of IFetch is

type tROM is array (0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
signal ROM : tROM := (
--program care calculeaza suma numerelor din a[n] shiftate la dreapta cu 2 ;ozitii
    B"001000_00000_01001_0000000000000000", -- 0 : 2009_0000 : addi $t1, $zero, 0       ; $t1 (sum) = 0
    B"001000_00000_01011_0000000000000000", -- 1 : 200B_0000 : addi $t3, $zero, 0       ; $t3 (i) = 0

    B"000100_01011_01000_0000000000000111", -- 2 : 1168_0007 : beq $t3, $t0, Exit       ; dac? i == n, se sare la Exit si se iese

    B"000000_01011_00000_01100_00000_100000", -- 3 : 0160_6020 : add $t4, $t3, $zero     ; $t4 = i
    B"000000_01100_01010_01100_00000_100000", -- 4 : 018A_6020 : add $t4, $t4, $t2       ; $t4 = $t4 + adresa de baza

    B"100011_01100_01101_0000000000000000", -- 5 : 8DAD_0000 : lw $t5, 0($t4)           ; $t5 = a[i]
    B"000000_00000_01101_01101_00010_000010", -- 6 : 000D_6A02 : srl $t5, $t5, 2         ; $t5 = $t5 >> 2
    B"000000_01001_01101_01001_00000_100000", -- 7 : 012D_4820 : add $t1, $t1, $t5       ; sum += $t5

    B"001000_01011_01011_0000000000000001", -- 8 : 216B_0001 : addi $t3, $t3, 1         ; i++
    B"000010_00000000000000000000000010",   -- 9 : 0800_0002 : j 2                     ; salt inapoi la beq

    B"000000_00000_00000_00000_00000_000000", -- 10 : 0000_0000 : nop                   ; Exit

    others => X"11111111" -- neutilizat
);


signal PC : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
signal PCAux, NextAddr, AuxSgn : STD_LOGIC_VECTOR(31 downto 0);

begin
    process(clk, rst)
    begin
        if rst = '1' then
            PC <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                PC <= NextAddr;
            end if;
        end if;
    end process;

    Instruction <= ROM(conv_integer(PC(6 downto 2)));

    PCAux <= PC + 4;
    PCp4 <= PCAux;

    AuxSgn <= BranchAddress when PCSrc = '1' else PCAux;  
    
    NextAddr <= JumpAddress when Jump = '1' else AuxSgn;

end Behavioral;
