# Manual panel-clock operating contract: <=1 kHz, >=1 ms data/control settling.
# Analyze at a conservative 10 kHz ceiling (100 us); derived edges fit TimeQuest 17.1 range.
# These are design/operating limits, not a claimed board oscillator frequency.
create_clock -name clock -period 100000.000 [get_ports {clock}]
create_clock -name aload -period 100000.000 [get_ports {aload}]
# Separate hand-operated strobes: stop one before changing another.
set_clock_groups -asynchronous -group [get_clocks {clock}] -group [get_clocks {aload}]
derive_clock_uncertainty
# Bound panel data propagation; the 1 ms settling rule supplies the external setup/hold margin.
set data_inputs [remove_from_collection [all_inputs] [get_ports {clock aload}]]
set_max_delay 1000.000 -from $data_inputs -to [all_registers]
set_min_delay 0.000 -from $data_inputs -to [all_registers]
# LEDs/HEX decoders are asynchronous displays, with a 1 us propagation budget.
set_max_delay 1000.000 -to [all_outputs]
set_min_delay 0.000 -to [all_outputs]
set_false_path -from [get_ports {aclr}]
