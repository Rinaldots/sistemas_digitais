LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY soma3 IS
    PORT (
        a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        s : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END soma3;

ARCHITECTURE CKT OF soma3 IS
BEGIN
    s(3) <= a(3) OR (a(2) AND a(0)) OR (a(2) AND a(1));
    s(2) <= (a(3) AND a(0)) OR (a(2) AND NOT a(1) AND NOT a(0));
    s(1) <= (a(3) AND NOT a(0)) OR (NOT a(2) AND a(1)) OR (a(1) AND a(0));
    s(0) <= (a(3) AND NOT a(0)) OR (NOT a(3) AND NOT a(2) AND a(0)) OR (a(2) AND a(1) AND NOT a(0));
END CKT;