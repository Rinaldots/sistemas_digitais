LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bloco_dados IS
    PORT (
        ck, clr                           : IN STD_LOGIC;
        rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd : IN STD_LOGIC;
        rf_w_addr, rf_rp_addr, rf_rq_addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        r_data                            : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        w_data                            : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END bloco_dados;

ARCHITECTURE CKT OF bloco_dados IS

    COMPONENT MUX2X8 IS
        PORT (
            I0, I1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            S      : IN STD_LOGIC;
            Z      : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT banco_16x8 IS
        PORT (
            ck, clr, we            : IN STD_LOGIC;
            w_addr, p_addr, q_addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            w_data                 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            p_data, q_data         : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT adder_8bit IS
        PORT (
            a, b  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            c_out : OUT STD_LOGIC;
            z     : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL W_RF, P_OUT, Q_OUT, RP, RQ, SOMA : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
    MX : MUX2X8 PORT MAP(SOMA, r_data, rf_s, W_RF);

    RF : banco_16x8 PORT MAP(ck, clr, rf_w_wr, rf_w_addr, rf_rp_addr, rf_rq_addr, W_RF, P_OUT, Q_OUT);

    RP(0) <= P_OUT(0) AND rf_rp_rd;
    RP(1) <= P_OUT(1) AND rf_rp_rd;
    RP(2) <= P_OUT(2) AND rf_rp_rd;
    RP(3) <= P_OUT(3) AND rf_rp_rd;
    RP(4) <= P_OUT(4) AND rf_rp_rd;
    RP(5) <= P_OUT(5) AND rf_rp_rd;
    RP(6) <= P_OUT(6) AND rf_rp_rd;
    RP(7) <= P_OUT(7) AND rf_rp_rd;

    RQ(0) <= Q_OUT(0) AND rf_rq_rd;
    RQ(1) <= Q_OUT(1) AND rf_rq_rd;
    RQ(2) <= Q_OUT(2) AND rf_rq_rd;
    RQ(3) <= Q_OUT(3) AND rf_rq_rd;
    RQ(4) <= Q_OUT(4) AND rf_rq_rd;
    RQ(5) <= Q_OUT(5) AND rf_rq_rd;
    RQ(6) <= Q_OUT(6) AND rf_rq_rd;
    RQ(7) <= Q_OUT(7) AND rf_rq_rd;

    ULA : adder_8bit PORT MAP(RP, RQ, OPEN, SOMA);

    w_data <= RP;
END CKT;