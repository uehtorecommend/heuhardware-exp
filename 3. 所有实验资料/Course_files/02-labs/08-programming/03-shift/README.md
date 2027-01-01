# 8.3　双向移位寄存器

[第 8 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/07-08-computer/)

**选做 · Verilog**　顶层 `shift80102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [shift80102.qpf](shift80102.qpf)，查看[顶层设计](shift80102.v)和[工程设置](shift80102.qsf)。
2. 先令 s=11 在上升沿装载 81H。s=01 左移，s=10 右移。m=0 把移出位绕回，m=1 从 c0 移入。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 450 ns 做首次循环左移。1150 ns 回到 81H。1250 ns 再看 c0=1 的带进位右移。

课件第 35 页同时出现保持文字与全零数值。仿真版使能时 s=00 保持，板级版使能时 s=00 清零。

## 81H 的循环移位与带进位移位

![81H 的循环移位与带进位移位](wave.svg)

首次左移得到 03、cn=1。带进位右移得到 C0。1800 ns 后 enable=0，q 保持 87。本仿真版 s=00 也保持，板级版约定见链接。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#8_3)

**验收要点**　使能时，独立仿真版在 s=0 时保持，板级版清零。循环移位时另看移出位的去向。

- [250 ns](../../../04-tools/waves.html#8_3~250)　对照上一拍装入的 81H，核对本次上升沿后的 q。　`clk · enable · s · q · cn`
- [450 ns](../../../04-tools/waves.html#8_3~450)　循环左移后，原最高位在 q 和 cn 中各去了哪里？　`s · m · q · cn`

**自己试**　在纸上改用 80H，分别做一次循环左移和右移，标出 q 和 cn。

**对照资料**　[第 7、8 次课 · 第 35 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=35)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若把 1250 ns 前的 c0 设为 0，其余不变，右移结果会怎样变化？</summary>

81H 右移一位，低位 1 进入 cn。最高位改由 c0=0 补入，因此 q=40H。

</details>

## 上板前

请到 [shift80102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `shift80102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
