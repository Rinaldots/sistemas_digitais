LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY memoria_256x8 IS
    PORT (
        ck, we : IN STD_LOGIC;
        addr : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END memoria_256x8;

ARCHITECTURE CKT OF memoria_256x8 IS

    COMPONENT decod_4x16 IS
        PORT (
            S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            en : IN STD_LOGIC;
            Z : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT banco_16x8 IS
        PORT (
            ck, we : IN STD_LOGIC;
            addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT MUX16X8 IS
        PORT (
            I0, I1, I2, I3, I4, I5, I6, I7,
            I8, I9, I10, I11, I12, I13, I14, I15 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            Z : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL WE_MSG : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL M0, M1, M2, M3, M4, M5, M6, M7,
           M8, M9, M10, M11, M12, M13, M14, M15 : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    DEC : decod_4x16 PORT MAP(addr(7 DOWNTO 4), we, WE_MSG);

    B0 : banco_16x8 PORT MAP(ck, WE_MSG(0), addr(3 DOWNTO 0), w_data, M0);
    B1 : banco_16x8 PORT MAP(ck, WE_MSG(1), addr(3 DOWNTO 0), w_data, M1);
    B2 : banco_16x8 PORT MAP(ck, WE_MSG(2), addr(3 DOWNTO 0), w_data, M2);
    B3 : banco_16x8 PORT MAP(ck, WE_MSG(3), addr(3 DOWNTO 0), w_data, M3);
    B4 : banco_16x8 PORT MAP(ck, WE_MSG(4), addr(3 DOWNTO 0), w_data, M4);
    B5 : banco_16x8 PORT MAP(ck, WE_MSG(5), addr(3 DOWNTO 0), w_data, M5);
    B6 : banco_16x8 PORT MAP(ck, WE_MSG(6), addr(3 DOWNTO 0), w_data, M6);
    B7 : banco_16x8 PORT MAP(ck, WE_MSG(7), addr(3 DOWNTO 0), w_data, M7);
    B8 : banco_16x8 PORT MAP(ck, WE_MSG(8), addr(3 DOWNTO 0), w_data, M8);
    B9 : banco_16x8 PORT MAP(ck, WE_MSG(9), addr(3 DOWNTO 0), w_data, M9);
    B10 : banco_16x8 PORT MAP(ck, WE_MSG(10), addr(3 DOWNTO 0), w_data, M10);
    B11 : banco_16x8 PORT MAP(ck, WE_MSG(11), addr(3 DOWNTO 0), w_data, M11);
    B12 : banco_16x8 PORT MAP(ck, WE_MSG(12), addr(3 DOWNTO 0), w_data, M12);
    B13 : banco_16x8 PORT MAP(ck, WE_MSG(13), addr(3 DOWNTO 0), w_data, M13);
    B14 : banco_16x8 PORT MAP(ck, WE_MSG(14), addr(3 DOWNTO 0), w_data, M14);
    B15 : banco_16x8 PORT MAP(ck, WE_MSG(15), addr(3 DOWNTO 0), w_data, M15);

    MX : MUX16X8 PORT MAP(M0, M1, M2, M3, M4, M5, M6, M7, M8, M9, M10, M11, M12, M13, M14, M15, addr(7 DOWNTO 4), r_data);
END CKT;
