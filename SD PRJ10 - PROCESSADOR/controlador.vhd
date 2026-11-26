LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY controlador IS
    PORT (
        ck, clr                                                                      : IN STD_LOGIC;
        op                                                                           : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        pc_clr, pc_inc, ir_ld, d_rd, d_wr, rf_s, rf_w_wr, rf_rp_rd, rf_rq_rd, rp_sel : OUT STD_LOGIC
    );
END controlador;

ARCHITECTURE CKT OF controlador IS

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q               : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL Q0, Q1, Q2, D0, D1, D2                             : STD_LOGIC;
    SIGNAL E_INIC, E_BUSC, E_DECO, E_LDR, E_MOV, E_ADD, E_HLT : STD_LOGIC;
    SIGNAL INVALIDO, OP1, OP0                                 : STD_LOGIC;
BEGIN
    E_INIC   <= NOT Q2 AND NOT Q1 AND NOT Q0;
    E_BUSC   <= NOT Q2 AND NOT Q1 AND Q0;
    E_DECO   <= NOT Q2 AND Q1 AND NOT Q0;
    E_LDR    <= Q2 AND NOT Q1 AND NOT Q0;
    E_MOV    <= Q2 AND NOT Q1 AND Q0;
    E_ADD    <= Q2 AND Q1 AND NOT Q0;
    E_HLT    <= Q2 AND Q1 AND Q0;

    INVALIDO <= op(3) OR op(2);
    OP1      <= op(1) OR INVALIDO;
    OP0      <= op(0) OR INVALIDO;

    D2       <= E_DECO OR E_HLT;
    D1       <= E_BUSC OR (E_DECO AND OP1) OR E_HLT;
    D0       <= E_INIC OR (E_DECO AND OP0) OR E_LDR OR E_MOV OR E_ADD OR E_HLT;

    FF0 : ffd PORT MAP(ck, clr, '1', D0, Q0);
    FF1 : ffd PORT MAP(ck, clr, '1', D1, Q1);
    FF2 : ffd PORT MAP(ck, clr, '1', D2, Q2);

    pc_clr   <= E_INIC;
    ir_ld    <= E_BUSC;
    pc_inc   <= E_LDR OR E_MOV OR E_ADD;
    d_rd     <= E_LDR;
    d_wr     <= E_MOV;
    rf_s     <= E_LDR;
    rf_w_wr  <= E_LDR OR E_ADD;
    rf_rp_rd <= E_MOV OR E_ADD;
    rf_rq_rd <= E_ADD;
    rp_sel   <= E_MOV;
END CKT;