# 寄存器上板操作

[返回板卡目录](../README.md) · [打开 LabReg0102.qpf](LabReg0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [LabReg0102](LabReg0102.qsf) | 0 | 17 | [SDC](constraints/board_io/LabReg0102.sdc) | [2.3 8 位寄存器](../../02-labs/02-logic/03-register/) |
| [reg8_v0102](reg8_v0102.qsf) | 0 | 17 | [SDC](constraints/board_io/reg8_v0102.sdc) | [2.6 寄存器 · 上升沿采样](../../02-labs/02-logic/06-register-rtl/) |

## 面板操作

模式0。键1输入低4位、键2输入高4位。键8时钟0→1装入数据，再回到0，数码1/2显示Q。更改输入数据但不产生时钟上升沿时，Q保持。该寄存器没有外部清零端口，先装入00即可建立确定状态。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## LabReg0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `CLK` | AB6 | input | PIO7 · 按键8开关 |
| `D[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `D[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `D[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `D[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `D[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `D[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `D[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `D[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `Q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `Q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `Q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `Q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `Q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `Q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `Q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `Q[7]` | AA4 | output | PIO23 · 数码管2，HEX |

## reg8_v0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `d[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |
