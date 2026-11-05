vsim contador_4bit
add wave ck clr zera inc
add wave -radix unsigned q prox
add wave c_out

force ck 0 0ns, 1 5ns -repeat 10ns

force clr 0
force zera 0
force inc 0
run 20ns
force clr 1

force inc 1
run 180ns
force inc 0
run 20ns
force zera 1
run 10ns
force zera 0
run 20ns
