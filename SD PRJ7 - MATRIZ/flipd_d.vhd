LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY flipd_d IS
    PORT (
        ENTRADA, DIREITA, ESQUERDA, clr, ck : IN STD_LOGIC;
        S : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
        Z : OUT STD_LOGIC
    );
END flipd_d;

ARCHITECTURE CKT OF flipd_d IS

    COMPONENT MUX4X1 IS
        PORT (
            I0, I1, I2, I3 : IN STD_LOGIC;
            S : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
            Z : OUT STD_LOGIC
        );
    END COMPONENT;

    COMPONENT ffd IS
        PORT (
            ck, clr, set, d : IN STD_LOGIC;
            q : OUT STD_LOGIC
        );
    END COMPONENT;

    -- clr ativo em nivel baixo e sincrono: forca a selecao 11 (carrega ENTRADA)
    SIGNAL S_INT : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL SAIDA, REALIMENTACA : STD_LOGIC;
BEGIN
    Z <= REALIMENTACA;

    S_INT(0) <= S(0) OR NOT clr;
    S_INT(1) <= S(1) OR NOT clr;

    U0 : MUX4X1 PORT MAP(REALIMENTACA, DIREITA, ESQUERDA, ENTRADA, S_INT, SAIDA);

    -- set e clr assincronos do flip-flop desativados
    FF0 : ffd PORT MAP(ck, '1', '1', SAIDA, REALIMENTACA);
END CKT;