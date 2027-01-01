# 1.1　二选一选择器

**PPT 要求**　用 VHDL 设计二选一选择器，仿真两种选择状态，再上板验证。

[PPT 第 3 页](../../../../课堂PPT/01-二选一选择器.pdf#page=3) · [PPT 第 4 页](../../../../课堂PPT/01-二选一选择器.pdf#page=4) · [PPT 第 28 页](../../../../课堂PPT/01-二选一选择器.pdf#page=28)

**对照提示**　对照真值表，说明 s 选通 a 或 b 时 y 的变化。

[第 1 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/01-二选一选择器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/01-mux/)

**必做 · VHDL**　顶层 `mux21a0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [mux21a0102.qpf](mux21a0102.qpf)，查看[顶层设计](mux21a0102.vhd)和[工程设置](mux21a0102.qsf)。
2. 打开 VHDL，找到进程的敏感列表 a、b、s 和两个赋值分支。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 把 a、b 周期分别设成 20 ns、40 ns。s 在 500 ns 由 0 切到 1。

## 选择信号改变后，y 跟哪一路

![选择信号改变后，y 跟哪一路](wave.svg)

15 ns 和 535 ns 时 a 都是 1、b 都是 0。前者选 a，y=1。后者选 b，y=0。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#1_1)

**验收要点**　让 a 和 b 保持不同。找两处输入数据一致、选择信号 s 不同的时刻，判断 y 跟哪一路。

- [15 ns](../../../04-tools/waves.html#1_1~15)　此时 a 高、b 低，在真值表中找到对应的一行。　`s · a · b · y`
- [535 ns](../../../04-tools/waves.html#1_1~535)　两路数据与前一处一致，y 为什么变了？　`s · a · b · y`

**自己试**　在工程副本中固定 s 和 a 为 0，只翻转 b，画出预期的 y 再仿真。

**对照资料**　[第 1 次课 · 第 3–4 页](../../../../课堂PPT/01-二选一选择器.pdf#page=3)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　为什么选 a=b 的时刻，无法证明选择器接线正确？</summary>

两条输入相等时，选任何一路的结果都一样。要让 a 和 b 不同，再只改 s。

</details>

## 上板前

请到 [mux21a0102 对应的板级工程](../../../03-board/01-mux/) 选择 Revision `mux21a0102`，再核对[引脚表](../../../03-board/01-mux/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
