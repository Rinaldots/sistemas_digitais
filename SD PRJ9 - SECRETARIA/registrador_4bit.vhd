LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY reg_4_bit IS
    PORT (
        ck, clr, ld : IN STD_LOGIC;
        d : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END reg_4_bit;

ARCHITECTURE CKT OF reg_4_bit IS

    COMPONENT MUX2X1 IS
        PORT (
            I0, I1, S : IN STD_LOGIC;
            Z : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL ENTRADA, REALIMENTACAO : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    q <= REALIMENTACAO;

    M0 : MUX2X1 PORT MAP(REALIMENTACAO(0), d(0), ld, ENTRADA(0));
    M1 : MUX2X1 PORT MAP(REALIMENTACAO(1), d(1), ld, ENTRADA(1));
    M2 : MUX2X1 PORT MAP(REALIMENTACAO(2), d(2), ld, ENTRADA(2));
    M3 : MUX2X1 PORT MAP(REALIMENTACAO(3), d(3), ld, ENTRADA(3));

    FF0 : ffd PORT MAP(ck, clr, '1', ENTRADA(0), REALIMENTACAO(0));
    FF1 : ffd PORT MAP(ck, clr, '1', ENTRADA(1), REALIMENTACAO(1));
    FF2 : ffd PORT MAP(ck, clr, '1', ENTRADA(2), REALIMENTACAO(2));
    FF3 : ffd PORT MAP(ck, clr, '1', ENTRADA(3), REALIMENTACAO(3));
END CKT;
