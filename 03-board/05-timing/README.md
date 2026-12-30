# 节拍发生器上板操作

[返回板卡目录](../README.md) · [打开 Timing0102.qpf](Timing0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [Timing0102](Timing0102.qsf) | 5 | 7 | [SDC](constraints/board_io/Timing0102.sdc) | [5.1 单步与连续节拍](../../02-labs/05-timing-address/01-timing/) |
| [timing40102](timing40102.qsf) | 5 | 12 | [SDC](constraints/board_io/timing40102.sdc) | [5.3 四相节拍与单步请求](../../02-labs/05-timing-address/03-timing-rtl/) |

## 面板操作

两个版本都使用模式5，但复位极性不同。原理图Timing0102，键3=CLK1，键7=RST1（0复位、1释放），键5=S0（1连续、0单周期），LED4/3/2/1=T1/T2/T3/T4。单周期重新开始时，停止CLK1并再次复位RST1。切换S0时先停止时钟并复位。

timing40102，键3=clk，键7=rst（1复位），键5=continuous，键1=tick使能，键2=step请求。复位后，tick=1且continuous=1时连续产生节拍，continuous=0时，给step一个0→1请求并继续提供clk，完成一组T1—T4后停下。tick=0会暂停推进。LED5=busy，LED6/7=phase[0/1]。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## Timing0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `CLK1` | V1 | input | PIO2 · 按键3开关 |
| `RST1` | Y7 | input | PIO6 · 按键7开关 |
| `S0` | AB3 | input | PIO4 · 按键5开关 |
| `T1` | AB5 | output | PIO11 · LED D4 |
| `T2` | AA3 | output | PIO10 · LED D3 |
| `T3` | W2 | output | PIO9 · LED D2 |
| `T4` | U2 | output | PIO8 · LED D1 |

## timing40102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clk` | V1 | input | PIO2 · 按键3开关 |
| `rst` | Y7 | input | PIO6 · 按键7开关 |
| `continuous` | AB3 | input | PIO4 · 按键5开关 |
| `tick` | N1 | input | PIO0 · 按键1开关 |
| `step` | R1 | input | PIO1 · 按键2开关 |
| `t[0]` | AB5 | output | PIO11 · LED D4 |
| `t[1]` | AA3 | output | PIO10 · LED D3 |
| `t[2]` | W2 | output | PIO9 · LED D2 |
| `t[3]` | U2 | output | PIO8 · LED D1 |
| `busy` | W6 | output | PIO12 · LED D5 |
| `phase[0]` | W8 | output | PIO13 · LED D6 |
| `phase[1]` | P1 | output | PIO14 · LED D7 |
