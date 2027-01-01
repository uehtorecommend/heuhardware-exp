# Run "do start.do" from the directory containing uart_test.qpf.
foreach source {uart_test_tb.v src/uart_test.v src/uart_tx.v src/uart_rx.v} {
    if {![file isfile $source]} {
        error "Missing $source. Change to the uart_test.qpf directory first."
    }
}
if {![file isdirectory work]} {
    vlib work
}
vlog -work work src/uart_rx.v src/uart_tx.v src/uart_test.v uart_test_tb.v
vsim -onfinish stop -voptargs=+acc work.uart_test_tb
add wave sim:/uart_test_tb/clk sim:/uart_test_tb/rst_n
add wave sim:/uart_test_tb/uart_rx sim:/uart_test_tb/uart_tx
add wave -radix hexadecimal sim:/uart_test_tb/rx_data
run -all
wave zoom full
