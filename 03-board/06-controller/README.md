# 微程序控制器上板操作

[返回板卡目录](../README.md) · [打开 uController0102.qpf](uController0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [uController_board0102](uController_board0102.qsf) | 0 | 46 | [SDC](constraints/board_io/uController_board0102.sdc) | [6.1 微程序控制器](../../02-labs/06-microcontroller/01-controller/) |
| [micro_controller_board0102](micro_controller_board0102.qsf) | 0 | 46 | [SDC](constraints/board_io/micro_controller_board0102.sdc) | [6.2 微地址分支与控制字](../../02-labs/06-microcontroller/02-controller-rtl/) |

## 面板操作

上板选择uController_board0102（原理图）或micro_controller_board0102（Verilog），模式0。带完整观察端口的独立仿真版本在第 6 次课目录中。

键8=CLK1，键7=S0，键6=RST1（低有效节拍复位），键5=RST2（高有效微地址复位），键4=SWB，键3=SWA。开始前CLK1=0、RST1=0、RST2=1，设好SWB/SWA/I，然后RST2=0、RST1=1，稳定至少1ms再打时钟。S0=1连续节拍，S0=0单个微周期，重新开始需再复位RST1。原理图单周期还需第5个时钟使T4回落，Verilog接口完成4个时钟后停止。

I[5:0]对应机器指令的高6位，输入HEX值的低6位应为机器码右移2位。例如00H/10H/20H/30H/40H分别输入00H/04H/08H/0CH/10H。键2的bit2、bit3扩展为FC、FZ，不测条件时设0。SWB/SWA=01为写控制台，00为读控制台，11为执行入口。数码1/2显示8位补零的uaddr，数码3—8显示24位微指令M，均是十六进制，课件的两位八进制微地址须换算后比较。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## uController_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `CLK1` | AB6 | input | PIO7 · 按键8开关 |
| `S0` | Y7 | input | PIO6 · 按键7开关 |
| `RST1` | AA6 | input | PIO5 · 按键6开关 |
| `RST2` | AB3 | input | PIO4 · 按键5开关 |
| `SWB` | Y1 | input | PIO3 · 按键4开关 |
| `SWA` | V1 | input | PIO2 · 按键3开关 |
| `I[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `I[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `I[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `I[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `I[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `I[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `FC` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `FZ` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `uaddr[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `uaddr[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `uaddr[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `uaddr[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `uaddr[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `uaddr[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `uaddr[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `uaddr[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `M[0]` | Y6 | output | PIO24 · 数码管3，HEX |
| `M[1]` | V6 | output | PIO25 · 数码管3，HEX |
| `M[2]` | Y8 | output | PIO26 · 数码管3，HEX |
| `M[3]` | W7 | output | PIO27 · 数码管3，HEX |
| `M[4]` | AB7 | output | PIO28 · 数码管4，HEX |
| `M[5]` | AA7 | output | PIO29 · 数码管4，HEX |
| `M[6]` | AB9 | output | PIO30 · 数码管4，HEX |
| `M[7]` | AA9 | output | PIO31 · 数码管4，HEX |
| `M[8]` | V11 | output | PIO32 · 数码管5，HEX |
| `M[9]` | Y10 | output | PIO33 · 数码管5，HEX |
| `M[10]` | AB14 | output | PIO34 · 数码管5，HEX |
| `M[11]` | AA13 | output | PIO35 · 数码管5，HEX |
| `M[12]` | T16 | output | PIO36 · 数码管6，HEX |
| `M[13]` | AA15 | output | PIO37 · 数码管6，HEX |
| `M[14]` | W17 | output | PIO38 · 数码管6，HEX |
| `M[15]` | Y17 | output | PIO39 · 数码管6，HEX |
| `M[16]` | AB16 | output | PIO40 · 数码管7，HEX |
| `M[17]` | AA16 | output | PIO41 · 数码管7，HEX |
| `M[18]` | U20 | output | PIO42 · 数码管7，HEX |
| `M[19]` | AB18 | output | PIO43 · 数码管7，HEX |
| `M[20]` | AA19 | output | PIO44 · 数码管8，HEX |
| `M[21]` | AB19 | output | PIO45 · 数码管8，HEX |
| `M[22]` | U21 | output | PIO46 · 数码管8，HEX |
| `M[23]` | U22 | output | PIO47 · 数码管8，HEX |

## micro_controller_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `CLK1` | AB6 | input | PIO7 · 按键8开关 |
| `S0` | Y7 | input | PIO6 · 按键7开关 |
| `RST1` | AA6 | input | PIO5 · 按键6开关 |
| `RST2` | AB3 | input | PIO4 · 按键5开关 |
| `SWB` | Y1 | input | PIO3 · 按键4开关 |
| `SWA` | V1 | input | PIO2 · 按键3开关 |
| `I[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `I[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `I[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `I[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `I[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `I[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `FC` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `FZ` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `uaddr[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `uaddr[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `uaddr[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `uaddr[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `uaddr[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `uaddr[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `uaddr[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `uaddr[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `M[0]` | Y6 | output | PIO24 · 数码管3，HEX |
| `M[1]` | V6 | output | PIO25 · 数码管3，HEX |
| `M[2]` | Y8 | output | PIO26 · 数码管3，HEX |
| `M[3]` | W7 | output | PIO27 · 数码管3，HEX |
| `M[4]` | AB7 | output | PIO28 · 数码管4，HEX |
| `M[5]` | AA7 | output | PIO29 · 数码管4，HEX |
| `M[6]` | AB9 | output | PIO30 · 数码管4，HEX |
| `M[7]` | AA9 | output | PIO31 · 数码管4，HEX |
| `M[8]` | V11 | output | PIO32 · 数码管5，HEX |
| `M[9]` | Y10 | output | PIO33 · 数码管5，HEX |
| `M[10]` | AB14 | output | PIO34 · 数码管5，HEX |
| `M[11]` | AA13 | output | PIO35 · 数码管5，HEX |
| `M[12]` | T16 | output | PIO36 · 数码管6，HEX |
| `M[13]` | AA15 | output | PIO37 · 数码管6，HEX |
| `M[14]` | W17 | output | PIO38 · 数码管6，HEX |
| `M[15]` | Y17 | output | PIO39 · 数码管6，HEX |
| `M[16]` | AB16 | output | PIO40 · 数码管7，HEX |
| `M[17]` | AA16 | output | PIO41 · 数码管7，HEX |
| `M[18]` | U20 | output | PIO42 · 数码管7，HEX |
| `M[19]` | AB18 | output | PIO43 · 数码管7，HEX |
| `M[20]` | AA19 | output | PIO44 · 数码管8，HEX |
| `M[21]` | AB19 | output | PIO45 · 数码管8，HEX |
| `M[22]` | U21 | output | PIO46 · 数码管8，HEX |
| `M[23]` | U22 | output | PIO47 · 数码管8，HEX |
