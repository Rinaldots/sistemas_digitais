vsim mult_4bit
add wave -radix unsigned *

force a 10#0
force b 10#0
run 10ns
force a 10#3
force b 10#2
run 10ns
force a 10#5
force b 10#7
run 10ns
force a 10#9
force b 10#9
run 10ns
force a 10#15
force b 10#1
run 10ns
force a 10#12
force b 10#11
run 10ns
force a 10#15
force b 10#15
run 10ns
