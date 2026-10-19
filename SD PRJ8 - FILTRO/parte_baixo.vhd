LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY parte_baixo IS
    PORT (
        ck, clr_r, ld_r : IN STD_LOGIC;
        ld_c : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
        y, c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        m0, m1, m2 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END parte_baixo;

ARCHITECTURE CKT OF parte_baixo IS

    COMPONENT bloco_r_c IS
        PORT (
            ck, clr_r, ld_r, ld_c : IN STD_LOGIC;
            d_y, d_c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
            q_mult : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL Y0, Y1, Y2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    RC0 : bloco_r_c PORT MAP(ck, clr_r, ld_r, ld_c(0), y, c, Y0, m0);
    RC1 : bloco_r_c PORT MAP(ck, clr_r, ld_r, ld_c(1), Y0, c, Y1, m1);
    RC2 : bloco_r_c PORT MAP(ck, clr_r, ld_r, ld_c(2), Y1, c, Y2, m2);
END CKT;
