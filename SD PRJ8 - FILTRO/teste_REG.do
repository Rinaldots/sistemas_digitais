vsim reg_4_bit
add wave -radix unsigned *

force ck 1 0ns, 0 5ns -repeat 10ns

force clr 0
force ld 0
force d 10#0
run 20ns
force clr 1

force d 10#9
run 20ns
force ld 1
run 10ns
force ld 0
force d 10#4
run 20ns
force ld 1
run 10ns
force ld 0
force clr 0
run 10ns
force clr 1
run 20ns
