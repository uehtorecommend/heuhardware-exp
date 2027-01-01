# 3.5　ROM · 读微代码

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-rom/)

**选做 · Verilog**　顶层 `rom64x240102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [rom64x240102.qpf](rom64x240102.qpf)，查看[顶层设计](rom64x240102.v)和[工程设置](rom64x240102.qsf)。
2. 打开 mem/ucode.mem。每行是一个 24 位数据，第一行对应地址 0。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 地址每 100 ns 加一，在上升沿后记录输出。先核对前四行，再找分支微指令。

本工程使用的程序或初始化文件包括 [ucode.mem](mem/ucode.mem)。

## 用初始化文件核对每个 24 位字

![用初始化文件核对每个 24 位字](wave.svg)

350.001 ns 后地址 03 的输出为 00E004。前 64 个上升沿应与 64 行初始化数据逐行一致。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_5)

**验收要点**　本版用 ucode.mem 初始化。首行对应地址 00，查表时要换算行号。

- [2450.001 ns](../../../04-tools/waves.html#3_5~2450.001)　在文件中找到地址 18 对应的行，核对六位十六进制数。　`clock · address · q`
- [2550.001 ns](../../../04-tools/waves.html#3_5~2550.001)　下一字全为零。先查文件，再判断读出有无错误。　`clock · address · q`

**自己试**　在副本中把第 26 行改为 123456，重新仿真，找出与原波形首次不同的时刻。

**对照资料**　[第 3 次课 · 第 34–35 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=34) · [第 3 次课 · 第 42 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=42)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　如何区分“地址 0 的数据”和“上电时还没读过数据的输出”？</summary>

先看是否出现过有效时钟，再读地址和 q。上电初始化与读出事件是两件事，不能仅凭初始显示判断第 0 字。

</details>

## 上板前

请到 [rom64x240102 对应的板级工程](../../../03-board/03-rom/) 选择 Revision `rom64x240102`，再核对[引脚表](../../../03-board/03-rom/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
