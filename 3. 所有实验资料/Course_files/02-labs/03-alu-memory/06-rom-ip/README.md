# 3.6　ROM · 单端口 IP

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-rom/)

**选做 · Verilog + IP**　顶层 `rom_1port_ip0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [rom_1port_ip0102.qpf](rom_1port_ip0102.qpf)，查看[顶层设计](rom_1port_ip0102.v)和[工程设置](rom_1port_ip0102.qsf)。
2. 打开 mem/ip_rom.mif，先确定本 IP 输出是 8 位。第一项为 A5，最后一项为 8A。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 先读完 64 个地址，再在 6400–6800 ns 拉低 clken，同时继续改变地址。

本工程使用的程序或初始化文件包括 [ip_rom.mif](mem/ip_rom.mif)。

使用 Intel 存储器 IP。完整扫过 64 个地址后，额外测试时钟使能为低时输出保持。

## 关闭时钟使能，输出暂时保持

![关闭时钟使能，输出暂时保持](wave.svg)

6350 ns 后的 8A 一直保持到使能恢复。6850 ns 上升沿后，地址 00 才重新读到 A5。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_6)

**验收要点**　本扩展改用八位 ROM，增加时钟使能。比较同一地址在两种使能状态下的输出。

- [350.001 ns](../../../04-tools/waves.html#3_6~350.001)　对照 ip_rom.mif，记下地址 03 正常读出时的值。　`clock · clken · address · q`
- [6750.001 ns](../../../04-tools/waves.html#3_6~6750.001)　又到 03，时钟也有上升沿。向前追查 q 最后一次更新时的地址。　`clock · clken · address · q`

**自己试**　在副本中把 clken 的恢复时间提前到 6700 ns，预测并验证下一拍的 q。

**对照资料**　[第 3 次课 · 第 29–30 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=29)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　如果只观察 address 而忽略 clken，会误判成哪类故障？</summary>

会误以为地址线断开或 ROM 没有变化。实际在 clken=0 时地址没有被有效采样。

</details>

## 上板前

请到 [rom_1port_ip0102 对应的板级工程](../../../03-board/03-rom/) 选择 Revision `rom_1port_ip0102`，再核对[引脚表](../../../03-board/03-rom/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
