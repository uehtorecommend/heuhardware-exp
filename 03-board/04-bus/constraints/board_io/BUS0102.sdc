# Manual panel-clock operating contract: <=1 kHz, >=1 ms data/control settling.
# Analyze at a conservative 10 kHz ceiling (100 us); derived edges fit TimeQuest 17.1 range.
# These are design/operating limits, not a claimed board oscillator frequency.
create_clock -name clk1 -period 100000.000 [get_ports {clk1}]
create_clock -name clk2 -period 100000.000 [get_ports {clk2}]
create_clock -name clk3 -period 100000.000 [get_ports {clk3}]
create_clock -name clk4 -period 100000.000 [get_ports {clk4}]
# Separate hand-operated strobes: stop one before changing another.
set_clock_groups -asynchronous -group [get_clocks {clk1}] -group [get_clocks {clk2}] -group [get_clocks {clk3}] -group [get_clocks {clk4}]
derive_clock_uncertainty
# Bound panel data propagation; the 1 ms settling rule supplies the external setup/hold margin.
set data_inputs [remove_from_collection [all_inputs] [get_ports {clk1 clk2 clk3 clk4}]]
set_max_delay 1000.000 -from $data_inputs -to [all_registers]
set_min_delay 0.000 -from $data_inputs -to [all_registers]
# LEDs/HEX decoders are asynchronous displays, with a 1 us propagation budget.
set_max_delay 1000.000 -to [all_outputs]
set_min_delay 0.000 -to [all_outputs]
