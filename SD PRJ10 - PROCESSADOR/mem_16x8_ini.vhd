LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mem_16x8_ini IS
    PORT (
        ck, clr, we   : IN STD_LOGIC;
        addr, addr_sw : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        w_data        : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data, r_sw  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END mem_16x8_ini;

ARCHITECTURE CKT OF mem_16x8_ini IS

    COMPONENT decod_4x16 IS
        PORT (
            S  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            en : IN STD_LOGIC;
            Z  : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_8_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d           : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            q           : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_8_bit_ini IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            ini, d      : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            q           : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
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

    SIGNAL LD     : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL D0, D1 : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7,
    Q8, Q9, Q10, Q11, Q12, Q13, Q14, Q15 : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    D0 <= "00001100";
    D1 <= "00011110";

    DEC : decod_4x16 PORT MAP(addr, we, LD);

    R0  : reg_8_bit_ini PORT MAP(ck, clr, LD(0), D0, w_data, Q0);
    R1  : reg_8_bit_ini PORT MAP(ck, clr, LD(1), D1, w_data, Q1);
    R2  : reg_8_bit PORT MAP(ck, clr, LD(2), w_data, Q2);
    R3  : reg_8_bit PORT MAP(ck, clr, LD(3), w_data, Q3);
    R4  : reg_8_bit PORT MAP(ck, clr, LD(4), w_data, Q4);
    R5  : reg_8_bit PORT MAP(ck, clr, LD(5), w_data, Q5);
    R6  : reg_8_bit PORT MAP(ck, clr, LD(6), w_data, Q6);
    R7  : reg_8_bit PORT MAP(ck, clr, LD(7), w_data, Q7);
    R8  : reg_8_bit PORT MAP(ck, clr, LD(8), w_data, Q8);
    R9  : reg_8_bit PORT MAP(ck, clr, LD(9), w_data, Q9);
    R10 : reg_8_bit PORT MAP(ck, clr, LD(10), w_data, Q10);
    R11 : reg_8_bit PORT MAP(ck, clr, LD(11), w_data, Q11);
    R12 : reg_8_bit PORT MAP(ck, clr, LD(12), w_data, Q12);
    R13 : reg_8_bit PORT MAP(ck, clr, LD(13), w_data, Q13);
    R14 : reg_8_bit PORT MAP(ck, clr, LD(14), w_data, Q14);
    R15 : reg_8_bit PORT MAP(ck, clr, LD(15), w_data, Q15);

    MR  : MUX16X8 PORT MAP(Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9, Q10, Q11, Q12, Q13, Q14, Q15, addr, r_data);
    MS  : MUX16X8 PORT MAP(Q0, Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9, Q10, Q11, Q12, Q13, Q14, Q15, addr_sw, r_sw);
END CKT;