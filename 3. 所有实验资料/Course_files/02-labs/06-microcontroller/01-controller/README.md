# 6.1　微程序控制器

**PPT 要求**　核对写、读、执行三种入口及五条指令的微地址序列，说明每一步的控制信号。

[PPT 第 17 页](../../../../课堂PPT/06-微程序控制器.pdf#page=17) · [PPT 第 18 页](../../../../课堂PPT/06-微程序控制器.pdf#page=18) · [PPT 第 2 页](../../../../课堂PPT/06-微程序控制器.pdf#page=2)

**对照提示**　微地址用八进制。除了 ADD，还要检查 IN、STA、OUT 和 JMP。

[第 6 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/06-微程序控制器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/06-controller/)

**必做 · BDF**　顶层 `uController0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [uController0102.qpf](uController0102.qpf)，查看[顶层设计](uController0102.bdf)和[工程设置](uController0102.qsf)。
2. 先按 00、01、11 区分读、写、执行命令。I 取指令字的高六位，输入 04 代表 10H 的 ADD。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 把 uaddr 设为八进制、M 设为十六进制。对照 1650 ns 到 2130 ns 每次锁存的 M，追到微地址 06。

本工程使用的程序或初始化文件包括 [ucode.hex](ucode.hex)。

图中 uaddr 用八进制，M 用十六进制。请按稳定的控制字追踪执行，避免把分支形成时短暂的基础地址当成另一次执行。

## 跟踪一次 ADD 的最后七个微周期

![跟踪一次 ADD 的最后七个微周期](wave.svg)

ADD 的有效微地址为 01、02、11、03、04、05、06（八进制）。2130 ns 后 M=959A01。uaddr 在分支合成期间可能短暂出现基地址。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#6_1)

**验收要点**　沿 ADD 找出取数和写回的控制信号。微地址按八进制读，控制字 M 按十六进制读。

- [1970.001 ns](../../../04-tools/waves.html#6_1~1970.001)　比较两个装载信号，内存操作数先送到哪里？　`uaddr · M · LDDR1 · LDDR2`
- [2130.001 ns](../../../04-tools/waves.html#6_1~2130.001)　注意 ALU_B 低有效，哪两个信号配合完成写回？　`uaddr · M · ALU_B · LDR1`

**自己试**　在纸上补出中间一步的微地址和数据去向，再查波形核对。

**对照资料**　[第 6 次课 · 第 17 页](../../../../课堂PPT/06-微程序控制器.pdf#page=17) · [指令系统 · 第 20–22 页](../../../../课堂PPT/support/04-指令系统与控制台命令.pdf#page=20)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　为什么 1750 ns 会短暂看到八进制 10，而真正取到的是 11 的控制字？</summary>

先给出控制字内的基础地址，再把由指令字段决定的分支位合进去。ADD 的基础地址 10₈ 合入 1 后成为 11₈。

</details>

## 上板前

请到 [uController_board0102 对应的板级工程](../../../03-board/06-controller/) 选择 Revision `uController_board0102`，再核对[引脚表](../../../03-board/06-controller/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
