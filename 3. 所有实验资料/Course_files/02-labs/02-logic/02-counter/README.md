# 2.2　8 位加法计数器

**PPT 要求**　用 lpm_counter 分别验证并行置数、计数和清零，结合波形说明功能。

[PPT 第 30 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=30) · [PPT 第 16 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=16) · [PPT 第 42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=42)

**对照提示**　另看 165 ns 的置数，别只截取正常计数段。

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-counter/)

**必做 · BDF + VHDL**　顶层 `LabCounter0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [LabCounter0102.qpf](LabCounter0102.qpf)，查看[顶层设计](LabCounter0102.bdf)和[工程设置](LabCounter0102.qsf)。
2. 打开顶层 BDF 并双击计数器符号。看 VHDL 中 8 位向上计数和 aclr、aload 两个异步端口。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 先复位，160 ns 置数 FA，180 ns 撤销置数。继续输入 20 ns 周期时钟，320 ns 同时置位清零与装载。

本例在非采样沿附近切换异步控制，便于区分清零、置数、计数和溢出。

## 装入 FA，数到 FF 再回到 00

![装入 FA，数到 FF 再回到 00](wave.svg)

160 ns 不等时钟就装入 FA。270 ns 到 FF，290 ns 回到 00。320 ns 同时请求装载和清零，q 为 00。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_2)

**验收要点**　同样是 q 回到 00H，怎样区分计数溢出和异步清零？

- [295 ns](../../../04-tools/waves.html#2_2~295)　向前看一拍，找出从 FFH 变为 00H 的时钟沿。　`clock · aclr · aload · q`
- [325 ns](../../../04-tools/waves.html#2_2~325)　清零和置数同时有效，哪一项决定了此时的 q？　`clock · aclr · aload · data · q`

**自己试**　在工程副本中只去掉 320 至 340 ns 的清零脉冲，比较两处读数。

**对照资料**　[第 2 次课 · 第 16 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=16) · [第 2 次课 · 第 30 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=30)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把起始值换成 FC，到首次回零还需要几个上升沿？</summary>

FC → FD → FE → FF → 00，需要 4 个上升沿。异步置数本身不算一次计数。

</details>

## 上板前

请到 [LabCounter0102 对应的板级工程](../../../03-board/02-counter/) 选择 Revision `LabCounter0102`，再核对[引脚表](../../../03-board/02-counter/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
