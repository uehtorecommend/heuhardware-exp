# 7.1　基本模型机 · 循环相加

**PPT 要求**　写入并读回程序 1，再运行循环加法。ADD 的两个操作数分别取两位组员的学号末两位。

[PPT 第 38 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=38) · [PPT 第 21 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=21) · [PPT 第 23 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=23)

**对照提示**　写、读、运行时 SWB/SWA 分别为 01、00、11。示例用 01H 和 02H。

[第 7 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/07-08-computer/)

**必做 · BDF**　顶层 `computer0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [computer0102.qpf](computer0102.qpf)，查看[顶层设计](computer0102.bdf)和[工程设置](computer0102.qsf)。
2. 用写入、读回、执行三段控制台操作准备程序。先对照 RAM 的 0A 单元为 02，再确认运行输入 d0=01。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 跳到 38610 ns，检查 LED_B 的低电平与 bus 上的 03。沿时间向后追到 T4 和 PC 的跳转。

本工程使用的程序或初始化文件包括 [lesson7_user.asm](lesson7_user.asm)、[lpm_rom00102.hex](lpm_rom00102.hex)。

把程序写入 RAM 后再执行。程序表和控制台时序见上一级教程。板级封装显示的是当前 BUS，仿真里的 led 会保持上一次 OUT 值。

## 看到第一次 OUT 和 JMP 回跳

![看到第一次 OUT 和 JMP 回跳](wave.svg)

38670 ns 时 led 锁存 03。40270 ns 时 PC 由 09 跳回 01，第二轮跳过 IN，因此后面依次输出 05、07。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#7_1)

**验收要点**　同一组 led 既能显示内存读数，也能显示运算结果。这里用 01H 与 02H，实做时按课件第 38 页设置本组的操作数。

- [28270 ns](../../../04-tools/waves.html#7_1~28270)　读回 0AH 时，怎样判断显示的是已写入的加数？　`SWB · SWA · bus · LED_B · led`
- [38670 ns](../../../04-tools/waves.html#7_1~38670)　第一次 OUT 时，用输入开关值和刚读回的加数验算总线值。　`I · d0 · bus · LED_B · led`

**自己试**　在副本里只改写入 0AH 的数，重跑后核对前两次 OUT 的差。

**对照资料**　[程序表 · 第 21 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=21) · [控制台 · 第 23 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=23) · [验收要求 · 第 38 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=38)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若 JMP 目标改成 00，且 d0 恒为 01，第二次 OUT 会得到什么？</summary>

跳回 00 会重新执行 IN。若 d0 始终是 01，每轮都重新计算 01+02，所以第二次输出仍是 03H。

</details>

## 上板前

请到 [computer_schematic_board0102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `computer_schematic_board0102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
