vsim processador
add wave ck clr
add wave -radix unsigned pc
add wave -radix hexadecimal instr
add wave /processador/BC/CT/Q2 /processador/BC/CT/Q1 /processador/BC/CT/Q0
add wave -radix hexadecimal sw
add wave -radix unsigned dado

force ck 0 0ns, 1 5ns -repeat 10ns

force clr 1
force sw 16#00
run 20ns
force clr 0
run 200ns

force sw 16#00
run 10ns
force sw 16#01
run 10ns
force sw 16#02
run 10ns
