LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY botao IS
    PORT (
        ck, clr, s : IN STD_LOGIC;
        q : OUT STD_LOGIC
    );
END botao;

ARCHITECTURE CKT OF botao IS

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL Q0, Q1, D0, D1 : STD_LOGIC;
BEGIN
    D0 <= s AND NOT Q0 AND NOT Q1;
    D1 <= s AND (Q0 OR Q1);

    FF0 : ffd PORT MAP(ck, clr, '1', D0, Q0);
    FF1 : ffd PORT MAP(ck, clr, '1', D1, Q1);

    q <= Q0;
END CKT;
