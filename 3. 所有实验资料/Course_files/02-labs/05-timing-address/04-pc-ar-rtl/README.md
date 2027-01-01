# 5.4　PC 与 AR · 同信号对照

[第 5 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/05-时序与PC-AR.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/05-pc-ar/)

**选做 · Verilog**　顶层 `PC_AR0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [PC_AR0102.qpf](PC_AR0102.qpf)，查看[顶层设计](PC_AR0102.v)和[工程设置](PC_AR0102.qsf)。
2. 把 Verilog 时钟块与 5.2 的计数器和选择器并排看。找出 pc_load 在 pc_inc 之前的优先级。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 2600 ns 后先把 bus 设成 01，2800 ns 改为 pc_load=1、pc_inc=0、pc_b=0。

这里保留同一电路的较早 Verilog 实现。两份工程使用相同的时钟和输入，所有顶层输出的变化时刻和值都可直接对照。

## 跳转目标在时钟到来前准备好

![跳转目标在时钟到来前准备好](wave.svg)

2900 ns 的上升沿让 pc 和 ar 一起得到 01。两份工程共用相同输入，逐沿输出一致。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#5_4)

**验收要点**　本例的 ar 在跳转前多出一次 09H。对照总线数据和控制线，定位多出的一拍。

- [2705 ns](../../../04-tools/waves.html#5_4~2705)　总线上已有 01H，为什么 ar 仍取到 09H？　`pc_b · pc_load · bus · pc · ar`
- [2905 ns](../../../04-tools/waves.html#5_4~2905)　哪根控制线选择地址来源，哪根负责装入跳转目标？　`pc_b · pc_load · bus · pc · ar`

**自己试**　在纸上重画最后两拍的控制波形，让地址从 08H 直接跳到 01H。

**对照资料**　[第 5 次课 · 第 30 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=30)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若 pc_load 与 pc_inc 都为 1，按这段代码 PC 最终取哪个值？</summary>

时钟块先测试 pc_load，满足时直接取 bus，只有未装载时 pc_inc 才能生效。

</details>

## 上板前

请到 [PC_AR0102 对应的板级工程](../../../03-board/05-pc-ar/) 选择 Revision `PC_AR0102`，再核对[引脚表](../../../03-board/05-pc-ar/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
