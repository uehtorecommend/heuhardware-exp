# 4.1　四路时钟的总线传输

**PPT 要求**　连续写入多笔数据，全部写完再依次读到 LED。读回期间保持写使能关闭。

[PPT 第 19 页](../../../../课堂PPT/04-总线传输.pdf#page=19) · [PPT 第 25 页](../../../../课堂PPT/04-总线传输.pdf#page=25)

**对照提示**　先在 170 ns 看地址。写入 03、02、01 是示例。逐项验证 13 种传输属于选做。

[第 4 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/04-总线传输.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/04-bus/)

**必做 · BDF**　顶层 `BUS0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [BUS0102.qpf](BUS0102.qpf)，查看[顶层设计](BUS0102.bdf)和[工程设置](BUS0102.qsf)。
2. 顺着 BDF 中的三只寄存器和 RAM 画出数据通路。clk1 装数据，clk2 装地址，clk3 访问 RAM，clk4 锁存输出。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 按 03、02、01 的顺序向 00、01、02 写入。读阶段撤掉 we，每次按 clk2、clk3、clk4 的次序分别给脉冲。

clk1 至 clk4 依次负责数据寄存器、地址寄存器、RAM 和输出寄存器。四个时钟分开操作。

## 先全部写完，再连续三次读回

![先全部写完，再连续三次读回](wave.svg)

400、480、560 ns 后 led 依次是 03、02、01。即使总线随后换了来源，led 也会保持到下一次 clk4 上升沿。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#4_1)

**验收要点**　以地址 01 为例，对照先写后读的两个阶段。先找出哪一拍写入 02，再看它何时送到 LED。

- [210 ns](../../../04-tools/waves.html#4_1~210)　比较 d0 和 bus，顺着 sel 找到送入 RAM 的数据来源。　`clk3 · we · sel · d0 · bus`
- [480 ns](../../../04-tools/waves.html#4_1~480)　这时已停止写入。LED 取到的字节和 210 ns 写进去的一样吗？　`clk4 · we · sel · bus · led`

**自己试**　在纸上列出第三次写入的地址、数据和采样时刻，再去读出阶段找对应的 led 值。

**对照资料**　[第 4 次课 · 第 15–16 页](../../../../课堂PPT/04-总线传输.pdf#page=15) · [第 4 次课 · 第 19 页](../../../../课堂PPT/04-总线传输.pdf#page=19)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　先给 clk4，再给 clk3，为什么 LED 可能显示前一笔数据？</summary>

若 RAM 的同步读还没有更新 q，clk4 就把上一笔总线值锁住了。应先确定地址、给 RAM 时钟，再选择数据和锁存。

</details>

## 上板前

请到 [BUS0102 对应的板级工程](../../../03-board/04-bus/) 选择 Revision `BUS0102`，再核对[引脚表](../../../03-board/04-bus/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
