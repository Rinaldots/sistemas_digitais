vsim bcd_7seg
add wave -radix unsigned s
add wave -radix binary z

force s 10#0
run 10ns
force s 10#1
run 10ns
force s 10#2
run 10ns
force s 10#3
run 10ns
force s 10#4
run 10ns
force s 10#5
run 10ns
force s 10#6
run 10ns
force s 10#7
run 10ns
force s 10#8
run 10ns
force s 10#9
run 10ns
