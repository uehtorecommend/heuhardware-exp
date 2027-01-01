# 1.3　八选一选择器 · 数据选择

[第 1 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/01-二选一选择器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/01-mux/)

**选做 · Verilog**　顶层 `mux8_80102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [mux8_80102.qpf](mux8_80102.qpf)，查看[顶层设计](mux8_80102.v)和[工程设置](mux8_80102.qsf)。
2. 给 d0 至 d7 固定赋值 10H 至 17H。先选中其中一路，再读 y。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 每 200 ns 让 sel 加 1。把 sel 和 y 改为十六进制显示。

## 连续编号方便发现接反

![连续编号方便发现接反](wave.svg)

1050 ns 时 sel=5，d5 与 y 均为 15H。选择码每次增加 1，输出也增加 1。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#1_3)

**验收要点**　把 3 位的 sel 和 8 位的 y 分开读。怎样证明输出依次增大是选通的结果？

- [50 ns](../../../04-tools/waves.html#1_3~50)　先看编号从哪一路开始，记下首路数据的高四位。　`sel · d0 · d7 · y`
- [1550 ns](../../../04-tools/waves.html#1_3~1550)　选到末路时，y 的高、低四位分别来自哪里？　`sel · d0 · d7 · y`

**自己试**　在工程副本中让 sel 按 7、0、5 的次序跳选，先画出 y 再验证。

**对照资料**　[第 1 次课 · 第 33 页](../../../../课堂PPT/01-二选一选择器.pdf#page=33)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　只交换 d1 和 d2 的输入值，预测哪两个时间段的 y 会互换。</summary>

sel=1 和 2 的区间会互换，即 200–400 ns 与 400–600 ns。其余六路不受影响。

</details>

## 上板前

请到 [mux8_8_board0102 对应的板级工程](../../../03-board/01-mux/) 选择 Revision `mux8_8_board0102`，再核对[引脚表](../../../03-board/01-mux/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
