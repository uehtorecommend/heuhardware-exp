# 运算器上板操作

[返回板卡目录](../README.md) · [打开 ALU0102.qpf](ALU0102.qpf) · [完整引脚表](pins.csv)

先选 `Project → Revisions`，再选表中的配置。每个配置已经有自己的顶层、引脚和时序约束。模式号在 KX-CDS 实验台上设置。

| Revision 与引脚配置 | 面板模式 | 引脚数 | 时序约束 | 对应仿真 |
|---|---:|---:|---|---|
| [ALU0102](ALU0102.qsf) | 1 | 32 | [SDC](constraints/board_io/ALU0102.sdc) | [3.1 两片 74181 级联的 8 位 ALU](../../02-labs/03-alu-memory/01-alu/) |
| [alu181_80102](alu181_80102.qsf) | 1 | 33 | [SDC](constraints/board_io/alu181_80102.sdc) | [3.4 ALU · 48 组输入](../../02-labs/03-alu-memory/04-alu-rtl/) |

## 面板操作

模式1。键1/2输入A，键3/4输入B，各组前一个键是低4位。键7=M，键8=CN，J19拨码1—4分别为S[0]—S[3]。数码5/6显示F，LED1显示原CN4/Verilog版cn8，LED2显示AEQB，Verilog版额外LED3显示carry。M、CN及进位极性以课件181功能表为准，不把CN与carry视为同一信号。该电路是组合逻辑，改变操作数和控制后读取稳定结果。

课件第 20、24 页采用左下十芯口。DOUT1 至 DOUT4 依次是 G4、H4、J4、J3。如果插到另一组接口，先改约束再编译。

## 编译与检查

1. 先对照下表检查端口方向和板卡型号 `EP4CE55F23C8`。如需接跳线，先关闭电源。
2. 用 `Processing → Start Compilation` 生成当前配置的 `output_files/<Revision>/<Revision>.sof`。打开 `Tools → Programmer`，使用 JTAG 和对应下载器，检查器件链后再配置。
3. 手动操作时先停时钟，设置输入并等至少 1 ms，再给需要的时钟边沿。手动时钟建议不超过 1 kHz。时钟源或连续运行的配置按上文设置。

## ALU0102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `A[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `A[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `A[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `A[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `A[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `A[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `A[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `A[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `B[0]` | U2 | input | PIO8 · 按键3 HEX，在数码管3显示 |
| `B[1]` | W2 | input | PIO9 · 按键3 HEX，在数码管3显示 |
| `B[2]` | AA3 | input | PIO10 · 按键3 HEX，在数码管3显示 |
| `B[3]` | AB5 | input | PIO11 · 按键3 HEX，在数码管3显示 |
| `B[4]` | W6 | input | PIO12 · 按键4 HEX，在数码管4显示 |
| `B[5]` | W8 | input | PIO13 · 按键4 HEX，在数码管4显示 |
| `B[6]` | P1 | input | PIO14 · 按键4 HEX，在数码管4显示 |
| `B[7]` | N2 | input | PIO15 · 按键4 HEX，在数码管4显示 |
| `F[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `F[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `F[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `F[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `F[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `F[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `F[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `F[7]` | AA4 | output | PIO23 · 数码管6，HEX |
| `M` | P2 | input | PIO48 · 按键7开关 |
| `CN` | M2 | input | PIO49 · 按键8开关 |
| `CN4` | V11 | output | PIO32 · LED D1 |
| `AEQB` | Y10 | output | PIO33 · LED D2 |
| `S[0]` | G4 | input | DOUT1 |
| `S[1]` | H4 | input | DOUT2 |
| `S[2]` | J4 | input | DOUT3 |
| `S[3]` | J3 | input | DOUT4 |

## alu181_80102

| 信号 | FPGA 引脚 | 方向 | 面板或接口 |
|---|---|---|---|
| `a[0]` | N1 | input | PIO0 · 按键1 HEX，在数码管1显示 |
| `a[1]` | R1 | input | PIO1 · 按键1 HEX，在数码管1显示 |
| `a[2]` | V1 | input | PIO2 · 按键1 HEX，在数码管1显示 |
| `a[3]` | Y1 | input | PIO3 · 按键1 HEX，在数码管1显示 |
| `a[4]` | AB3 | input | PIO4 · 按键2 HEX，在数码管2显示 |
| `a[5]` | AA6 | input | PIO5 · 按键2 HEX，在数码管2显示 |
| `a[6]` | Y7 | input | PIO6 · 按键2 HEX，在数码管2显示 |
| `a[7]` | AB6 | input | PIO7 · 按键2 HEX，在数码管2显示 |
| `b[0]` | U2 | input | PIO8 · 按键3 HEX，在数码管3显示 |
| `b[1]` | W2 | input | PIO9 · 按键3 HEX，在数码管3显示 |
| `b[2]` | AA3 | input | PIO10 · 按键3 HEX，在数码管3显示 |
| `b[3]` | AB5 | input | PIO11 · 按键3 HEX，在数码管3显示 |
| `b[4]` | W6 | input | PIO12 · 按键4 HEX，在数码管4显示 |
| `b[5]` | W8 | input | PIO13 · 按键4 HEX，在数码管4显示 |
| `b[6]` | P1 | input | PIO14 · 按键4 HEX，在数码管4显示 |
| `b[7]` | N2 | input | PIO15 · 按键4 HEX，在数码管4显示 |
| `f[0]` | U1 | output | PIO16 · 数码管5，HEX |
| `f[1]` | R2 | output | PIO17 · 数码管5，HEX |
| `f[2]` | W1 | output | PIO18 · 数码管5，HEX |
| `f[3]` | V2 | output | PIO19 · 数码管5，HEX |
| `f[4]` | AA1 | output | PIO20 · 数码管6，HEX |
| `f[5]` | Y2 | output | PIO21 · 数码管6，HEX |
| `f[6]` | AA5 | output | PIO22 · 数码管6，HEX |
| `f[7]` | AA4 | output | PIO23 · 数码管6，HEX |
| `m` | P2 | input | PIO48 · 按键7开关 |
| `cn` | M2 | input | PIO49 · 按键8开关 |
| `cn8` | V11 | output | PIO32 · LED D1 |
| `aeqb` | Y10 | output | PIO33 · LED D2 |
| `carry` | AB14 | output | PIO34 · LED D3 |
| `s[0]` | G4 | input | DOUT1 |
| `s[1]` | H4 | input | DOUT2 |
| `s[2]` | J4 | input | DOUT3 |
| `s[3]` | J3 | input | DOUT4 |
