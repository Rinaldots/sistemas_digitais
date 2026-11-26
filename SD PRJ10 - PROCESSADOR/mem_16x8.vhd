LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY mem_16x8 IS
    PORT (
        ck, clr, we   : IN STD_LOGIC;
        addr, addr_sw : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        w_data        : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data, r_sw  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END mem_16x8;

ARCHITECTURE CKT OF mem_16x8 IS

    COMPONENT banco_16x8 IS
        PORT (
            ck, clr, we            : IN STD_LOGIC;
            w_addr, p_addr, q_addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            w_data                 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            p_data, q_data         : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

BEGIN
    BC : banco_16x8 PORT MAP(ck, clr, we, addr, addr, addr_sw, w_data, r_data, r_sw);
END CKT;