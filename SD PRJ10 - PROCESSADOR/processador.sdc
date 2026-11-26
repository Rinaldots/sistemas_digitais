create_clock -name CLOCK_27 -period 37.037 [get_ports CLOCK_27]
create_clock -name CLK1 -period 1000.000 [get_registers {ck_div:CK0|ax}]
set_clock_groups -asynchronous -group {CLOCK_27} -group {CLK1}
derive_clock_uncertainty
