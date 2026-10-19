vsim decod_2x4
add wave *

force en 0
force S 00
run 10ns
force S 01
run 10ns
force S 10
run 10ns
force S 11
run 10ns
force en 1
force S 00
run 10ns
force S 01
run 10ns
force S 10
run 10ns
force S 11
run 10ns
