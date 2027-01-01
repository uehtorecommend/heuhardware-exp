# 2.6　寄存器 · 上升沿采样

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-register/)

**选做 · Verilog**　顶层 `reg8_v0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [reg8_v0102.qpf](reg8_v0102.qpf)，查看[顶层设计](reg8_v0102.v)和[工程设置](reg8_v0102.qsf)。
2. 打开模块，确认寄存器写入只由 clock 上升沿触发。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 先找 50 ns 和 150 ns 两个上升沿，再读这两个时刻之前的 d。

纯 Verilog 寄存器在第一次写入之前可能显示 X。请从第一个上升沿开始对照。

## 短于采样间隔的数据可能被跳过

![短于采样间隔的数据可能被跳过](wave.svg)

75 ns 出现 23，140 ns 已经换成 34。没有上升沿采到 23，所以 q 直接由 12 变成 34。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_6)

**验收要点**　在相邻两个上升沿之间追踪 23H，解释为什么输入出现过这个值，输出却没有。

- [85 ns](../../../04-tools/waves.html#2_6~85)　时钟已处于高电平，d 改变后 q 仍保留哪个值？　`clock · d · q`
- [155 ns](../../../04-tools/waves.html#2_6~155)　从上升沿向左看，哪组数据赶在采样前替换了 23H？　`clock · d · q`

**自己试**　在工程副本中改用下降沿采样，预测 100 ns 前后的 q，再与原波形比较。

**对照资料**　[第 2 次课 · 第 41–42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=41)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若希望采到每个数据，数据至少要在哪些时刻保持稳定？</summary>

每份数据至少要跨过一次有效上升沿，且采样沿前后需留稳定时间。实际要求由器件的建立与保持时间决定。

</details>

## 上板前

请到 [reg8_v0102 对应的板级工程](../../../03-board/02-register/) 选择 Revision `reg8_v0102`，再核对[引脚表](../../../03-board/02-register/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
