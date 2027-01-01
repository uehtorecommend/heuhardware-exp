# 总线上板操作

[返回板卡目录](../README.md) · [打开 BUS0102.qpf](BUS0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [BUS0102](BUS0102.qsf) | 1 | 31 | [SDC](constraints/board_io/BUS0102.sdc) | [4.1 四路时钟的总线传输](../../02-labs/04-bus/01-bus/) |
| [bus_lab_board0102](bus_lab_board0102.qsf) | 0 | 47 | [SDC](constraints/board_io/bus_lab_board0102.sdc) | [4.2 总线扩展 · 指令寄存器 IR](../../02-labs/04-bus/02-bus-ir/) |

## 面板操作

原理图BUS0102用模式1，J19拨码1/2/3/4分别为clk4/clk3/clk2/clk1，拨码5为we，键7/8为sel[0]/sel[1]，键1/2为d0。按课件第4次第22页的寄存器传送次序，始终只产生一个控制时钟边沿，其余时钟保持0，变更源/写使能后至少稳定1ms。

Verilog选做通过bus_lab_board0102上板，模式0，键3/4=sel[0/1]（0=键输入，1=R1，2=R2，3=RAM输出），键5/6/7=command[0/1/2]，键8=clock。命令0装AR，1装R1，2装R2，3装IR，4装LED寄存器，5读RAM，6写RAM，7异步清寄存器。先令命令7再退出复位。设置sel/data/command后再给时钟上升沿，修改命令时保持clock=0。切换命令应先关闭需要从1变0的位，再打开需要从0变1的位，避免中途经过111，111会立即清零寄存器。

核心板K2未按下(view_n=1)时数码1/2、3/4、5/6、7/8依次为BUS、AR、LED、R1，按住K2(view_n=0)时依次为BUS、RAM输出、IR、R2。读RAM需要先执行命令5，再选择sel=3执行目标装入命令，不能省掉读时钟。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## BUS0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `sel[0]` | P2 | input | PIO48 · 按键7开关 |
| `sel[1]` | M2 | input | PIO49 · 按键8开关 |
| `clk4` | G4 | input | DOUT1 |
| `clk3` | H4 | input | DOUT2 |
| `clk2` | J4 | input | DOUT3 |
| `clk1` | J3 | input | DOUT4 |
| `we` | B2 | input | DOUT5 |
| `d0[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `d0[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `d0[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `d0[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `d0[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `d0[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `d0[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `d0[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `led[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `led[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `led[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `led[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `led[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `led[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `led[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `led[7]` | AA4 | output | PIO23 · 数码管6，HEX |
| `bus[0]` | Y6 | output | PIO24 · 数码管7，HEX |
| `bus[1]` | V6 | output | PIO25 · 数码管7，HEX |
| `bus[2]` | Y8 | output | PIO26 · 数码管7，HEX |
| `bus[3]` | W7 | output | PIO27 · 数码管7，HEX |
| `bus[4]` | AB7 | output | PIO28 · 数码管8，HEX |
| `bus[5]` | AA7 | output | PIO29 · 数码管8，HEX |
| `bus[6]` | AB9 | output | PIO30 · 数码管8，HEX |
| `bus[7]` | AA9 | output | PIO31 · 数码管8，HEX |

## bus_lab_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `sel[0]` | V1 | input | PIO2 · 按键3开关 |
| `sel[1]` | Y1 | input | PIO3 · 按键4开关 |
| `command[0]` | AB3 | input | PIO4 · 按键5开关 |
| `command[1]` | AA6 | input | PIO5 · 按键6开关 |
| `command[2]` | Y7 | input | PIO6 · 按键7开关 |
| `data[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `data[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `data[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `data[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `data[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `data[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `data[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `data[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `view_n` | E12 | input | K2 |
| `display[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `display[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `display[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `display[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `display[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `display[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `display[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `display[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `display[8]` | Y6 | output | PIO24 · 数码管3，HEX |
| `display[9]` | V6 | output | PIO25 · 数码管3，HEX |
| `display[10]` | Y8 | output | PIO26 · 数码管3，HEX |
| `display[11]` | W7 | output | PIO27 · 数码管3，HEX |
| `display[12]` | AB7 | output | PIO28 · 数码管4，HEX |
| `display[13]` | AA7 | output | PIO29 · 数码管4，HEX |
| `display[14]` | AB9 | output | PIO30 · 数码管4，HEX |
| `display[15]` | AA9 | output | PIO31 · 数码管4，HEX |
| `display[16]` | V11 | output | PIO32 · 数码管5，HEX |
| `display[17]` | Y10 | output | PIO33 · 数码管5，HEX |
| `display[18]` | AB14 | output | PIO34 · 数码管5，HEX |
| `display[19]` | AA13 | output | PIO35 · 数码管5，HEX |
| `display[20]` | T16 | output | PIO36 · 数码管6，HEX |
| `display[21]` | AA15 | output | PIO37 · 数码管6，HEX |
| `display[22]` | W17 | output | PIO38 · 数码管6，HEX |
| `display[23]` | Y17 | output | PIO39 · 数码管6，HEX |
| `display[24]` | AB16 | output | PIO40 · 数码管7，HEX |
| `display[25]` | AA16 | output | PIO41 · 数码管7，HEX |
| `display[26]` | U20 | output | PIO42 · 数码管7，HEX |
| `display[27]` | AB18 | output | PIO43 · 数码管7，HEX |
| `display[28]` | AA19 | output | PIO44 · 数码管8，HEX |
| `display[29]` | AB19 | output | PIO45 · 数码管8，HEX |
| `display[30]` | U21 | output | PIO46 · 数码管8，HEX |
| `display[31]` | U22 | output | PIO47 · 数码管8，HEX |
