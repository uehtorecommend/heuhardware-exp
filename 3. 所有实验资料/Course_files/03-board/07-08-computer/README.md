# 模型机与移位上板操作

[返回板卡目录](../README.md) · [打开 computer0102.qpf](computer0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [computer_schematic_board0102](computer_schematic_board0102.qsf) | 0 | 45 | [SDC](constraints/board_io/computer_schematic_board0102.sdc) | [7.1 基本模型机 · 循环相加](../../02-labs/07-computer/01-basic/) |
| [computer_base_board0102](computer_base_board0102.qsf) | 0 | 47 | [SDC](constraints/board_io/computer_base_board0102.sdc) | [8.2 基本模型机 · Verilog 核心](../../02-labs/08-programming/02-core/) |
| [computer_shift_board0102](computer_shift_board0102.qsf) | 0 | 47 | [SDC](constraints/board_io/computer_shift_board0102.sdc) | [8.4 支持九条指令的模型机](../../02-labs/08-programming/04-extended/) |
| [shift80102](shift80102.qsf) | 0 | 24 | [SDC](constraints/board_io/shift80102.sdc) | [8.3 双向移位寄存器](../../02-labs/08-programming/03-shift/) |
| [computer_base_debug0102](computer_base_debug0102.qsf) | 0 | 47 | [SDC](constraints/board_io/computer_base_debug0102.sdc) | [8.2 基本模型机 · Verilog 核心](../../02-labs/08-programming/02-core/) |
| [computer_shift_debug0102](computer_shift_debug0102.qsf) | 0 | 47 | [SDC](constraints/board_io/computer_shift_debug0102.sdc) | [8.4 支持九条指令的模型机](../../02-labs/08-programming/04-extended/) |

## 面板操作

原课件模型机上板选择computer_schematic_board0102，模式0，它例化现有computer0102原理图，只把观察端口留在内部，并把uaddr高2位接0。键8=STEP，键7=CLK1，键6=RST1（高有效PC/微地址复位），键4=SWB，键3=SWA，键1/2=d0。数码1/2=uaddr，3/4=IR，5/6=PC，7/8=BUS。

原理图的STEP直接接时序发生器的低有效复位端，S0固定为单周期。操作一个微周期，CLK1=0、STEP=0，设置数据/模式，稳定后STEP=1，再给CLK1至少5个完整脉冲，T1—T4执行一次，第5个脉冲结束该组节拍，然后CLK1=0、STEP=0，为下次做准备。CPU的RST1正常保持0，开始写/读/运行一段前置1再置0以回到起始PC/微地址。RST1与STEP用途和有效电平不同。

写程序，SWB/SWA=01，复位后先运行1个入口微周期，随后每个RAM字节保持d0，运行3个微周期完成写入与地址递增。读程序，SWB/SWA=00，复位后先运行1个入口微周期，每读1个地址运行3个微周期。执行，SWB/SWA=11，复位后把输入数据放在d0，继续逐微周期执行。第7次程序RAM[00..0B]应为00、10、0A、20、0B、30、0B、40、01、00、02、00，输入d0=01H，连续执行的前三个OUT为03H、05H、07H。原理图面板末两位显示BUS，观察OUT微程序时读取输出数据，需要保持显示OUT结果可使用下面的Verilog板级版本。

computer_base_board0102及computer_shift_board0102使用现有50MHz晶振G22，内部2000Hz节拍，对应debug版本接入SignalTap。键6=高有效reset，键7=continuous，键8=step，键4/3=swb/swa，键5=show_result。step每次0→1执行一组微周期，按下和释放都保持超过10ms，便于现有消抖电路识别。continuous=1持续运行，为0时完整结束当前微周期后停止。show_result=0时数码7/8显示BUS，=1时显示最近OUT结果，其余数码同上。写/读RAM仍按入口1次、每字节3次微周期操作，不能在continuous=1时手动改写每个字节。复位CPU保留已写RAM，重新配置FPGA后需重新写入。

shift80102单独演示移位，模式0，键8=clk、键7=enable、键6=m、键5=c0、键3/4=s[0/1]，J19拨码1=rst（高有效）。s=11装入、00清零、01左移、10右移，m=0循环移位、m=1从c0移入。数码1/2=q，cn接核心板LED1，亮灭极性不在引脚表中声明，以信号电平及板上标识为准。

第 8 次复杂程序用 [complex.asm](../../02-labs/08-programming/01-complex/complex.asm)。先令 X=01H，三次 OUT 应为 0CH、0DH、16H。调试时选择同名的 STP、Revision 及新生成的 SOF。

**移位表的歧义**。合并课件第 35 页的文字与数值不一致。独立仿真工程 8.3 取文字含义，启用时 00 保持。本目录保留板级实现，启用时 00 清零，关闭 enable 才保持。两种实现对装载、左右移位的约定一致。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

[基本机 SignalTap](computer_base_debug0102.stp) · [移位机 SignalTap](computer_shift_debug0102.stp) · [第 7 次写入表](../../02-labs/07-computer/) · [第 8 次程序](../../02-labs/08-programming/)

## computer_schematic_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `STEP` | AB6 | input | PIO7 · 按键8开关 |
| `CLK1` | Y7 | input | PIO6 · 按键7开关 |
| `RST1` | AA6 | input | PIO5 · 按键6开关 |
| `SWB` | Y1 | input | PIO3 · 按键4开关 |
| `SWA` | V1 | input | PIO2 · 按键3开关 |
| `d0[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d0[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d0[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d0[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d0[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d0[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d0[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d0[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
| `bus[0]` | AB16 | output | PIO40 · 数码管7，HEX |
| `bus[1]` | AA16 | output | PIO41 · 数码管7，HEX |
| `bus[2]` | U20 | output | PIO42 · 数码管7，HEX |
| `bus[3]` | AB18 | output | PIO43 · 数码管7，HEX |
| `bus[4]` | AA19 | output | PIO44 · 数码管8，HEX |
| `bus[5]` | AB19 | output | PIO45 · 数码管8，HEX |
| `bus[6]` | U21 | output | PIO46 · 数码管8，HEX |
| `bus[7]` | U22 | output | PIO47 · 数码管8，HEX |
| `PC[0]` | V11 | output | PIO32 · 数码管5，HEX |
| `PC[1]` | Y10 | output | PIO33 · 数码管5，HEX |
| `PC[2]` | AB14 | output | PIO34 · 数码管5，HEX |
| `PC[3]` | AA13 | output | PIO35 · 数码管5，HEX |
| `PC[4]` | T16 | output | PIO36 · 数码管6，HEX |
| `PC[5]` | AA15 | output | PIO37 · 数码管6，HEX |
| `PC[6]` | W17 | output | PIO38 · 数码管6，HEX |
| `PC[7]` | Y17 | output | PIO39 · 数码管6，HEX |
| `I[0]` | Y6 | output | PIO24 · 数码管3，HEX |
| `I[1]` | V6 | output | PIO25 · 数码管3，HEX |
| `I[2]` | Y8 | output | PIO26 · 数码管3，HEX |
| `I[3]` | W7 | output | PIO27 · 数码管3，HEX |
| `I[4]` | AB7 | output | PIO28 · 数码管4，HEX |
| `I[5]` | AA7 | output | PIO29 · 数码管4，HEX |
| `I[6]` | AB9 | output | PIO30 · 数码管4，HEX |
| `I[7]` | AA9 | output | PIO31 · 数码管4，HEX |
| `uaddr[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `uaddr[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `uaddr[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `uaddr[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `uaddr[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `uaddr[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `uaddr[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `uaddr[7]` | AA4 | output | PIO23 · 数码管2，HEX |

## computer_base_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk50` | G22 | input | CLK50 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `continuous` | Y7 | input | PIO6 · 按键7开关 |
| `step` | AB6 | input | PIO7 · 按键8开关 |
| `swb` | Y1 | input | PIO3 · 按键4开关 |
| `swa` | V1 | input | PIO2 · 按键3开关 |
| `show_result` | AB3 | input | PIO4 · 按键5开关 |
| `d0[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d0[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d0[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d0[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d0[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d0[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d0[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d0[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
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

## computer_shift_board0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk50` | G22 | input | CLK50 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `continuous` | Y7 | input | PIO6 · 按键7开关 |
| `step` | AB6 | input | PIO7 · 按键8开关 |
| `swb` | Y1 | input | PIO3 · 按键4开关 |
| `swa` | V1 | input | PIO2 · 按键3开关 |
| `show_result` | AB3 | input | PIO4 · 按键5开关 |
| `d0[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d0[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d0[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d0[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d0[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d0[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d0[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d0[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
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

## shift80102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk` | AB6 | input | PIO7 · 按键8开关 |
| `enable` | Y7 | input | PIO6 · 按键7开关 |
| `m` | AA6 | input | PIO5 · 按键6开关 |
| `c0` | AB3 | input | PIO4 · 按键5开关 |
| `s[0]` | V1 | input | PIO2 · 按键3开关 |
| `s[1]` | Y1 | input | PIO3 · 按键4开关 |
| `rst` | G4 | input | DOUT1 |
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
| `cn` | N22 | output | LED1 |

## computer_base_debug0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk50` | G22 | input | CLK50 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `continuous` | Y7 | input | PIO6 · 按键7开关 |
| `step` | AB6 | input | PIO7 · 按键8开关 |
| `swb` | Y1 | input | PIO3 · 按键4开关 |
| `swa` | V1 | input | PIO2 · 按键3开关 |
| `show_result` | AB3 | input | PIO4 · 按键5开关 |
| `d0[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d0[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d0[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d0[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d0[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d0[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d0[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d0[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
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

## computer_shift_debug0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk50` | G22 | input | CLK50 |
| `reset` | AA6 | input | PIO5 · 按键6开关 |
| `continuous` | Y7 | input | PIO6 · 按键7开关 |
| `step` | AB6 | input | PIO7 · 按键8开关 |
| `swb` | Y1 | input | PIO3 · 按键4开关 |
| `swa` | V1 | input | PIO2 · 按键3开关 |
| `show_result` | AB3 | input | PIO4 · 按键5开关 |
| `d0[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `d0[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `d0[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `d0[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `d0[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `d0[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `d0[6]` | P1 | input | PIO14 · 按键2 HEX，在D8-D5显示 |
| `d0[7]` | N2 | input | PIO15 · 按键2 HEX，在D8-D5显示 |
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
