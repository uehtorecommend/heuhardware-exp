# 译码器上板操作

[返回板卡目录](../README.md) · [打开 decoder240102.qpf](decoder240102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [decoder240102](decoder240102.qsf) | 5 | 6 | [SDC](constraints/board_io/decoder240102.sdc) | [2.1 2-4 译码器](../../02-labs/02-logic/01-decoder/) |
| [decoder24_v0102](decoder24_v0102.qsf) | 5 | 6 | [SDC](constraints/board_io/decoder24_v0102.sdc) | [2.4 2-4 译码器](../../02-labs/02-logic/04-decoder-rtl/) |

## 面板操作

模式5。键1为A/ba[0]，键2为B/ba[1]。按BA=00、01、10、11依次操作，对应F0、F1、F2、F3单独为1。两个版本的端口名称不同，引脚设置已分别保存。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## decoder240102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `A` | N1 | input | PIO0 · 按键1开关 |
| `B` | R1 | input | PIO1 · 按键2开关 |
| `F0` | U2 | output | PIO8 · LED D1 |
| `F1` | W2 | output | PIO9 · LED D2 |
| `F2` | AA3 | output | PIO10 · LED D3 |
| `F3` | AB5 | output | PIO11 · LED D4 |

## decoder24_v0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `ba[0]` | N1 | input | PIO0 · 按键1开关 |
| `ba[1]` | R1 | input | PIO1 · 按键2开关 |
| `f[0]` | U2 | output | PIO8 · LED D1 |
| `f[1]` | W2 | output | PIO9 · LED D2 |
| `f[2]` | AA3 | output | PIO10 · LED D3 |
| `f[3]` | AB5 | output | PIO11 · LED D4 |
