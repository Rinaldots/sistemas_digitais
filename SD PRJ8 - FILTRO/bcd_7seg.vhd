LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bcd_7seg IS
    PORT (
        s : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        z : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END bcd_7seg;

ARCHITECTURE CKT OF bcd_7seg IS
BEGIN
    z(0) <= NOT (s(3) OR s(1) OR (s(2) AND s(0)) OR (NOT s(2) AND NOT s(0)));
    z(1) <= NOT (NOT s(2) OR (NOT s(1) AND NOT s(0)) OR (s(1) AND s(0)));
    z(2) <= NOT (s(2) OR NOT s(1) OR s(0));
    z(3) <= NOT (s(3) OR (NOT s(2) AND NOT s(0)) OR (NOT s(2) AND s(1)) OR (s(1) AND NOT s(0)) OR (s(2) AND NOT s(1) AND s(0)));
    z(4) <= NOT ((NOT s(2) AND NOT s(0)) OR (s(1) AND NOT s(0)));
    z(5) <= NOT (s(3) OR (NOT s(1) AND NOT s(0)) OR (s(2) AND NOT s(1)) OR (s(2) AND NOT s(0)));
    z(6) <= NOT (s(3) OR (s(2) AND NOT s(1)) OR (NOT s(2) AND s(1)) OR (s(1) AND NOT s(0)));
END CKT;
