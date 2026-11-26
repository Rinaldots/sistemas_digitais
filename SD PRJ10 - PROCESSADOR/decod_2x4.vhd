LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY decod_2x4 IS
    PORT (
        S  : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        en : IN STD_LOGIC;
        Z  : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END decod_2x4;

ARCHITECTURE CKT OF decod_2x4 IS
BEGIN
    Z(0) <= en AND NOT S(1) AND NOT S(0);
    Z(1) <= en AND NOT S(1) AND S(0);
    Z(2) <= en AND S(1) AND NOT S(0);
    Z(3) <= en AND S(1) AND S(0);
END CKT;