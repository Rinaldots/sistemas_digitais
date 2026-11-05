LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY SECRETARIA_ELETRONICA IS
    PORT (
        CLOCK_27 : IN STD_LOGIC;
        KEY : IN STD_LOGIC_VECTOR(3 DOWNTO 1);
        SW : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        HEX0, HEX1, HEX2, HEX3 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0);
        LEDR : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
        LEDG : OUT STD_LOGIC_VECTOR(0 DOWNTO 0)
    );
END SECRETARIA_ELETRONICA;

ARCHITECTURE CKT OF SECRETARIA_ELETRONICA IS

    COMPONENT ck_div IS
        PORT (
            ck_in : IN STD_LOGIC;
            ck_out : OUT STD_LOGIC);
    END COMPONENT;

    COMPONENT secretaria IS
        PORT (
            ck, rec, play, clr : IN STD_LOGIC;
            w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            n_msg : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
            em, fu, lendo : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT hex_7seg IS
        PORT (
            s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            en : IN STD_LOGIC;
            z : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL CLK1, REC, PLAY, CLR, LENDO : STD_LOGIC;
    SIGNAL R_DATA : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL N_MSG : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    -- os KEYs do DE2 sao ativos em 0
    REC <= NOT KEY(2);
    PLAY <= NOT KEY(1);
    CLR <= NOT KEY(3);

    CK0 : ck_div PORT MAP(CLOCK_27, CLK1);
    SEC : secretaria PORT MAP(CLK1, REC, PLAY, CLR, SW, R_DATA, N_MSG, LEDR(0), LEDR(1), LENDO);

    D0 : hex_7seg PORT MAP(R_DATA(3 DOWNTO 0), LENDO, HEX0);
    D1 : hex_7seg PORT MAP(R_DATA(7 DOWNTO 4), LENDO, HEX1);
    D3 : hex_7seg PORT MAP(N_MSG, LENDO, HEX3);
    HEX2 <= "1111111";

    -- pisca no ritmo do clock (indica quando o pulso de clock acontece)
    LEDG(0) <= CLK1;
END CKT;
