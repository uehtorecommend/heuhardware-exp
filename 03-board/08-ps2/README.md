# PS/2 电子琴上板操作

[返回板卡目录](../README.md) · [打开 ps2_board0102.qpf](ps2_board0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [ps2_board0102](ps2_board0102.qsf) | 5 | 19 | [SDC](constraints/board_io/ps2_board0102.sdc) | [8.5 PS/2 键盘电子琴](../../02-labs/08-programming/05-ps2/) |

## 面板操作

模式5，20MHz=B11，PS/2时钟=L22、数据=L21，蜂鸣器=C20，采用参考 PIANO接法。键1=高有效reset，正常为0，LED1为高音状态、LED2为错误。数码1显示音符号，数码2/3显示扫描码。沿现有键码映射测试按下、松开及高低音切换，PS/2数据经同步采样。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## ps2_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `reset` | N1 | input | PIO0 · 按键1开关 |
| `ps2_clk` | L22 | input | 外设参考工程接口 |
| `ps2_data` | L21 | input | 外设参考工程接口 |
| `speaker` | C20 | output | 外设参考工程接口 |
| `error` | W2 | output | PIO9 · LED D2 |
| `code[0]` | AA1 | output | PIO20 · 数码管2，HEX |
| `code[1]` | Y2 | output | PIO21 · 数码管2，HEX |
| `code[2]` | AA5 | output | PIO22 · 数码管2，HEX |
| `code[3]` | AA4 | output | PIO23 · 数码管2，HEX |
| `code[4]` | Y6 | output | PIO24 · 数码管3，HEX |
| `code[5]` | V6 | output | PIO25 · 数码管3，HEX |
| `code[6]` | Y8 | output | PIO26 · 数码管3，HEX |
| `code[7]` | W7 | output | PIO27 · 数码管3，HEX |
| `note[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `note[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `note[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `note[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `clk20` | B11 | input | CLK20 |
| `high_octave` | U2 | output | PIO8 · LED D1 |
