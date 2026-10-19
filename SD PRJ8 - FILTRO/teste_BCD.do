vsim bin_bcd
add wave -radix unsigned *

force bin 10#0
run 10ns
force bin 10#7
run 10ns
force bin 10#45
run 10ns
force bin 10#99
run 10ns
force bin 10#100
run 10ns
force bin 10#255
run 10ns
force bin 10#675
run 10ns
force bin 10#999
run 10ns
force bin 10#1023
run 10ns
