LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY reg_16_bit IS
    PORT (
        ck, clr, ld : IN STD_LOGIC;
        d           : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
        q           : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END reg_16_bit;

ARCHITECTURE CKT OF reg_16_bit IS

    COMPONENT reg_8_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d           : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            q           : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

BEGIN
    R0 : reg_8_bit PORT MAP(ck, clr, ld, d(7 DOWNTO 0), q(7 DOWNTO 0));
    R1 : reg_8_bit PORT MAP(ck, clr, ld, d(15 DOWNTO 8), q(15 DOWNTO 8));
END CKT;