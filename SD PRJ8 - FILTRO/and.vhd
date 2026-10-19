LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY and_16bit IS
    PORT (
        a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        s0, s1, s2, s3 : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END and_16bit;

ARCHITECTURE CKT OF and_16bit IS
BEGIN
    s0(0) <= a(0) AND b(0);
    s0(1) <= a(0) AND b(1);
    s0(2) <= a(0) AND b(2);
    s0(3) <= a(0) AND b(3);
    s1(0) <= a(1) AND b(0);
    s1(1) <= a(1) AND b(1);
    s1(2) <= a(1) AND b(2);
    s1(3) <= a(1) AND b(3);
    s2(0) <= a(2) AND b(0);
    s2(1) <= a(2) AND b(1);
    s2(2) <= a(2) AND b(2);
    s2(3) <= a(2) AND b(3);
    s3(0) <= a(3) AND b(0);
    s3(1) <= a(3) AND b(1);
    s3(2) <= a(3) AND b(2);
    s3(3) <= a(3) AND b(3);
END CKT;
