# 2.5　计数器 · 异步置数

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-counter/)

**选做 · Verilog**　顶层 `counter80102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [counter80102.qpf](counter80102.qpf)，查看[顶层设计](counter80102.v)和[工程设置](counter80102.qsf)。
2. 查看计数器中 Quartus 宏与行为模型两条路径。把三根控制信号排在 q 上方。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 400 ns 拉高 aload，先送 01，再送 02。700–780 ns 拉高清零，900 ns 在非采样沿撤销 aload。

用 01、02 作置数示例。异步装载在时钟下降沿撤销，下一次上升沿开始计数。

## 装载期间改数据，再清零

![装载期间改数据，再清零](wave.svg)

清零有效时 q=00。780 ns 清零解除且 aload 仍为 1，q 恢复 02。950 ns 的上升沿才使 q 加到 03。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_5)

**验收要点**　保持 aload 有效，只撤销 aclr。重新置数是否需要等到时钟上升沿？

- [760 ns](../../../04-tools/waves.html#2_5~760)　两根控制线都为高，为什么 q 和 data 不同？　`clock · aclr · aload · data · q`
- [790 ns](../../../04-tools/waves.html#2_5~790)　回看 780 ns，找出 q 变化时唯一改变的控制线。　`clock · aclr · aload · data · q`

**自己试**　在工程副本中把 aload 的下降沿推迟到 1000 ns，找出恢复计数的时刻。

**对照资料**　[第 2 次课 · 第 16 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=16) · [第 2 次课 · 第 42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=42)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　如果在 850 ns 的上升沿同时撤销装载，为什么不同仿真器可能给出不同计数？</summary>

同时变化时，仿真事件的先后和器件采样要求可能让该沿读到不同的 aload。这里在 900 ns 的下降沿撤销它。

</details>

## 上板前

请到 [counter80102 对应的板级工程](../../../03-board/02-counter/) 选择 Revision `counter80102`，再核对[引脚表](../../../03-board/02-counter/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
