# Manual panel-clock operating contract: <=1 kHz, >=1 ms data/control settling.
# Analyze at a conservative 10 kHz ceiling (100 us); derived edges fit TimeQuest 17.1 range.
# These are design/operating limits, not a claimed board oscillator frequency.
create_clock -name CLK1 -period 100000.000 [get_ports {CLK1}]
create_generated_clock -name phase1 -source [get_ports {CLK1}] -edges {1 3 9} [get_registers {*Timing0102:inst1|inst}]
create_generated_clock -name phase2 -source [get_ports {CLK1}] -edges {3 5 11} [get_registers {*Timing0102:inst1|inst1}]
create_generated_clock -name phase3 -source [get_ports {CLK1}] -edges {5 7 13} [get_registers {*Timing0102:inst1|inst2}]
create_generated_clock -name phase4 -source [get_ports {CLK1}] -edges {7 9 15} [get_registers {*Timing0102:inst1|inst3}]
derive_clock_uncertainty
# Bound panel data propagation; the 1 ms settling rule supplies the external setup/hold margin.
set data_inputs [remove_from_collection [all_inputs] [get_ports {CLK1}]]
set_max_delay 1000.000 -from $data_inputs -to [all_registers]
set_min_delay 0.000 -from $data_inputs -to [all_registers]
# LEDs/HEX decoders are asynchronous displays, with a 1 us propagation budget.
set_max_delay 1000.000 -to [all_outputs]
set_min_delay 0.000 -to [all_outputs]
set_false_path -from [get_ports {RST1}]
set_false_path -from [get_ports {STEP}]
