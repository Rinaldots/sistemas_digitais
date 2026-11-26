LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bin_bcd IS
    PORT (
        b             : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        cen, dez, uni : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END bin_bcd;

ARCHITECTURE CKT OF bin_bcd IS

    COMPONENT soma3 IS
        PORT (
            a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            s : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL E1, E2, E3, E4, E5, E6, E7 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL C1, C2, C3, C4, C5, C6, C7 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    E1 <= '0' & b(7) & b(6) & b(5);
    E2 <= C1(2 DOWNTO 0) & b(4);
    E3 <= C2(2 DOWNTO 0) & b(3);
    E4 <= C3(2 DOWNTO 0) & b(2);
    E5 <= C4(2 DOWNTO 0) & b(1);
    E6 <= '0' & C1(3) & C2(3) & C3(3);
    E7 <= C6(2 DOWNTO 0) & C4(3);

    S1 : soma3 PORT MAP(E1, C1);
    S2 : soma3 PORT MAP(E2, C2);
    S3 : soma3 PORT MAP(E3, C3);
    S4 : soma3 PORT MAP(E4, C4);
    S5 : soma3 PORT MAP(E5, C5);
    S6 : soma3 PORT MAP(E6, C6);
    S7 : soma3 PORT MAP(E7, C7);

    uni <= C5(2 DOWNTO 0) & b(0);
    dez <= C7(2 DOWNTO 0) & C5(3);
    cen <= "00" & C6(3) & C7(3);
END CKT;