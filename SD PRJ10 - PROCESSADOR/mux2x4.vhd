LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY MUX2X4 IS
    PORT (
        I0, I1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        S      : IN STD_LOGIC;
        Z      : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END MUX2X4;

ARCHITECTURE CKT OF MUX2X4 IS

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
END CKT;