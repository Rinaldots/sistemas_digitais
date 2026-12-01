LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY memoria_dados IS
    PORT (
        ck, clr, rd, wr : IN STD_LOGIC;
        addr, addr_sw   : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        w_data          : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data, r_sw    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END memoria_dados;

ARCHITECTURE CKT OF memoria_dados IS

    COMPONENT decod_4x16 IS
        PORT (
            S  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            en : IN STD_LOGIC;
            Z  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT mem_16x8_ini IS
        PORT (
            ck, clr, we   : IN STD_LOGIC;
            addr, addr_sw : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            D0, D1, D2, D3, D4, D5, D6, D7,
            D8, D9, D10, D11, D12, D13, D14, D15 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            w_data        : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data, r_sw  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT MUX16X8 IS
        PORT (
            I0, I1, I2, I3, I4, I5, I6, I7,
            I8, I9, I10, I11, I12, I13, I14, I15 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            S                                    : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            Z                                    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL D0, D1, D2, D3, D4, D5, D6, D7,
    D8, D9, D10, D11, D12, D13, D14, D15, ZERO : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL WE_B    : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL MEM_OUT : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL M0, M1, M2, M3, M4, M5, M6, M7,
    M8, M9, M10, M11, M12, M13, M14, M15 : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL S0, S1, S2, S3, S4, S5, S6, S7,
    S8, S9, S10, S11, S12, S13, S14, S15 : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    D0  <= "00001100";
    D1  <= "00011110";
    D2  <= "00000000";
    D3  <= "00000000";
    D4  <= "00000000";
    D5  <= "00000000";
    D6  <= "00000000";
    D7  <= "00000000";
    D8  <= "00000000";
    D9  <= "00000000";
    D10 <= "00000000";
    D11 <= "00000000";
    D12 <= "00000000";
    D13 <= "00000000";
    D14 <= "00000000";
    D15 <= "00000000";
    ZERO <= "00000000";

    DEC : decod_4x16 PORT MAP(addr(7 DOWNTO 4), wr, WE_B);

    B0  : mem_16x8_ini PORT MAP(ck, clr, WE_B(0), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0),
        D0, D1, D2, D3, D4, D5, D6, D7,
        D8, D9, D10, D11, D12, D13, D14, D15, w_data, M0, S0);
    B1  : mem_16x8_ini PORT MAP(ck, clr, WE_B(1), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M1, S1);
    B2  : mem_16x8_ini PORT MAP(ck, clr, WE_B(2), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M2, S2);
    B3  : mem_16x8_ini PORT MAP(ck, clr, WE_B(3), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M3, S3);
    B4  : mem_16x8_ini PORT MAP(ck, clr, WE_B(4), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M4, S4);
    B5  : mem_16x8_ini PORT MAP(ck, clr, WE_B(5), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M5, S5);
    B6  : mem_16x8_ini PORT MAP(ck, clr, WE_B(6), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M6, S6);
    B7  : mem_16x8_ini PORT MAP(ck, clr, WE_B(7), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M7, S7);
    B8  : mem_16x8_ini PORT MAP(ck, clr, WE_B(8), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M8, S8);
    B9  : mem_16x8_ini PORT MAP(ck, clr, WE_B(9), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M9, S9);
    B10 : mem_16x8_ini PORT MAP(ck, clr, WE_B(10), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M10, S10);
    B11 : mem_16x8_ini PORT MAP(ck, clr, WE_B(11), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M11, S11);
    B12 : mem_16x8_ini PORT MAP(ck, clr, WE_B(12), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M12, S12);
    B13 : mem_16x8_ini PORT MAP(ck, clr, WE_B(13), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M13, S13);
    B14 : mem_16x8_ini PORT MAP(ck, clr, WE_B(14), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M14, S14);
    B15 : mem_16x8_ini PORT MAP(ck, clr, WE_B(15), addr(3 DOWNTO 0), addr_sw(3 DOWNTO 0), ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, ZERO, w_data, M15, S15);

    MX0 : MUX16X8 PORT MAP(M0, M1, M2, M3, M4, M5, M6, M7, M8, M9, M10, M11, M12, M13, M14, M15, addr(7 DOWNTO 4), MEM_OUT);
    MX1 : MUX16X8 PORT MAP(S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, S13, S14, S15, addr_sw(7 DOWNTO 4), r_sw);

    r_data(0) <= MEM_OUT(0) AND rd;
    r_data(1) <= MEM_OUT(1) AND rd;
    r_data(2) <= MEM_OUT(2) AND rd;
    r_data(3) <= MEM_OUT(3) AND rd;
    r_data(4) <= MEM_OUT(4) AND rd;
    r_data(5) <= MEM_OUT(5) AND rd;
    r_data(6) <= MEM_OUT(6) AND rd;
    r_data(7) <= MEM_OUT(7) AND rd;
END CKT;