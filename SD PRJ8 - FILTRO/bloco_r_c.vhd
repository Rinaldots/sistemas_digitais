LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bloco_r_c IS
    PORT (
        ck, clr_r, ld_r, ld_c : IN STD_LOGIC;
        d_y, d_c : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        q_mult : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END bloco_r_c;

ARCHITECTURE CKT OF bloco_r_c IS

    COMPONENT reg_4_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT mult_4bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            s : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL REG_Y, REG_C : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    q <= REG_Y;

    RY : reg_4_bit PORT MAP(ck, clr_r, ld_r, d_y, REG_Y);
    RC : reg_4_bit PORT MAP(ck, '1', ld_c, d_c, REG_C);
    U0 : mult_4bit PORT MAP(REG_Y, REG_C, q_mult);
END CKT;
