# 读写存储器上板操作

[返回板卡目录](../README.md) · [打开 RAM0102.qpf](RAM0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [RAM0102](RAM0102.qsf) | 1 | 26 | [SDC](constraints/board_io/RAM0102.sdc) | [3.3 256 × 8 位 RAM](../../02-labs/03-alu-memory/03-ram/) |
| [ram256x80102](ram256x80102.qsf) | 1 | 26 | [SDC](constraints/board_io/ram256x80102.sdc) | [3.7 RAM · 先读后写](../../02-labs/03-alu-memory/07-ram-rtl/) |
| [ram_1port_ip0102](ram_1port_ip0102.qsf) | 1 | 27 | [SDC](constraints/board_io/ram_1port_ip0102.sdc) | [3.8 RAM · 单端口 IP](../../02-labs/03-alu-memory/08-ram-ip/) |

## 面板操作

模式1。键1/2为data，键3/4为address，键7为写使能，键8为时钟。写入，时钟=0，设置address/data，写使能=1，稳定后给一个上升沿。读出，时钟=0，写使能=0，设置address，再给一个上升沿，观察数码5/6。IP版本还需J19拨码1(clken)=1。复位/重新下载后的RAM初值不要当作已写入程序，按实验步骤先写再读。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## RAM0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | M2 | input | PIO49 · 按键8开关 |
| `we` | P2 | input | PIO48 · 按键7开关 |
| `address[0]` | U2 | input | PIO8 · 按键3 HEX，在数码管3显示 |
| `address[1]` | W2 | input | PIO9 · 按键3 HEX，在数码管3显示 |
| `address[2]` | AA3 | input | PIO10 · 按键3 HEX，在数码管3显示 |
| `address[3]` | AB5 | input | PIO11 · 按键3 HEX，在数码管3显示 |
| `address[4]` | W6 | input | PIO12 · 按键4 HEX，在数码管4显示 |
| `address[5]` | W8 | input | PIO13 · 按键4 HEX，在数码管4显示 |
| `address[6]` | P1 | input | PIO14 · 按键4 HEX，在数码管4显示 |
| `address[7]` | N2 | input | PIO15 · 按键4 HEX，在数码管4显示 |
| `data[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `data[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `data[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `data[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `data[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `data[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `data[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `data[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `q[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管6，HEX |

## ram256x80102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | M2 | input | PIO49 · 按键8开关 |
| `wren` | P2 | input | PIO48 · 按键7开关 |
| `address[0]` | U2 | input | PIO8 · 按键3 HEX，在数码管3显示 |
| `address[1]` | W2 | input | PIO9 · 按键3 HEX，在数码管3显示 |
| `address[2]` | AA3 | input | PIO10 · 按键3 HEX，在数码管3显示 |
| `address[3]` | AB5 | input | PIO11 · 按键3 HEX，在数码管3显示 |
| `address[4]` | W6 | input | PIO12 · 按键4 HEX，在数码管4显示 |
| `address[5]` | W8 | input | PIO13 · 按键4 HEX，在数码管4显示 |
| `address[6]` | P1 | input | PIO14 · 按键4 HEX，在数码管4显示 |
| `address[7]` | N2 | input | PIO15 · 按键4 HEX，在数码管4显示 |
| `data[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `data[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `data[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `data[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `data[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `data[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `data[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `data[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `q[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管6，HEX |

## ram_1port_ip0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `clock` | M2 | input | PIO49 · 按键8开关 |
| `wren` | P2 | input | PIO48 · 按键7开关 |
| `address[0]` | U2 | input | PIO8 · 按键3 HEX，在数码管3显示 |
| `address[1]` | W2 | input | PIO9 · 按键3 HEX，在数码管3显示 |
| `address[2]` | AA3 | input | PIO10 · 按键3 HEX，在数码管3显示 |
| `address[3]` | AB5 | input | PIO11 · 按键3 HEX，在数码管3显示 |
| `address[4]` | W6 | input | PIO12 · 按键4 HEX，在数码管4显示 |
| `address[5]` | W8 | input | PIO13 · 按键4 HEX，在数码管4显示 |
| `address[6]` | P1 | input | PIO14 · 按键4 HEX，在数码管4显示 |
| `address[7]` | N2 | input | PIO15 · 按键4 HEX，在数码管4显示 |
| `data[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `data[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `data[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `data[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `data[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `data[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `data[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `data[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `q[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `q[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `q[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `q[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `q[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `q[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `q[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `q[7]` | AA4 | output | PIO23 · 数码管6，HEX |
| `clken` | G4 | input | DOUT1 |
