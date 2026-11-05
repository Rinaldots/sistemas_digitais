LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY MUX16X4 IS
    PORT (
        I0, I1, I2, I3, I4, I5, I6, I7,
        I8, I9, I10, I11, I12, I13, I14, I15 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        Z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END MUX16X4;

ARCHITECTURE CKT OF MUX16X4 IS

    COMPONENT MUX16X1 IS
        PORT (
            I0, I1, I2, I3, I4, I5, I6, I7, I8, I9, I10, I11, I12, I13, I14, I15 : IN STD_LOGIC;
            S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            Z : OUT STD_LOGIC
        );
    END COMPONENT;

BEGIN
    U0 : MUX16X1 PORT MAP(I0(0), I1(0), I2(0), I3(0), I4(0), I5(0), I6(0), I7(0), I8(0), I9(0), I10(0), I11(0), I12(0), I13(0), I14(0), I15(0), S, Z(0));
    U1 : MUX16X1 PORT MAP(I0(1), I1(1), I2(1), I3(1), I4(1), I5(1), I6(1), I7(1), I8(1), I9(1), I10(1), I11(1), I12(1), I13(1), I14(1), I15(1), S, Z(1));
    U2 : MUX16X1 PORT MAP(I0(2), I1(2), I2(2), I3(2), I4(2), I5(2), I6(2), I7(2), I8(2), I9(2), I10(2), I11(2), I12(2), I13(2), I14(2), I15(2), S, Z(2));
    U3 : MUX16X1 PORT MAP(I0(3), I1(3), I2(3), I3(3), I4(3), I5(3), I6(3), I7(3), I8(3), I9(3), I10(3), I11(3), I12(3), I13(3), I14(3), I15(3), S, Z(3));
END CKT;
