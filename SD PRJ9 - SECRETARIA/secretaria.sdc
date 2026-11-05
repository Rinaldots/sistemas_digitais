# clock de 27 MHz do kit DE2
create_clock -name CLOCK_27 -period 37.037 [get_ports CLOCK_27]

# clock de ~1 Hz gerado pelo ck_div: o TimeQuest nao aceita periodo acima de ~2 ms,
# entao ele e restringido como 1 MHz (mais exigente que o real; se passa em 1 MHz passa em 1 Hz)
create_clock -name CLK1 -period 1000.000 [get_registers {ck_div:CK0|ax}]

# os dois clocks nao trocam dados entre si (so o proprio ax do ck_div)
set_clock_groups -asynchronous -group {CLOCK_27} -group {CLK1}

derive_clock_uncertainty
