LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY bloco_controle IS
    PORT (
        ck, clr                                       : IN STD_LOGIC;
        instr                                         : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
        pc, d_addr                                    : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        d_rd, d_wr, rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd : OUT STD_LOGIC;
        rf_w_addr, rf_rp_addr, rf_rq_addr             : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END bloco_controle;

ARCHITECTURE CKT OF bloco_controle IS

    COMPONENT contador_8bit IS
        PORT (
            ck, clr, zera, inc : IN STD_LOGIC;
            q                  : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT reg_16_bit IS
        PORT (
            ck, clr, ld : IN STD_LOGIC;
            d           : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
            q           : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT controlador IS
        PORT (
            ck, clr                                                                      : IN STD_LOGIC;
            op                                                                           : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            pc_clr, pc_inc, ir_ld, d_rd, d_wr, rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd, rp_sel : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT MUX2X4 IS
        PORT (
            I0, I1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            S      : IN STD_LOGIC;
            Z      : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL IR                            : STD_LOGIC_VECTOR(15 DOWNTO 0);
    SIGNAL PC_CLR, PC_INC, IR_LD, RP_SEL : STD_LOGIC;
BEGIN
    PCR : contador_8bit PORT MAP(ck, clr, PC_CLR, PC_INC, pc);
    IRR : reg_16_bit PORT MAP(ck, clr, IR_LD, instr, IR);

    CT  : controlador PORT MAP(
        ck, clr, IR(15 DOWNTO 12), PC_CLR, PC_INC, IR_LD,
        d_rd, d_wr, rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd, RP_SEL);

    MX : MUX2X4 PORT MAP(IR(7 DOWNTO 4), IR(11 DOWNTO 8), RP_SEL, rf_rp_addr);

    d_addr     <= IR(7 DOWNTO 0);
    rf_w_addr  <= IR(11 DOWNTO 8);
    rf_rq_addr <= IR(3 DOWNTO 0);
END CKT;