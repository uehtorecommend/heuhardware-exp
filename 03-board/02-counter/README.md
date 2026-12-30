# 计数器上板操作

[返回板卡目录](../README.md) · [打开 LabCounter0102.qpf](LabCounter0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [LabCounter0102](LabCounter0102.qsf) | 0 | 19 | [SDC](constraints/board_io/LabCounter0102.sdc) | [2.2 8 位加法计数器](../../02-labs/02-logic/02-counter/) |
| [counter80102](counter80102.qsf) | 0 | 19 | [SDC](constraints/board_io/counter80102.sdc) | [2.5 计数器 · 异步置数](../../02-labs/02-logic/05-counter-rtl/) |

## 面板操作

模式0。键8=clock，键6=aclr，键7=aload，均以逻辑电平为准。clock先保持0，aclr=1清零，再置0。输入数据稳定后，aload=1执行异步装载，aload置0并等待至少1ms，再给clock一个上升沿，计数加1。不要同时操作clock和aload。数码1/2显示q，低位在数码1。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## LabCounter0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `aclr` | AA6 | input | PIO5 · 按键6开关 |
| `aload` | Y7 | input | PIO6 · 按键7开关 |
| `data[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `data[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `data[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `data[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `data[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `data[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `data[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `data[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |

## counter80102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `aclr` | AA6 | input | PIO5 · 按键6开关 |
| `aload` | Y7 | input | PIO6 · 按键7开关 |
| `data[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `data[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `data[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `data[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `data[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `data[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `data[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `data[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |
