LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY memoria_instrucao IS
    PORT (
        addr  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        instr : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END memoria_instrucao;

ARCHITECTURE CKT OF memoria_instrucao IS

    COMPONENT MUX16X8 IS
        PORT (
            I0, I1, I2, I3, I4, I5, I6, I7,
            I8, I9, I10, I11, I12, I13, I14, I15 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            S                                    : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            Z                                    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL P0, P1, P2, P3, P4, P5, P6, P7,
    P8, P9, P10, P11, P12, P13, P14, P15 : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL ZERO, ALTO, BAIXO  : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL FORA               : STD_LOGIC;
BEGIN
    P0   <= "0000" & "0001" & "0000" & "0000";
    P1   <= "0000" & "0010" & "0000" & "0001";
    P2   <= "0010" & "0011" & "0001" & "0010";
    P3   <= "0001" & "0011" & "0000" & "0010";
    P4   <= "0011" & "0000" & "0000" & "0000";
    P5   <= "0000" & "0000" & "0000" & "0000";
    P6   <= "0000" & "0000" & "0000" & "0000";
    P7  <= "0000" & "0000" & "0000" & "0000";
    P8  <= "0000" & "0000" & "0000" & "0000";
    P9  <= "0000" & "0000" & "0000" & "0000";
    P10 <= "0000" & "0000" & "0000" & "0000";
    P11 <= "0000" & "0000" & "0000" & "0000";
    P12 <= "0000" & "0000" & "0000" & "0000";
    P13 <= "0000" & "0000" & "0000" & "0000";
    P14 <= "0000" & "0000" & "0000" & "0000";
    P15 <= "0000" & "0000" & "0000" & "0000";  


    ZERO <= "00000000";

    MX0 : MUX16X8 PORT MAP(P0(15 DOWNTO 8), P1(15 DOWNTO 8), P2(15 DOWNTO 8), P3(15 DOWNTO 8), P4(15 DOWNTO 8), P5(15 DOWNTO 8), P6(15 DOWNTO 8), P7(15 DOWNTO 8), P8(15 DOWNTO 8), P9(15 DOWNTO 8), P10(15 DOWNTO 8), P11(15 DOWNTO 8), P12(15 DOWNTO 8), P13(15 DOWNTO 8), P14(15 DOWNTO 8), P15(15 DOWNTO 8), addr(3 DOWNTO 0), ALTO);
    MX1 : MUX16X8 PORT MAP(P0(7 DOWNTO 0), P1(7 DOWNTO 0), P2(7 DOWNTO 0), P3(7 DOWNTO 0), P4(7 DOWNTO 0), P5(7 DOWNTO 0), P6(7 DOWNTO 0), P7(7 DOWNTO 0), P8(7 DOWNTO 0), P9(7 DOWNTO 0), P10(7 DOWNTO 0), P11(7 DOWNTO 0), P12(7 DOWNTO 0), P13(7 DOWNTO 0), P14(7 DOWNTO 0), P15(7 DOWNTO 0), addr(3 DOWNTO 0), BAIXO);

    FORA      <= addr(7) OR addr(6) OR addr(5) OR addr(4);

    instr(8)  <= ALTO(0) AND NOT FORA;
    instr(9)  <= ALTO(1) AND NOT FORA;
    instr(10) <= ALTO(2) AND NOT FORA;
    instr(11) <= ALTO(3) AND NOT FORA;
    instr(12) <= ALTO(4) AND NOT FORA;
    instr(13) <= ALTO(5) AND NOT FORA;
    instr(14) <= ALTO(6) AND NOT FORA;
    instr(15) <= ALTO(7) AND NOT FORA;
    instr(0)  <= BAIXO(0) AND NOT FORA;
    instr(1)  <= BAIXO(1) AND NOT FORA;
    instr(2)  <= BAIXO(2) AND NOT FORA;
    instr(3)  <= BAIXO(3) AND NOT FORA;
    instr(4)  <= BAIXO(4) AND NOT FORA;
    instr(5)  <= BAIXO(5) AND NOT FORA;
    instr(6)  <= BAIXO(6) AND NOT FORA;
    instr(7)  <= BAIXO(7) AND NOT FORA;
END CKT;