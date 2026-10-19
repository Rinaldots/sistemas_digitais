LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY fir IS
    PORT (
        ck, clr_r, ld_r, en_cod, ld_out : IN STD_LOGIC;
        s_cod : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        y, c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        F : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
    );
END fir;

ARCHITECTURE CKT OF fir IS

    COMPONENT decod_2x4 IS
        PORT (
            S : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            en : IN STD_LOGIC;
            Z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT parte_baixo IS
        PORT (
            ck, clr_r, ld_r : IN STD_LOGIC;
            ld_c : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
            y, c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            m0, m1, m2 : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT adder_10bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_10_bit IS
        PORT (
            ck, ld : IN STD_LOGIC;
            d : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
            q : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL LD_C : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL M0, M1, M2 : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL P0, P1, P2, SOMA0, SOMA1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
    SIGNAL C0, C1 : STD_LOGIC;
BEGIN
    P0 <= "00" & M0;
    P1 <= "00" & M1;
    P2 <= "00" & M2;

    COD : decod_2x4 PORT MAP(s_cod, en_cod, LD_C);
    PB : parte_baixo PORT MAP(ck, clr_r, ld_r, LD_C(2 DOWNTO 0), y, c, M0, M1, M2);
    AD0 : adder_10bit PORT MAP(P1, P0, C0, SOMA0);
    AD1 : adder_10bit PORT MAP(P2, SOMA0, C1, SOMA1);
    REG : reg_10_bit PORT MAP(ck, ld_out, SOMA1, F);
END CKT;
