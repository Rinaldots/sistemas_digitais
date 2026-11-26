LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY hex_7seg IS
    PORT (
        s  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        en : IN STD_LOGIC;
        z  : OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END hex_7seg;

ARCHITECTURE CKT OF hex_7seg IS
BEGIN
    z(0) <= NOT en OR (NOT s(3) AND NOT s(2) AND NOT s(1) AND s(0)) OR (NOT s(3) AND s(2) AND NOT s(1) AND NOT s(0)) OR (s(3) AND NOT s(2) AND s(1) AND s(0)) OR (s(3) AND s(2) AND NOT s(1) AND s(0));
    z(1) <= NOT en OR (NOT s(3) AND s(2) AND NOT s(1) AND s(0)) OR (s(3) AND s(2) AND NOT s(0)) OR (s(2) AND s(1) AND NOT s(0)) OR (s(3) AND s(1) AND s(0));
    z(2) <= NOT en OR (NOT s(3) AND NOT s(2) AND s(1) AND NOT s(0)) OR (s(3) AND s(2) AND NOT s(0)) OR (s(3) AND s(2) AND s(1));
    z(3) <= NOT en OR (NOT s(3) AND NOT s(2) AND NOT s(1) AND s(0)) OR (NOT s(3) AND s(2) AND NOT s(1) AND NOT s(0)) OR (s(2) AND s(1) AND s(0)) OR (s(3) AND NOT s(2) AND s(1) AND NOT s(0));
    z(4) <= NOT en OR (NOT s(3) AND s(0)) OR (NOT s(2) AND NOT s(1) AND s(0)) OR (NOT s(3) AND s(2) AND NOT s(1));
    z(5) <= NOT en OR (NOT s(3) AND NOT s(2) AND s(0)) OR (NOT s(3) AND NOT s(2) AND s(1)) OR (NOT s(3) AND s(1) AND s(0)) OR (s(3) AND s(2) AND NOT s(1) AND s(0));
    z(6) <= NOT en OR (NOT s(3) AND NOT s(2) AND NOT s(1)) OR (NOT s(3) AND s(2) AND s(1) AND s(0)) OR (s(3) AND s(2) AND NOT s(1) AND NOT s(0));
END CKT;