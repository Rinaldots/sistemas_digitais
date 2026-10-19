LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY FILTRO IS
    PORT (
        ck : IN STD_LOGIC;
        clr_r, ld_r, en_cod, ld_out : IN STD_LOGIC;
        s_cod : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        y, c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        HEX0, HEX1, HEX2, HEX3 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END FILTRO;

ARCHITECTURE CKT OF FILTRO IS

    COMPONENT ck_div IS
        PORT (
            ck_in : IN STD_LOGIC;
            ck_out : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT fir IS
        PORT (
            ck, clr_r, ld_r, en_cod, ld_out : IN STD_LOGIC;
            s_cod : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            y, c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            F : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT bin_bcd IS
        PORT (
            bin : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
            milhar, centena, dezena, unidade : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT bcd_7seg IS
        PORT (
            s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            z : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL CLK1 : STD_LOGIC;
    SIGNAL F : STD_LOGIC_VECTOR(9 DOWNTO 0);
    SIGNAL MIL, CEN, DEZ, UNI : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    CK0 : ck_div PORT MAP(ck, CLK1);
    FIR0 : fir PORT MAP(CLK1, clr_r, ld_r, en_cod, ld_out, s_cod, y, c, F);
    BCD0 : bin_bcd PORT MAP(F, MIL, CEN, DEZ, UNI);
    D0 : bcd_7seg PORT MAP(UNI, HEX0);
    D1 : bcd_7seg PORT MAP(DEZ, HEX1);
    D2 : bcd_7seg PORT MAP(CEN, HEX2);
    D3 : bcd_7seg PORT MAP(MIL, HEX3);
END CKT;
