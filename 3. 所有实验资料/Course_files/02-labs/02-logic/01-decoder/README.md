# 2.1　2-4 译码器

**PPT 要求**　用门电路搭译码器，遍历 BA 的四种组合，逐项核对 F3～F0。

[PPT 第 12 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=12) · [PPT 第 8 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=8) · [PPT 第 42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=42)

**对照提示**　第 2 次课的三个电路分别建工程，自己设计仿真输入。

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-decoder/)

**必做 · BDF**　顶层 `decoder240102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [decoder240102.qpf](decoder240102.qpf)，查看[顶层设计](decoder240102.bdf)和[工程设置](decoder240102.qsf)。
2. 在 BDF 里从反相器追到各与门，按 B 为高位、A 为低位写出四项最小项。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. A 每 100 ns 翻转一次，B 每 200 ns 翻转一次。逐段核对 F0 至 F3。

## BA 的值决定哪一根输出为高

![BA 的值决定哪一根输出为高](wave.svg)

255 ns 时 BA=10，只有 F2 为 1。任一稳定时刻四个输出中应恰好有一个高电平。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_1)

**验收要点**　固定高位 B，沿着 A 和它的反相信号，找出分别控制 F2、F3 的两条支路。

- [255 ns](../../../04-tools/waves.html#2_1~255)　BA 为二进制 10 时，哪只与门需要接入反相后的 A？　`B · A · F2 · F3`
- [355 ns](../../../04-tools/waves.html#2_1~355)　只改变 A，指出原来的高电平为什么会消失。　`B · A · F2 · F3`

**自己试**　在纸上画出 B 为 0 时负责译码的另两只与门，标清反相器接在哪一端。

**对照资料**　[第 2 次课 · 第 6 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=6) · [第 2 次课 · 第 8 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=8)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　如果 F1 和 F2 的顺序颠倒，先检查输入位序还是输出反相？</summary>

先按 BA 核对 A、B 的权重和 F1、F2 的走线。若只交换这两项而每次仍仅一位为高，首先怀疑位序。整体反相会让三位同时为高。

</details>

## 上板前

请到 [decoder240102 对应的板级工程](../../../03-board/02-decoder/) 选择 Revision `decoder240102`，再核对[引脚表](../../../03-board/02-decoder/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
