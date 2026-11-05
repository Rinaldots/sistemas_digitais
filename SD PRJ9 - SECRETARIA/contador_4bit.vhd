LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY contador_4bit IS
    PORT (
        ck, clr, zera, inc : IN STD_LOGIC;
        q, prox : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        c_out : OUT STD_LOGIC
    );
END contador_4bit;

ARCHITECTURE CKT OF contador_4bit IS

    COMPONENT adder_4bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_4_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL UM, Q_INT, SOMA, D_INT : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL LD : STD_LOGIC;
BEGIN
    UM <= "0001";
    q <= Q_INT;
    prox <= SOMA;

    AD : adder_4bit PORT MAP(Q_INT, UM, c_out, SOMA);

    D_INT(0) <= SOMA(0) AND NOT zera;
    D_INT(1) <= SOMA(1) AND NOT zera;
    D_INT(2) <= SOMA(2) AND NOT zera;
    D_INT(3) <= SOMA(3) AND NOT zera;
    LD <= inc OR zera;

    REG : reg_4_bit PORT MAP(ck, clr, LD, D_INT, Q_INT);
END CKT;
