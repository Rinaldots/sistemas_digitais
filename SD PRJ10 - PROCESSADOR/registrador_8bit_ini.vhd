LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY reg_8_bit_ini IS
    PORT (
        ck, clr, ld : IN STD_LOGIC;
        ini, d      : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        q           : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END reg_8_bit_ini;

ARCHITECTURE CKT OF reg_8_bit_ini IS

    COMPONENT MUX2X1 IS
        PORT (
            I0, I1, S : IN STD_LOGIC;
            Z         : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q               : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL ENTRADA, REALIMENTACAO, SET_I, CLR_I : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    q        <= REALIMENTACAO;

    SET_I(0) <= clr OR NOT ini(0);
    SET_I(1) <= clr OR NOT ini(1);
    SET_I(2) <= clr OR NOT ini(2);
    SET_I(3) <= clr OR NOT ini(3);
    SET_I(4) <= clr OR NOT ini(4);
    SET_I(5) <= clr OR NOT ini(5);
    SET_I(6) <= clr OR NOT ini(6);
    SET_I(7) <= clr OR NOT ini(7);

    CLR_I(0) <= clr OR ini(0);
    CLR_I(1) <= clr OR ini(1);
    CLR_I(2) <= clr OR ini(2);
    CLR_I(3) <= clr OR ini(3);
    CLR_I(4) <= clr OR ini(4);
    CLR_I(5) <= clr OR ini(5);
    CLR_I(6) <= clr OR ini(6);
    CLR_I(7) <= clr OR ini(7);

    M0  : MUX2X1 PORT MAP(REALIMENTACAO(0), d(0), ld, ENTRADA(0));
    M1  : MUX2X1 PORT MAP(REALIMENTACAO(1), d(1), ld, ENTRADA(1));
    M2  : MUX2X1 PORT MAP(REALIMENTACAO(2), d(2), ld, ENTRADA(2));
    M3  : MUX2X1 PORT MAP(REALIMENTACAO(3), d(3), ld, ENTRADA(3));
    M4  : MUX2X1 PORT MAP(REALIMENTACAO(4), d(4), ld, ENTRADA(4));
    M5  : MUX2X1 PORT MAP(REALIMENTACAO(5), d(5), ld, ENTRADA(5));
    M6  : MUX2X1 PORT MAP(REALIMENTACAO(6), d(6), ld, ENTRADA(6));
    M7  : MUX2X1 PORT MAP(REALIMENTACAO(7), d(7), ld, ENTRADA(7));

    FF0 : ffd PORT MAP(ck, CLR_I(0), SET_I(0), ENTRADA(0), REALIMENTACAO(0));
    FF1 : ffd PORT MAP(ck, CLR_I(1), SET_I(1), ENTRADA(1), REALIMENTACAO(1));
    FF2 : ffd PORT MAP(ck, CLR_I(2), SET_I(2), ENTRADA(2), REALIMENTACAO(2));
    FF3 : ffd PORT MAP(ck, CLR_I(3), SET_I(3), ENTRADA(3), REALIMENTACAO(3));
    FF4 : ffd PORT MAP(ck, CLR_I(4), SET_I(4), ENTRADA(4), REALIMENTACAO(4));
    FF5 : ffd PORT MAP(ck, CLR_I(5), SET_I(5), ENTRADA(5), REALIMENTACAO(5));
    FF6 : ffd PORT MAP(ck, CLR_I(6), SET_I(6), ENTRADA(6), REALIMENTACAO(6));
    FF7 : ffd PORT MAP(ck, CLR_I(7), SET_I(7), ENTRADA(7), REALIMENTACAO(7));
END CKT;