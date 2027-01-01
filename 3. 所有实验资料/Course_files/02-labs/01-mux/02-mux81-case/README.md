# 1.2　八选一选择器 · case

[第 1 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/01-二选一选择器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/01-mux/)

**选做 · Verilog**　顶层 `mux810102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [mux810102.qpf](mux810102.qpf)，查看[顶层设计](mux810102.v)和[工程设置](mux810102.qsf)。
2. 数一数 case 的八个分支，检查每个输入和 y 都是 8 位，sel 是 3 位。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 让 sel 每 100 ns 加 1。前 800 ns 走完第一轮，后 800 ns 更换输入再走一遍。

## 同一选择码，两轮数据

![同一选择码，两轮数据](wave.svg)

350 ns 选中 d3，输出 5A。1150 ns 再次选中 d3，输入已换成 AD，y 也变为 AD。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#1_2)

**验收要点**　分清通道编号和通道数据。两轮都选第 3 号通道，核对送出的整个字节。

- [350 ns](../../../04-tools/waves.html#1_2~350)　从 sel 找到对应的 case 分支，逐位比较 d3 和 y。　`sel · d3 · y`
- [1150 ns](../../../04-tools/waves.html#1_2~1150)　选择码与上轮相同，哪个输入解释了 y 的变化？　`sel · d3 · y`

**自己试**　在工程副本中把首轮 d3 的最高位设为 1，预测 y 会在哪段时间改变。

**对照资料**　[第 1 次课 · 第 33 页](../../../../课堂PPT/01-二选一选择器.pdf#page=33)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　第二轮的第 7 路输出是什么？从波形读 y 再对照 d7。</summary>

第二轮的 sel=7 出现在 1500–1600 ns，此时 d7=21H，y 也应为 21H。

</details>

## 上板前

请到 [mux81_board0102 对应的板级工程](../../../03-board/01-mux/) 选择 Revision `mux81_board0102`，再核对[引脚表](../../../03-board/01-mux/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
