LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

-- Bloco de controle da secretaria (maquina de estados em equacoes booleanas)
-- Estados (Q1 Q0): I = 00 espera, G = 01 gravando, L = 10 lendo, F = 11 fim da mensagem lida
ENTITY controle IS
    PORT (
        ck, clr : IN STD_LOGIC;
        rec, play_p, fu, em, pos_zero, fim_msg, ultima : IN STD_LOGIC;
        w_en, inc_pos, zera_pos, inc_w, inc_r, zera_r, lendo : OUT STD_LOGIC
    );
END controle;

ARCHITECTURE CKT OF controle IS

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    SIGNAL Q0, Q1, D0, D1 : STD_LOGIC;
    SIGNAL E_I, E_G, E_L, E_F : STD_LOGIC;
    SIGNAL GRAVA_OK, INI_LEIT, SAIR, PROX_MSG, W_EN_INT : STD_LOGIC;
BEGIN
    -- decodificacao do estado atual
    E_I <= NOT Q1 AND NOT Q0;
    E_G <= NOT Q1 AND Q0;
    E_L <= Q1 AND NOT Q0;
    E_F <= Q1 AND Q0;

    -- condicoes de transicao
    GRAVA_OK <= rec AND NOT fu;
    INI_LEIT <= NOT GRAVA_OK AND play_p AND NOT em;
    SAIR <= ultima AND (play_p OR rec);
    PROX_MSG <= NOT ultima AND play_p;

    -- proximo estado
    D0 <= (E_I AND GRAVA_OK) OR (E_G AND rec) OR (E_L AND fim_msg) OR (E_F AND NOT SAIR AND NOT PROX_MSG);
    D1 <= (E_I AND INI_LEIT) OR E_L OR (E_F AND NOT SAIR);

    FF0 : ffd PORT MAP(ck, clr, '1', D0, Q0);
    FF1 : ffd PORT MAP(ck, clr, '1', D1, Q1);

    -- saidas
    W_EN_INT <= (E_I AND GRAVA_OK) OR (E_G AND rec AND NOT pos_zero);
    w_en <= W_EN_INT;
    inc_pos <= W_EN_INT OR (E_L AND NOT fim_msg);
    zera_pos <= (E_G AND NOT rec) OR (E_F AND (SAIR OR PROX_MSG));
    inc_w <= E_G AND NOT rec;
    inc_r <= E_F AND PROX_MSG;
    zera_r <= E_F AND SAIR;
    lendo <= Q1;
END CKT;
