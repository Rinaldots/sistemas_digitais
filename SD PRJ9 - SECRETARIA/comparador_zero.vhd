LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY comparador_zero IS
    PORT (
        a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        z : OUT STD_LOGIC
    );
END comparador_zero;

ARCHITECTURE CKT OF comparador_zero IS
BEGIN
    z <= NOT (a(0) OR a(1) OR a(2) OR a(3));
END CKT;
