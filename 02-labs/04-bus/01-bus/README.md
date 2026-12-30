# 4.1　四路时钟的总线传输

[第 4 次完整教程](../README.md) · [同次课件](../../../01-courseware/04-总线传输.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/04-bus/)

**必做 · BDF**　顶层 `BUS0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [BUS0102.qpf](BUS0102.qpf)，查看[顶层设计](BUS0102.bdf)和[工程设置](BUS0102.qsf)。
2. 顺着 BDF 中的三只寄存器和 RAM 画出数据通路。clk1 装数据，clk2 装地址，clk3 访问 RAM，clk4 锁存输出。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 按 03、02、01 的顺序向 00、01、02 写入。读阶段撤掉 we，每次按 clk2、clk3、clk4 的次序分别给脉冲。

clk1 至 clk4 依次负责数据寄存器、地址寄存器、RAM 和输出寄存器。四个时钟分开操作。

## 先全部写完，再连续三次读回

![先全部写完，再连续三次读回](wave.svg)

400、480、560 ns 后 led 依次是 03、02、01。即使总线随后换了来源，led 也会保持到下一次 clk4 上升沿。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#4_1)

**验收要点**　总线分时传地址和数据。以第二次写入为例，辨认两个时钟各管哪一步。

- [170 ns](../../../05-tools/waves.html#4_1~170)　看 clk2 上升沿，记下这次写入要用的地址。　`clk2 · sel · d0 · bus`
- [210 ns](../../../05-tools/waves.html#4_1~210)　比较 d0 和 bus，顺着 sel 找到送入 RAM 的数据来源。　`clk3 · we · sel · d0 · bus`

**自己试**　在纸上列出第三次写入的地址、数据和采样时刻，再去读出阶段找对应的 led 值。

**对照资料**　[第 4 次课 · 第 15–16 页](../../../01-courseware/04-总线传输.pdf#page=15) · [第 4 次课 · 第 19 页](../../../01-courseware/04-总线传输.pdf#page=19)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　先给 clk4，再给 clk3，为什么 LED 可能显示前一笔数据？</summary>

若 RAM 的同步读还没有更新 q，clk4 就把上一笔总线值锁住了。应先确定地址、给 RAM 时钟，再选择数据和锁存。

</details>

## 上板前

请到 [BUS0102 对应的板级工程](../../../03-board/04-bus/) 选择 Revision `BUS0102`，再核对[引脚表](../../../03-board/04-bus/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
