# 5.3　四相节拍与单步请求

[第 5 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/05-时序与PC-AR.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/05-timing/)

**选做 · Verilog**　顶层 `timing40102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [timing40102.qpf](timing40102.qpf)，查看[顶层设计](timing40102.v)和[工程设置](timing40102.qsf)。
2. 检查 step 的上升沿记录和 pending 标志。把 t 作为 4 位总线看，另看 busy。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 保持 tick=1，200 ns 提出 step。等一组结束再把 continuous 置为 1。

## 一次 step 请求产生完整四相

![一次 step 请求产生完整四相](wave.svg)

250、350、450、550 ns 的 t 分别为 1、2、4、8，650 ns 回到 0。连续运行时 t 从 8 回到 1。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#5_3)

**验收要点**　区分单步请求和四拍输出。结合 phase 与 t，判断松开 step 会不会中断这一组。

- [255 ns](../../../04-tools/waves.html#5_3~255)　请求刚被采样，找出第一拍对应的相位编号。　`step · tick · busy · phase · t`
- [555 ns](../../../04-tools/waves.html#5_3~555)　step 已回到低电平，哪两条信号能说明第四拍仍在输出？　`step · tick · busy · phase · t`

**自己试**　在工程副本中把 step 的高电平延长到 950 ns，数一数单步期间共输出了几组。

**对照资料**　[第 5 次课 · 第 10 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=10)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若 tick 暂停在半组，怎样区分暂停与已经完成？</summary>

看 tick 和 busy。tick=0 时保留当前相位，已经完成的一组会回到空闲状态，t=0 且 busy=0。

</details>

## 上板前

请到 [timing40102 对应的板级工程](../../../03-board/05-timing/) 选择 Revision `timing40102`，再核对[引脚表](../../../03-board/05-timing/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
