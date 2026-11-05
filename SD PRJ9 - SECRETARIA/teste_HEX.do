vsim hex_7seg
add wave -radix unsigned s
add wave en
add wave -radix binary z

force en 1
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
force s 10#10
run 10ns
force s 10#11
run 10ns
force s 10#12
run 10ns
force s 10#13
run 10ns
force s 10#14
run 10ns
force s 10#15
run 10ns
force en 0
run 10ns
