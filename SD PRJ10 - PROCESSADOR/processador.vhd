LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY processador IS
    PORT (
        ck, clr  : IN STD_LOGIC;
        sw       : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        pc, dado : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        instr    : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
END processador;

ARCHITECTURE CKT OF processador IS

    COMPONENT memoria_instrucao IS
        PORT (
            addr  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            instr : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT bloco_controle IS
        PORT (
            ck, clr                                       : IN STD_LOGIC;
            instr                                         : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
            pc, d_addr                                    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            d_rd, d_wr, rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd : OUT STD_LOGIC;
            rf_w_addr, rf_rp_addr, rf_rq_addr             : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT bloco_dados IS
        PORT (
            ck, clr                           : IN STD_LOGIC;
            rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd : IN STD_LOGIC;
            rf_w_addr, rf_rp_addr, rf_rq_addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            r_data                            : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            w_data                            : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT memoria_dados IS
        PORT (
            ck, clr, rd, wr : IN STD_LOGIC;
            addr, addr_sw   : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            w_data          : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data, r_sw    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL N_CLR                                         : STD_LOGIC;
    SIGNAL PC_INT, D_ADDR, R_DATA, W_DATA                : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL INSTR_INT                                     : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL D_RD, D_WR, RF_S, RF_W_WR, RF_RP_RD, RF_RQ_RD : STD_LOGIC;
    SIGNAL RF_W_ADDR, RF_RP_ADDR, RF_RQ_ADDR             : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    N_CLR <= NOT clr;

    MI : memoria_instrucao PORT MAP(PC_INT, INSTR_INT);

    BC : bloco_controle PORT MAP(
        ck, N_CLR, INSTR_INT, PC_INT, D_ADDR,
        D_RD, D_WR, RF_S, RF_W_WR, RF_RP_RD, RF_RQ_RD,
        RF_W_ADDR, RF_RP_ADDR, RF_RQ_ADDR);

    BD : bloco_dados PORT MAP(
        ck, N_CLR, RF_S, RF_W_WR, RF_RP_RD, RF_RQ_RD,
        RF_W_ADDR, RF_RP_ADDR, RF_RQ_ADDR, R_DATA, W_DATA);

    MD : memoria_dados PORT MAP(ck, N_CLR, D_RD, D_WR, D_ADDR, sw, W_DATA, R_DATA, dado);

    pc    <= PC_INT;
    instr <= INSTR_INT;
END CKT;