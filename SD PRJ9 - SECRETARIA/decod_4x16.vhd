LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY decod_4x16 IS
    PORT (
        S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        en : IN STD_LOGIC;
        Z : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END decod_4x16;

ARCHITECTURE CKT OF decod_4x16 IS

    COMPONENT decod_2x4 IS
        PORT (
            S : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            en : IN STD_LOGIC;
            Z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    -- ALTO decodifica S(3..2) (com enable), BAIXO decodifica S(1..0)
    SIGNAL ALTO, BAIXO : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    D0 : decod_2x4 PORT MAP(S(3 DOWNTO 2), en, ALTO);
    D1 : decod_2x4 PORT MAP(S(1 DOWNTO 0), '1', BAIXO);

    Z(0) <= ALTO(0) AND BAIXO(0);
    Z(1) <= ALTO(0) AND BAIXO(1);
    Z(2) <= ALTO(0) AND BAIXO(2);
    Z(3) <= ALTO(0) AND BAIXO(3);
    Z(4) <= ALTO(1) AND BAIXO(0);
    Z(5) <= ALTO(1) AND BAIXO(1);
    Z(6) <= ALTO(1) AND BAIXO(2);
    Z(7) <= ALTO(1) AND BAIXO(3);
    Z(8) <= ALTO(2) AND BAIXO(0);
    Z(9) <= ALTO(2) AND BAIXO(1);
    Z(10) <= ALTO(2) AND BAIXO(2);
    Z(11) <= ALTO(2) AND BAIXO(3);
    Z(12) <= ALTO(3) AND BAIXO(0);
    Z(13) <= ALTO(3) AND BAIXO(1);
    Z(14) <= ALTO(3) AND BAIXO(2);
    Z(15) <= ALTO(3) AND BAIXO(3);
END CKT;
