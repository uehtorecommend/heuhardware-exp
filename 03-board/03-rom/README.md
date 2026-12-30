# 只读存储器上板操作

[返回板卡目录](../README.md) · [打开 ROM0102.qpf](ROM0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [ROM0102](ROM0102.qsf) | 0 | 31 | [SDC](constraints/board_io/ROM0102.sdc) | [3.2 64 × 24 位 ROM](../../02-labs/03-alu-memory/02-rom/) |
| [rom64x240102](rom64x240102.qsf) | 0 | 31 | [SDC](constraints/board_io/rom64x240102.sdc) | [3.5 ROM · 读微代码](../../02-labs/03-alu-memory/05-rom-rtl/) |
| [rom_1port_ip0102](rom_1port_ip0102.qsf) | 0 | 16 | [SDC](constraints/board_io/rom_1port_ip0102.sdc) | [3.6 ROM · 单端口 IP](../../02-labs/03-alu-memory/06-rom-ip/) |

## 面板操作

模式0。地址低4位来自键1，高2位来自键2的低2位。键8产生时钟上升沿后读取q。ROM0102与rom64x240102，输出24位，占数码1—6，IP例程输出8位，占数码1/2。IP例程另有键7=clken，读取时设为1。初始化文件在工程根目录或 mem 子目录。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## ROM0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `address[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `address[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `address[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `address[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `address[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `address[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `q[8]` | Y6 | output | PIO24 · 数码管3，HEX |
| `q[9]` | V6 | output | PIO25 · 数码管3，HEX |
| `q[10]` | Y8 | output | PIO26 · 数码管3，HEX |
| `q[11]` | W7 | output | PIO27 · 数码管3，HEX |
| `q[12]` | AB7 | output | PIO28 · 数码管4，HEX |
| `q[13]` | AA7 | output | PIO29 · 数码管4，HEX |
| `q[14]` | AB9 | output | PIO30 · 数码管4，HEX |
| `q[15]` | AA9 | output | PIO31 · 数码管4，HEX |
| `q[16]` | V11 | output | PIO32 · 数码管5，HEX |
| `q[17]` | Y10 | output | PIO33 · 数码管5，HEX |
| `q[18]` | AB14 | output | PIO34 · 数码管5，HEX |
| `q[19]` | AA13 | output | PIO35 · 数码管5，HEX |
| `q[20]` | T16 | output | PIO36 · 数码管6，HEX |
| `q[21]` | AA15 | output | PIO37 · 数码管6，HEX |
| `q[22]` | W17 | output | PIO38 · 数码管6，HEX |
| `q[23]` | Y17 | output | PIO39 · 数码管6，HEX |

## rom64x240102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `address[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `address[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `address[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `address[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `address[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `address[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `q[8]` | Y6 | output | PIO24 · 数码管3，HEX |
| `q[9]` | V6 | output | PIO25 · 数码管3，HEX |
| `q[10]` | Y8 | output | PIO26 · 数码管3，HEX |
| `q[11]` | W7 | output | PIO27 · 数码管3，HEX |
| `q[12]` | AB7 | output | PIO28 · 数码管4，HEX |
| `q[13]` | AA7 | output | PIO29 · 数码管4，HEX |
| `q[14]` | AB9 | output | PIO30 · 数码管4，HEX |
| `q[15]` | AA9 | output | PIO31 · 数码管4，HEX |
| `q[16]` | V11 | output | PIO32 · 数码管5，HEX |
| `q[17]` | Y10 | output | PIO33 · 数码管5，HEX |
| `q[18]` | AB14 | output | PIO34 · 数码管5，HEX |
| `q[19]` | AA13 | output | PIO35 · 数码管5，HEX |
| `q[20]` | T16 | output | PIO36 · 数码管6，HEX |
| `q[21]` | AA15 | output | PIO37 · 数码管6，HEX |
| `q[22]` | W17 | output | PIO38 · 数码管6，HEX |
| `q[23]` | Y17 | output | PIO39 · 数码管6，HEX |

## rom_1port_ip0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | AB6 | input | PIO7 · 按键8开关 |
| `address[0]` | U2 | input | PIO8 · 按键1 HEX，在D4-D1显示 |
| `address[1]` | W2 | input | PIO9 · 按键1 HEX，在D4-D1显示 |
| `address[2]` | AA3 | input | PIO10 · 按键1 HEX，在D4-D1显示 |
| `address[3]` | AB5 | input | PIO11 · 按键1 HEX，在D4-D1显示 |
| `address[4]` | W6 | input | PIO12 · 按键2 HEX，在D8-D5显示 |
| `address[5]` | W8 | input | PIO13 · 按键2 HEX，在D8-D5显示 |
| `q[0]` | U1 | output | PIO16 · 数码管1，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管1，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管1，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管1，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管2，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管2，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管2，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管2，HEX |
| `clken` | Y7 | input | PIO6 · 按键7开关 |
