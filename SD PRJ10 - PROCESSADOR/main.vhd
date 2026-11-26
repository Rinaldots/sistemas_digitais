LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY CPU_USO_GERAL IS
    PORT (
        CLOCK_27                                       : IN STD_LOGIC;
        KEY                                            : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        SW                                             : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
        LEDR                                           : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
        LEDG                                           : OUT STD_LOGIC_VECTOR(8 DOWNTO 8)
    );
END CPU_USO_GERAL;

ARCHITECTURE CKT OF CPU_USO_GERAL IS

    COMPONENT ck_div IS
        PORT (
            ck_in  : IN STD_LOGIC;
            ck_out : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT processador IS
        PORT (
            ck, clr  : IN STD_LOGIC;
            sw       : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            pc, dado : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            instr    : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT bin_bcd IS
        PORT (
            b             : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            cen, dez, uni : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT hex_7seg IS
        PORT (
            s  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            en : IN STD_LOGIC;
            z  : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL CLK1, RST     : STD_LOGIC;
    SIGNAL PC, DADO      : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL INSTR         : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL CEN, DEZ, UNI : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    RST <= NOT KEY(0);

    CK0 : ck_div PORT MAP(CLOCK_27, CLK1);
    CPU : processador PORT MAP(CLK1, RST, SW, PC, DADO, INSTR);
    BCD : bin_bcd PORT MAP(DADO, CEN, DEZ, UNI);

    D0  : hex_7seg PORT MAP(UNI, '1', HEX0);
    D1  : hex_7seg PORT MAP(DEZ, '1', HEX1);
    D2  : hex_7seg PORT MAP(CEN, '1', HEX2);
    D6  : hex_7seg PORT MAP(PC(3 DOWNTO 0), '1', HEX6);
    D7  : hex_7seg PORT MAP(PC(7 DOWNTO 4), '1', HEX7);
    HEX3    <= "1111111";
    HEX4    <= "1111111";
    HEX5    <= "1111111";

    LEDR    <= INSTR;
    LEDG(8) <= CLK1;
END CKT;