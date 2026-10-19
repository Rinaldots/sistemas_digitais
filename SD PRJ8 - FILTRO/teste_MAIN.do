vsim FILTRO
add wave -radix unsigned *
add wave -radix unsigned F MIL CEN DEZ UNI

force ck 0
force -freeze CLK1 1 0ns, 0 5ns -repeat 10ns

force clr_r 0
force ld_r 0
force en_cod 0
force ld_out 0
force s_cod 00
force y 10#0
force c 10#0
run 20ns
force clr_r 1

force en_cod 1
force s_cod 00
force c 10#2
run 10ns
force s_cod 01
force c 10#3
run 10ns
force s_cod 10
force c 10#1
run 10ns
force en_cod 0

force ld_r 1
force ld_out 1
force y 10#1
run 10ns
force y 10#2
run 10ns
force y 10#3
run 10ns
force y 10#4
run 10ns
force y 10#15
run 10ns
force y 10#15
run 10ns
force y 10#15
run 10ns
force y 10#0
run 30ns
