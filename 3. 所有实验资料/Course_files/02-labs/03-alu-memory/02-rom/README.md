# 3.2　64 × 24 位 ROM

**PPT 要求**　用 lpm_rom 和微代码 HEX 初始化 ROM，依次读出所有单元，逐字核对。

[PPT 第 29 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=29) · [PPT 第 42 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=42) · [PPT 第 28 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=28)

**对照提示**　课件初始化表用八进制地址，波形里默认用十六进制。

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-rom/)

**必做 · BDF**　顶层 `ROM0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [ROM0102.qpf](ROM0102.qpf)，查看[顶层设计](ROM0102.bdf)和[工程设置](ROM0102.qsf)。
2. 检查 LPM_ROM 的地址宽度 6、数据宽度 24、深度 64，以及 LPM_FILE 指向同目录 ucode.hex。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 让地址每 10 ns 变化，观察第一个上升沿后 q 的六个十六进制数位。

本工程使用的程序或初始化文件包括 [ucode.hex](ucode.hex)。

这份 ROM 放有额外测试字。搭整机时用对应工程的微代码。

## 地址换了，等时钟再读 ROM

![地址换了，等时钟再读 ROM](wave.svg)

5.001、15.001、25.001 ns 后，地址 00、01、02 分别读出 018110、01ED82、00C048。读数要放在输出稳定之后。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_2)

**验收要点**　地址换了，先看时钟，再判断 q 对应哪个单元。

- [102 ns](../../../04-tools/waves.html#3_2~102)　地址已到 0A，查表看 q 还对应哪个地址。　`clock · address · q`
- [105.001 ns](../../../04-tools/waves.html#3_2~105.001)　上升沿后，把 q 与课件中八进制地址 012 的数据逐位核对。　`clock · address · q`

**自己试**　在纸上把八进制地址 013 换成波形里的地址，独立找到它第一次有效读出的时刻。

**对照资料**　[第 3 次课 · 第 29–30 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=29) · [第 3 次课 · 第 38–39 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=38)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把地址切到 39H，为什么能看见 222222？它能作为整机微指令直接使用吗？</summary>

39H 是测试区的一项。当前 ROM 的文件含练习数据，控制器请使用第 6、7 次工程各自附带的微代码。

</details>

## 上板前

请到 [ROM0102 对应的板级工程](../../../03-board/03-rom/) 选择 Revision `ROM0102`，再核对[引脚表](../../../03-board/03-rom/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
