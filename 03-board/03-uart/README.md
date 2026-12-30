# 串口通信上板操作

[返回板卡目录](../README.md) · [打开 uart_test0102.qpf](uart_test0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [uart_test0102](uart_test0102.qsf) | 5 | 4 | [SDC](constraints/board_io/uart_test0102.sdc) | [3.9 UART · 参考电路](../../02-labs/03-alu-memory/09-uart/) |
| [uart_board0102](uart_board0102.qsf) | 5 | 6 | [SDC](constraints/board_io/uart_board0102.sdc) | [3.10 UART · 接收与回显](../../02-labs/03-alu-memory/10-uart-demo/) |

## 面板操作

模式5，B11的20 MHz晶振，SDC周期50ns。RX=AA14、TX=AB15，接实验台对应串口接口，上位机使用115200、8数据位、无校验、1停止位。原例程uart_test0102的键1(rst_n)为低有效复位，正常工作为1，uart_board0102的键1(reset)为高有效复位，正常工作为0。

原例程加入异步置位、同步释放的复位处理，接收检测和采样使用同步后的RX，欢迎串及回显功能保持。欢迎串来自已有串口例程，不另列为课件选做验收要求。uart_board0102的LED1为overflow，LED2为frame_error。

仿真工程 3.10 默认参数为 50 MHz，板上外层使用 20 MHz。串口按位采样分频必须与晶振一致。TX 和 RX 按实验台接口方向接线，共地并核对模块电平。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## uart_test0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk` | B11 | input | CLK20 |
| `rst_n` | N1 | input | PIO0 · 按键1开关 |
| `uart_rx` | AA14 | input | 外设参考工程接口 |
| `uart_tx` | AB15 | output | 外设参考工程接口 |

## uart_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `reset` | N1 | input | PIO0 · 按键1开关 |
| `rx` | AA14 | input | 外设参考工程接口 |
| `tx` | AB15 | output | 外设参考工程接口 |
| `overflow` | U2 | output | PIO8 · LED D1 |
| `frame_error` | W2 | output | PIO9 · LED D2 |
| `clk20` | B11 | input | CLK20 |
