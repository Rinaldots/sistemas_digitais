LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY MUX2X8 IS
    PORT (
        I0, I1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        S      : IN STD_LOGIC;
        Z      : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END MUX2X8;

ARCHITECTURE CKT OF MUX2X8 IS

    COMPONENT MUX2X1 IS
        PORT (
            I0, I1, S : IN STD_LOGIC;
            Z         : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    U0 : MUX2X1 PORT MAP(I0(0), I1(0), S, Z(0));
    U1 : MUX2X1 PORT MAP(I0(1), I1(1), S, Z(1));
    U2 : MUX2X1 PORT MAP(I0(2), I1(2), S, Z(2));
    U3 : MUX2X1 PORT MAP(I0(3), I1(3), S, Z(3));
    U4 : MUX2X1 PORT MAP(I0(4), I1(4), S, Z(4));
    U5 : MUX2X1 PORT MAP(I0(5), I1(5), S, Z(5));
    U6 : MUX2X1 PORT MAP(I0(6), I1(6), S, Z(6));
    U7 : MUX2X1 PORT MAP(I0(7), I1(7), S, Z(7));
END CKT;