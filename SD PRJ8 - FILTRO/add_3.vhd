LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY add_3 IS
    PORT (
        a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        s : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END add_3;

ARCHITECTURE CKT OF add_3 IS

    COMPONENT adder_4bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL MAIOR5, CARRY : STD_LOGIC;
    SIGNAL TRES : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    MAIOR5 <= a(3) OR (a(2) AND (a(1) OR a(0)));
    TRES <= "00" & MAIOR5 & MAIOR5;
    U0 : adder_4bit PORT MAP(a, TRES, CARRY, s);
END CKT;
