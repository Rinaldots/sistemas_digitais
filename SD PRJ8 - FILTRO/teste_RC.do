vsim bloco_r_c
add wave -radix unsigned *

force ck 1 0ns, 0 5ns -repeat 10ns

force clr_r 0
force ld_r 0
force ld_c 0
force d_y 10#0
force d_c 10#0
run 20ns
force clr_r 1

force ld_c 1
force d_c 10#3
run 10ns
force ld_c 0
force d_c 10#0

force ld_r 1
force d_y 10#5
run 10ns
force d_y 10#7
run 10ns
force ld_r 0
force d_y 10#1
run 20ns

force ld_c 1
force d_c 10#15
run 10ns
force ld_c 0
run 10ns

force clr_r 0
run 10ns
force clr_r 1
run 20ns
