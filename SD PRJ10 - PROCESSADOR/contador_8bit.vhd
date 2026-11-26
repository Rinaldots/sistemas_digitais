LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY contador_8bit IS
    PORT (
        ck, clr, zera, inc : IN STD_LOGIC;
        q                  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END contador_8bit;

ARCHITECTURE CKT OF contador_8bit IS

    COMPONENT adder_8bit IS
        PORT (
            a, b  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_8_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d           : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            q           : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL UM, Q_INT, SOMA, D_INT : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL LD                     : STD_LOGIC;
BEGIN
    UM <= "00000001";
    q  <= Q_INT;

    AD : adder_8bit PORT MAP(Q_INT, UM, OPEN, SOMA);

    D_INT(0) <= SOMA(0) AND NOT zera;
    D_INT(1) <= SOMA(1) AND NOT zera;
    D_INT(2) <= SOMA(2) AND NOT zera;
    D_INT(3) <= SOMA(3) AND NOT zera;
    D_INT(4) <= SOMA(4) AND NOT zera;
    D_INT(5) <= SOMA(5) AND NOT zera;
    D_INT(6) <= SOMA(6) AND NOT zera;
    D_INT(7) <= SOMA(7) AND NOT zera;
    LD       <= inc OR zera;

    REG : reg_8_bit PORT MAP(ck, clr, LD, D_INT, Q_INT);
END CKT;