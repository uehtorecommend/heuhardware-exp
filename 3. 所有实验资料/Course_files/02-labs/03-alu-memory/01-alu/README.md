# 3.1　两片 74181 级联的 8 位 ALU

**PPT 要求**　用本组数据仿真 32 种功能的 48 种情况，任选 5 种手算对照，再上板演示。

[PPT 第 10 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=10) · [PPT 第 9 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=9)

**对照提示**　A、B 分别取两位组员的学号末两位，按本组数据重新计算。

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-alu/)

**必做 · BDF**　顶层 `ALU0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [ALU0102.qpf](ALU0102.qpf)，查看[顶层设计](ALU0102.bdf)和[工程设置](ALU0102.qsf)。
2. 从低四位的进位输出追到高四位的输入，找出 M、CN 和共用的 S[3..0]。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 固定 A=01、B=02，S 每 20 ns 加 1。先读 190 ns，再跳到 510 ns 比较同一运算的进位输入。

独立 ALU 与控制器里的 ALU 端口不完全相同。这里对照每个时间窗的 F，判断比较和进位时另外查看该片的接线。

## 两片 74181 如何完成八位加法

![两片 74181 如何完成八位加法](wave.svg)

M=0、S=9 时做加法。190 ns 的 CN=1，F=03。510 ns 的 CN=0，F=04。这里 CN 低有效。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_1)

**验收要点**　固定 A、B 和加法功能，分清外部进位输入与两片之间的进位。

- [190 ns](../../../04-tools/waves.html#3_1~190)　看 S 为 9 的算术档，记下 F 和末级进位端。　`M · S · CN · F · CN4`
- [510 ns](../../../04-tools/waves.html#3_1~510)　只改变 CN，结果差多少？查表判断哪个电平带入进位。　`M · S · CN · F · CN4`

**自己试**　在副本中设 A 为 0F、B 为 01，先分两组四位手算，再核对高四位。

**对照资料**　[第 3 次课 · 第 7 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=7) · [第 3 次课 · 第 9–10 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=9)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　在 770 ns 和 870 ns 分别检查异或与按位与。为什么 AEQB 不能当作普通的八位相等判断？</summary>

770 ns 时异或为 03H，870 ns 时按位与为 00H。框图的 AEQB 由两片 74181 的比较相关输出经过 OR2 合成，不能直接按 a==b 使用。

</details>

## 上板前

请到 [ALU0102 对应的板级工程](../../../03-board/03-alu/) 选择 Revision `ALU0102`，再核对[引脚表](../../../03-board/03-alu/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
