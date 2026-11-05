LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY comp_igual_4bit IS
    PORT (
        a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        z : OUT STD_LOGIC
    );
END comp_igual_4bit;

ARCHITECTURE CKT OF comp_igual_4bit IS
BEGIN
    z <= NOT (a(0) XOR b(0)) AND NOT (a(1) XOR b(1)) AND NOT (a(2) XOR b(2)) AND NOT (a(3) XOR b(3));
END CKT;
