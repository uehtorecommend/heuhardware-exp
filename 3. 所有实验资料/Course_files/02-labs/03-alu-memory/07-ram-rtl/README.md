# 3.7　RAM · 先读后写

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-ram/)

**选做 · Verilog**　顶层 `ram256x80102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [ram256x80102.qpf](ram256x80102.qpf)，查看[顶层设计](ram256x80102.v)和[工程设置](ram256x80102.qsf)。
2. 看时钟块中的两条非阻塞赋值。q 取存储阵列旧值，写入的新值在当前沿结束后生效。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 让地址 01、数据 10 稳定跨过两个上升沿。比较 250 ns 和 350 ns 的输出。

在纯 RTL 中，首次读尚未写过的地址可能得到 X。请在相同地址已经写入后比较。

## 同址读写先看到旧数据

![同址读写先看到旧数据](wave.svg)

首个写入沿读的是旧值。350 ns 后 q 才显示 10。未初始化单元在纯 RTL 仿真中可能显示 X，验收要用已写入的地址。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_7)

**验收要点**　本版连续两拍写同一地址。对照非阻塞赋值，判断 q 读到哪一拍的内容。

- [251 ns](../../../04-tools/waves.html#3_7~251)　首次写 01 地址，比较 data 和 q。别把这里的 00 当成所有 RAM 的初值。　`clock · wren · address · data · q`
- [351 ns](../../../04-tools/waves.html#3_7~351)　输入没变，q 却变了。对照时钟块里的两条赋值找原因。　`clock · wren · address · data · q`

**自己试**　在副本中把 300 至 400 ns 的写入值改为 22，预测当拍和稍后读回的 q。

**对照资料**　[第 3 次课 · 第 52–53 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=52)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　对照 3.8，哪个版本在写入沿后就可以看到新数据？</summary>

3.8 的单端口 IP 配为 NEW_DATA_NO_NBE_READ，写入时读到新值。3.7 使用非阻塞赋值模拟旧值读出。

</details>

## 上板前

请到 [ram256x80102 对应的板级工程](../../../03-board/03-ram/) 选择 Revision `ram256x80102`，再核对[引脚表](../../../03-board/03-ram/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
