vsim secretaria
add wave ck clr rec play
add wave -radix hexadecimal w_data r_data n_msg
add wave em fu lendo
add wave /secretaria/CT/Q1 /secretaria/CT/Q0
add wave -radix unsigned /secretaria/DP/W_PTR /secretaria/DP/R_PTR /secretaria/DP/POS /secretaria/DP/TAM

# bordas de subida em 5ns, 15ns, 25ns ... (entradas mudam no meio do periodo)
force ck 0 0ns, 1 5ns -repeat 10ns

force clr 1
force rec 0
force play 0
force w_data 16#00
run 20ns
force clr 0

# grava a mensagem 0 (3 dados)
force rec 1
force w_data 16#11
run 10ns
force w_data 16#22
run 10ns
force w_data 16#33
run 10ns
force rec 0
run 20ns

# grava a mensagem 1 (2 dados)
force rec 1
force w_data 16#A5
run 10ns
force w_data 16#5A
run 10ns
force rec 0
run 20ns

# play: le a mensagem 0
force play 1
run 10ns
force play 0
run 60ns

# rec durante a leitura (deve ser ignorado)
force rec 1
force w_data 16#77
run 20ns
force rec 0
run 10ns

# play: le a mensagem 1
force play 1
run 10ns
force play 0
run 50ns

# play depois da ultima mensagem: encerra a reproducao
force play 1
run 10ns
force play 0
run 30ns

# condicao de fabrica
force clr 1
run 10ns
force clr 0
run 20ns

# enche a memoria: 16 mensagens de 1 dado (fu = 1 no final)
for {set i 0} {$i < 17} {incr i} {
    force w_data 10#$i
    force rec 1
    run 10ns
    force rec 0
    run 10ns
}
run 20ns
