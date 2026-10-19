vsim fir
add wave *
add wave -radix unsigned F

force ck 1 0ns, 0 5ns -repeat 10ns

force clr_r 0
force ld_r 0
force en_cod 0
force ld_out 0
force s_cod 00
force y 0000
force c 0000
run 20ns
force clr_r 1

force en_cod 1
force s_cod 00
force c 0010
run 10ns
force s_cod 01
force c 0011
run 10ns
force s_cod 10
force c 0001
run 10ns
force en_cod 0

force ld_r 1
force ld_out 1
force y 0001
run 10ns
force y 0010
run 10ns
force y 0011
run 10ns
force y 0100
run 10ns
force y 1111
run 10ns
force y 0000
run 30ns
