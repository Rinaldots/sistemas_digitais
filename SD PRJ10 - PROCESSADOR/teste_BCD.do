vsim bin_bcd
add wave -radix unsigned b
add wave -radix unsigned cen dez uni

force b 10#0
run 10ns
force b 10#9
run 10ns
force b 10#42
run 10ns
force b 10#86
run 10ns
force b 10#99
run 10ns
force b 10#100
run 10ns
force b 10#142
run 10ns
force b 10#172
run 10ns
force b 10#200
run 10ns
force b 10#255
run 10ns
