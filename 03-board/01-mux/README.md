# 选择器上板操作

[返回板卡目录](../README.md) · [打开 mux21a0102.qpf](mux21a0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [mux21a0102](mux21a0102.qsf) | 5 | 4 | [SDC](constraints/board_io/mux21a0102.sdc) | [1.1 二选一选择器](../../02-labs/01-mux/01-mux21/) |
| [mux8_8_board0102](mux8_8_board0102.qsf) | 0 | 22 | [SDC](constraints/board_io/mux8_8_board0102.sdc) | [1.3 八选一选择器 · 数据选择](../../02-labs/01-mux/03-mux81-index/) |
| [mux81_board0102](mux81_board0102.qsf) | 0 | 22 | [SDC](constraints/board_io/mux81_board0102.sdc) | [1.2 八选一选择器 · case](../../02-labs/01-mux/02-mux81-case/) |

## 面板操作

八选一两个版本采用同一操作方法，先将键8(clock)置0，键6(reset)置1，再置0。键3/4/5分别为sel的低、中、高位。选中一路后用键1/2设置data，键7(write_en)=1，键8做一次0→1→0，即写入该路。八路分别写好后令键7=0，更改sel即可查看各路数据，不会再写入。键1是低4位，键2是高4位。并行核心保留在工程中。板上通过这个接口分八次装入 64 位数据。

二选一使用课件原接法，模式5，J13的1024Hz接J17的CLKB0，256Hz接CLKB1，DBT1接J16蜂鸣器输入。键1选择输入。该二选一是组合电路，不需要内部时钟。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## mux21a0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `a` | W22 | input | CLKB0 |
| `b` | W21 | input | CLKB1 |
| `s` | N1 | input | PIO0 · 按键1开关 |
| `y` | AA8 | output | DBT1 |

## mux8_8_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `write_en` | Y7 | input | PIO6 · 按键7开关 |
| `sel[0]` | V1 | input | PIO2 · 按键3开关 |
| `sel[1]` | Y1 | input | PIO3 · 按键4开关 |
| `sel[2]` | AB3 | input | PIO4 · 按键5开关 |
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

## mux81_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `write_en` | Y7 | input | PIO6 · 按键7开关 |
| `sel[0]` | V1 | input | PIO2 · 按键3开关 |
| `sel[1]` | Y1 | input | PIO3 · 按键4开关 |
| `sel[2]` | AB3 | input | PIO4 · 按键5开关 |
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
