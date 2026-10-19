LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY adder_10bit IS
    PORT (
        a, b : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
        c_out : OUT STD_LOGIC;
        z : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
    );
END adder_10bit;

ARCHITECTURE CKT OF adder_10bit IS

    COMPONENT adder_2bit IS
        PORT (
            a, b, c_in : IN STD_LOGIC;
            s, c_out : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL carry : STD_LOGIC_VECTOR(8 DOWNTO 0);
BEGIN
    U0 : adder_2bit PORT MAP(a(0), b(0), '0', z(0), carry(0));
    U1 : adder_2bit PORT MAP(a(1), b(1), carry(0), z(1), carry(1));
    U2 : adder_2bit PORT MAP(a(2), b(2), carry(1), z(2), carry(2));
    U3 : adder_2bit PORT MAP(a(3), b(3), carry(2), z(3), carry(3));
    U4 : adder_2bit PORT MAP(a(4), b(4), carry(3), z(4), carry(4));
    U5 : adder_2bit PORT MAP(a(5), b(5), carry(4), z(5), carry(5));
    U6 : adder_2bit PORT MAP(a(6), b(6), carry(5), z(6), carry(6));
    U7 : adder_2bit PORT MAP(a(7), b(7), carry(6), z(7), carry(7));
    U8 : adder_2bit PORT MAP(a(8), b(8), carry(7), z(8), carry(8));
    U9 : adder_2bit PORT MAP(a(9), b(9), carry(8), z(9), c_out);
END CKT;
