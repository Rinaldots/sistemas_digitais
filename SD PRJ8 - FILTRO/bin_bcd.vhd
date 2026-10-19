LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bin_bcd IS
    PORT (
        bin : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
        milhar, centena, dezena, unidade : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END bin_bcd;

ARCHITECTURE CKT OF bin_bcd IS

    COMPONENT add_3 IS
        PORT (
            a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            s : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL O3, O4, O5, O6, O7, O8, O9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL XO3, XO4, XO5, XO6, XO7, XO8, XO9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL T6, T7, T8, T9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL XT6, XT7, XT8, XT9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL H9, XH9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    O3 <= '0' & bin(9 DOWNTO 7);
    U3 : add_3 PORT MAP(O3, XO3);

    O4 <= XO3(2 DOWNTO 0) & bin(6);
    U4 : add_3 PORT MAP(O4, XO4);

    O5 <= XO4(2 DOWNTO 0) & bin(5);
    U5 : add_3 PORT MAP(O5, XO5);

    O6 <= XO5(2 DOWNTO 0) & bin(4);
    T6 <= '0' & XO3(3) & XO4(3) & XO5(3);
    U6 : add_3 PORT MAP(O6, XO6);
    D6 : add_3 PORT MAP(T6, XT6);

    O7 <= XO6(2 DOWNTO 0) & bin(3);
    T7 <= XT6(2 DOWNTO 0) & XO6(3);
    U7 : add_3 PORT MAP(O7, XO7);
    D7 : add_3 PORT MAP(T7, XT7);

    O8 <= XO7(2 DOWNTO 0) & bin(2);
    T8 <= XT7(2 DOWNTO 0) & XO7(3);
    U8 : add_3 PORT MAP(O8, XO8);
    D8 : add_3 PORT MAP(T8, XT8);

    O9 <= XO8(2 DOWNTO 0) & bin(1);
    T9 <= XT8(2 DOWNTO 0) & XO8(3);
    H9 <= '0' & XT6(3) & XT7(3) & XT8(3);
    U9 : add_3 PORT MAP(O9, XO9);
    D9 : add_3 PORT MAP(T9, XT9);
    C9 : add_3 PORT MAP(H9, XH9);

    unidade <= XO9(2 DOWNTO 0) & bin(0);
    dezena <= XT9(2 DOWNTO 0) & XO9(3);
    centena <= XH9(2 DOWNTO 0) & XT9(3);
    milhar <= "000" & XH9(3);
END CKT;
