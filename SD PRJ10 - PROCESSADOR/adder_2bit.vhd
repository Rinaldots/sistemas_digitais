LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY adder_2bit IS
    PORT (
        a, b, c_in : IN STD_LOGIC;
        s, c_out   : OUT STD_LOGIC
    );
END adder_2bit;

ARCHITECTURE CKT OF adder_2bit IS
BEGIN
    s     <= (a XOR b) XOR c_in;
    c_out <= (a AND b) OR (a AND c_in) OR (b AND c_in);
END CKT;