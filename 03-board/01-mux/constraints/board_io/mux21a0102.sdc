# Static display/audio routing: 100 ns input-to-output settling budget.
set_max_delay 100.000 -from [all_inputs] -to [all_outputs]
set_min_delay 0.000 -from [all_inputs] -to [all_outputs]
