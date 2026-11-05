LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY secretaria IS
    PORT (
        ck, rec, play, clr : IN STD_LOGIC;
        w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        n_msg : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        em, fu, lendo : OUT STD_LOGIC
    );
END secretaria;

ARCHITECTURE CKT OF secretaria IS

    COMPONENT botao IS
        PORT (
            ck, clr, s : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT controle IS
        PORT (
            ck, clr : IN STD_LOGIC;
            rec, play_p, fu, em, pos_zero, fim_msg, ultima : IN STD_LOGIC;
            w_en, inc_pos, zera_pos, inc_w, inc_r, zera_r, lendo : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT datapath IS
        PORT (
            ck, clr : IN STD_LOGIC;
            w_en, inc_pos, zera_pos, inc_w, inc_r, zera_r, lendo : IN STD_LOGIC;
            w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
            n_msg : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
            fu, em, pos_zero, fim_msg, ultima : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL N_CLR, PLAY_P : STD_LOGIC;
    SIGNAL W_EN, INC_POS, ZERA_POS, INC_W, INC_R, ZERA_R, LENDO_INT : STD_LOGIC;
    SIGNAL FU_INT, EM_INT, POS_ZERO, FIM_MSG, ULTIMA : STD_LOGIC;
BEGIN
    -- clr dos flip-flops e ativo em 0
    N_CLR <= NOT clr;

    BT : botao PORT MAP(ck, N_CLR, play, PLAY_P);
    CT : controle PORT MAP(ck, N_CLR, rec, PLAY_P, FU_INT, EM_INT, POS_ZERO, FIM_MSG, ULTIMA,
                           W_EN, INC_POS, ZERA_POS, INC_W, INC_R, ZERA_R, LENDO_INT);
    DP : datapath PORT MAP(ck, N_CLR, W_EN, INC_POS, ZERA_POS, INC_W, INC_R, ZERA_R, LENDO_INT,
                           w_data, r_data, n_msg, FU_INT, EM_INT, POS_ZERO, FIM_MSG, ULTIMA);

    em <= EM_INT;
    fu <= FU_INT;
    lendo <= LENDO_INT;
END CKT;
