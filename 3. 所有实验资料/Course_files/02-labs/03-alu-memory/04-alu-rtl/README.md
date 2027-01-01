# 3.4　ALU · 48 组输入

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-alu/)

**选做 · Verilog**　顶层 `alu181_80102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [alu181_80102.qpf](alu181_80102.qpf)，查看[顶层设计](alu181_80102.v)和[工程设置](alu181_80102.qsf)。
2. 把两个 case 分支分开读。逻辑结果由 s 决定，算术结果使用 9 位中间量并考虑低有效 cn。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 每个 s 保持 100 ns。0–1600 ns 看逻辑，之后两轮分别取 cn=0 和 cn=1。

## 先做逻辑，再换进位重复算术

![先做逻辑，再换进位重复算术](wave.svg)

2550 ns 时 m=0、cn=0、s=9，f=04。4150 ns 同样做加法，cn 改为 1，f=03。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_4)

**验收要点**　用 Verilog 版的两组分支对照功能表，重点看模式位怎样改变运算。

- [650 ns](../../../04-tools/waves.html#3_4~650)　固定 s 为 6，按位写出逻辑运算的结果。　`m · s · a · b · f`
- [2250 ns](../../../04-tools/waves.html#3_4~2250)　切到算术档，查 cn 为 0 的一列，解释八位结果为何是 FF。　`m · s · cn · f · carry`

**自己试**　保持 s 为 6，在纸上预测 cn 改为 1 后的算术结果，自己找出对应波形。

**对照资料**　[第 3 次课 · 第 9–10 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=9)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把 a 换为 FF、b 换为 01，观察 carry 和 cn8 的关系。</summary>

算术加法取 s=9、m=0、cn=1。FF+01=100H，低八位 f=00，carry=1，cn8=0。

</details>

## 上板前

请到 [alu181_80102 对应的板级工程](../../../03-board/03-alu/) 选择 Revision `alu181_80102`，再核对[引脚表](../../../03-board/03-alu/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
