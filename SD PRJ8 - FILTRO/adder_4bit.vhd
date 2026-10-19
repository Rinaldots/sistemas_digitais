LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY adder_4bit IS
    PORT (
        a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        c_out : OUT STD_LOGIC;
        z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END adder_4bit;

ARCHITECTURE CKT OF adder_4bit IS

    COMPONENT adder_2bit IS
        PORT (
            a, b, c_in : IN STD_LOGIC;
            s, c_out : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL carry : STD_LOGIC_VECTOR(2 DOWNTO 0);
BEGIN
    U0 : adder_2bit PORT MAP(a(0), b(0), '0', z(0), carry(0));
    U1 : adder_2bit PORT MAP(a(1), b(1), carry(0), z(1), carry(1));
    U2 : adder_2bit PORT MAP(a(2), b(2), carry(1), z(2), carry(2));
    U3 : adder_2bit PORT MAP(a(3), b(3), carry(2), z(3), c_out);
END CKT;
