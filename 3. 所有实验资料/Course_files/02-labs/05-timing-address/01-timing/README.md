# 5.1　单步与连续节拍

**PPT 要求**　分别仿真单步和连续运行，结合电路解释一轮节拍后为何停止或继续，再上板演示。

[PPT 第 10 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=10) · [PPT 第 17 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=17) · [PPT 第 36 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=36)

**对照提示**　比较 T4 结束后的下一个时钟沿。

[第 5 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/05-时序与PC-AR.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/05-timing/)

**必做 · BDF**　顶层 `Timing0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [Timing0102.qpf](Timing0102.qpf)，查看[顶层设计](Timing0102.bdf)和[工程设置](Timing0102.qsf)。
2. 先看复位端 RST1 的反相标记。让它为 0，再释放到 1。S0=0 时只发一组节拍。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 在 150、250、350、450 ns 看 T1 至 T4 依次置位。1000 ns 进入连续模式，查看第二组 T4 后的变化。

框图的 RST1 低有效。5.3 的 rst 高有效。

## 单步停在一轮，连续模式自动回到 T1

![单步停在一轮，连续模式自动回到 T1](wave.svg)

单步时 T4 在 550 ns 结束，此后有空闲区。连续时 1350 ns 进入 T4，1450 ns 立即回到 T1。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#5_1)

**验收要点**　从每组 T1 开始数到第五个上升沿，比较 T4 结束后两种反馈通路的作用。

- [555 ns](../../../04-tools/waves.html#5_1~555)　单步运行完四拍，怎样从 RST1 排除复位导致的停顿？　`CLK1 · RST1 · S0 · T4 · T1`
- [1455 ns](../../../04-tools/waves.html#5_1~1455)　连续运行时，T4 的下降沿与下一组 T1 有什么关系？　`CLK1 · RST1 · S0 · T4 · T1`

**自己试**　在纸上从 2500 ns 释放复位起，标出最后一组四个节拍的起点。

**对照资料**　[第 5 次课 · 第 13–14 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=13) · [第 5 次课 · 第 17 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=17)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　哪根控制线决定是否自动进入下一组？如果保持复位，T1 会怎样？</summary>

S0 决定单次或连续。RST1 保持低电平时处于复位，T1 不会启动。

</details>

## 上板前

请到 [Timing0102 对应的板级工程](../../../03-board/05-timing/) 选择 Revision `Timing0102`，再核对[引脚表](../../../03-board/05-timing/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
