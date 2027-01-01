# Actual core-board oscillator, per local pin workbook.
create_clock -name clk50 -period 20.000 [get_ports {clk50}]
derive_clock_uncertainty
# External controls enter the existing synchronizers. Internal register paths stay timed.
set async_inputs [remove_from_collection [all_inputs] [get_ports {clk50}]]
set_false_path -from $async_inputs -to [all_registers]
# Outputs feed asynchronous displays/serial peripherals, not a synchronous receiving clock.
set_max_delay 1000.000 -to [all_outputs]
set_min_delay 0.000 -to [all_outputs]
