LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mult_4bit IS
    PORT (
        a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        s : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END mult_4bit;

ARCHITECTURE CKT OF mult_4bit IS

    COMPONENT adder_4bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT and_16bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            s0, s1, s2, s3 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL P0, P1, P2, P3 : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL B0, T0, T1, Z0, Z1, Z2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    A0 : and_16bit PORT MAP(a, b, P0, P1, P2, P3);

    B0 <= '0' & P0(3 DOWNTO 1);

    U0 : adder_4bit PORT MAP(P1, B0, T0(3), Z0);
    T0(2 DOWNTO 0) <= Z0(3 DOWNTO 1);

    U1 : adder_4bit PORT MAP(P2, T0, T1(3), Z1);
    T1(2 DOWNTO 0) <= Z1(3 DOWNTO 1);

    U2 : adder_4bit PORT MAP(P3, T1, s(7), Z2);

    s(0) <= P0(0);
    s(1) <= Z0(0);
    s(2) <= Z1(0);
    s(6 DOWNTO 3) <= Z2;
END CKT;
