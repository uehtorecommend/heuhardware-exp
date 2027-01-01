# PC 与 AR上板操作

[返回板卡目录](../README.md) · [打开 PC_AR0102.qpf](PC_AR0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [PC_AR0102](PC_AR0102.qsf) | 0 | 30 | [SDC](constraints/board_io/PC_AR0102.sdc) | [5.2 程序计数器 PC 与地址寄存器 AR](../../02-labs/05-timing-address/02-pc-ar/) |

## 面板操作

模式0。该工程沿用现有Verilog的clk/pc_inc/pc_load接口，与课件原理图的T2/T4外部接口不同，按本表操作。键8=clk，键6=rst（1复位），键7=ld_ar，键3=pc_b，键4=pc_inc，键5=pc_load。键1/2为bus。

复位后先让rst=0。pc_load=1时在时钟上升沿装入PC，pc_load=0、pc_inc=1时PC加1。ld_ar=1时，pc_b=1装PC到AR，pc_b=0装bus到AR。数码1/2=AR，数码3/4=PC。多控制同时为1时以现有RTL中的优先级为准，常规演示一次只启用一个操作。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## PC_AR0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk` | AB6 | input | PIO7 · 按键8开关 |
| `rst` | AA6 | input | PIO5 · 按键6开关 |
| `ld_ar` | Y7 | input | PIO6 · 按键7开关 |
| `pc_b` | V1 | input | PIO2 · 按键3开关 |
| `pc_inc` | Y1 | input | PIO3 · 按键4开关 |
| `pc_load` | AB3 | input | PIO4 · 按键5开关 |
| `bus[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `bus[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `bus[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `bus[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `bus[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `bus[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `bus[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `bus[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `ar[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `ar[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `ar[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `ar[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `ar[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `ar[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `ar[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `ar[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `pc[0]` | Y6 | output | PIO24 · 数码管3，HEX |
| `pc[1]` | V6 | output | PIO25 · 数码管3，HEX |
| `pc[2]` | Y8 | output | PIO26 · 数码管3，HEX |
| `pc[3]` | W7 | output | PIO27 · 数码管3，HEX |
| `pc[4]` | AB7 | output | PIO28 · 数码管4，HEX |
| `pc[5]` | AA7 | output | PIO29 · 数码管4，HEX |
| `pc[6]` | AB9 | output | PIO30 · 数码管4，HEX |
| `pc[7]` | AA9 | output | PIO31 · 数码管4，HEX |
