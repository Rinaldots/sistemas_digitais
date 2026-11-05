LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY datapath IS
    PORT (
        ck, clr : IN STD_LOGIC;
        w_en, inc_pos, zera_pos, inc_w, inc_r, zera_r, lendo : IN STD_LOGIC;
        w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
        r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
        n_msg : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        fu, em, pos_zero, fim_msg, ultima : OUT STD_LOGIC
    );
END datapath;

ARCHITECTURE CKT OF datapath IS

    COMPONENT contador_4bit IS
        PORT (
            ck, clr, zera, inc : IN STD_LOGIC;
            q, prox : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
            c_out : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT MUX2X4 IS
        PORT (
            I0, I1 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            S : IN STD_LOGIC;
            Z : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT memoria_256x8 IS
        PORT (
            ck, we : IN STD_LOGIC;
            addr : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            w_data : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
            r_data : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT banco_16x4 IS
        PORT (
            ck, we : IN STD_LOGIC;
            addr : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            w_data : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            r_data : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT comparador_zero IS
        PORT (
            a : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            z : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT comp_igual_4bit IS
        PORT (
            a, b : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
            z : OUT STD_LOGIC
        );
    END COMPONENT;

    -- W_PTR: mensagem a ser gravada (= numero de mensagens salvas)
    -- R_PTR: mensagem em leitura
    -- POS: posicao do dado dentro da mensagem
    -- TAM: posicao do ultimo dado da mensagem selecionada
    SIGNAL W_PTR, R_PTR, R_PROX, POS, MSG, TAM : STD_LOGIC_VECTOR(3 DOWNTO 0);
    SIGNAL ADDR, MEM_OUT : STD_LOGIC_VECTOR(7 DOWNTO 0);
    SIGNAL C_W, FU_D, FU_Q, W_ZERO : STD_LOGIC;
BEGIN
    CW : contador_4bit PORT MAP(ck, clr, '0', inc_w, W_PTR, OPEN, C_W);
    CR : contador_4bit PORT MAP(ck, clr, zera_r, inc_r, R_PTR, R_PROX, OPEN);
    CP : contador_4bit PORT MAP(ck, clr, zera_pos, inc_pos, POS, OPEN, OPEN);

    -- cheia: W_PTR passou de 15 para 0 ao finalizar a 16a mensagem
    FU_D <= FU_Q OR (inc_w AND C_W);
    FF0 : ffd PORT MAP(ck, clr, '1', FU_D, FU_Q);

    -- gravacao usa W_PTR, leitura usa R_PTR
    MX : MUX2X4 PORT MAP(W_PTR, R_PTR, lendo, MSG);
    ADDR <= MSG & POS;

    MEM : memoria_256x8 PORT MAP(ck, w_en, ADDR, w_data, MEM_OUT);
    TM : banco_16x4 PORT MAP(ck, w_en, MSG, POS, TAM);

    Z0 : comparador_zero PORT MAP(POS, pos_zero);
    Z1 : comparador_zero PORT MAP(W_PTR, W_ZERO);
    C0 : comp_igual_4bit PORT MAP(POS, TAM, fim_msg);
    C1 : comp_igual_4bit PORT MAP(R_PROX, W_PTR, ultima);

    fu <= FU_Q;
    em <= W_ZERO AND NOT FU_Q;
    n_msg <= R_PTR;

    r_data(0) <= MEM_OUT(0) AND lendo;
    r_data(1) <= MEM_OUT(1) AND lendo;
    r_data(2) <= MEM_OUT(2) AND lendo;
    r_data(3) <= MEM_OUT(3) AND lendo;
    r_data(4) <= MEM_OUT(4) AND lendo;
    r_data(5) <= MEM_OUT(5) AND lendo;
    r_data(6) <= MEM_OUT(6) AND lendo;
    r_data(7) <= MEM_OUT(7) AND lendo;
END CKT;
