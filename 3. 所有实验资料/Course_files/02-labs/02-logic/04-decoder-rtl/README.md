# 2.4　2-4 译码器

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-decoder/)

**选做 · Verilog**　顶层 `decoder24_v0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [decoder24_v0102.qpf](decoder24_v0102.qpf)，查看[顶层设计](decoder24_v0102.v)和[工程设置](decoder24_v0102.qsf)。
2. 检查输入 ba 的两位和输出 f 的四位。将 f 切换为二进制观察亮位，也可直接读十六进制。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 给 ba 依次输入 0、1、2、3，每组 200 ns。

## 用移位得到独热码

![用移位得到独热码](wave.svg)

四个区间的 f 依次为 1、2、4、8。450 ns 时 ba=2，f=0100₂。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_4)

**验收要点**　把十六进制的 f 展开成四位二进制，说明左移位数与输出位置的关系。

- [50 ns](../../../04-tools/waves.html#2_4~50)　左移零位时，初值 0001 中的 1 在哪一端？　`ba · f`
- [650 ns](../../../04-tools/waves.html#2_4~650)　将读数 8H 写成四位二进制，数一数这个 1 移了几位。　`ba · f`

**自己试**　在纸上把初值换成 0010，逐行推算四位输出，找出哪一行不再只有一位为高。

**对照资料**　[第 2 次课 · 第 6 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=6) · [第 2 次课 · 第 42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=42)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把四位输出接回 2.1 的 F3 至 F0，怎样验证两者完全一致？</summary>

对同一组 BA 依次比较 f[0] 到 f[3] 与 F0 到 F3。每个输入组合都要检查四个输出，不能只看亮了几盏灯。

</details>

## 上板前

请到 [decoder24_v0102 对应的板级工程](../../../03-board/02-decoder/) 选择 Revision `decoder24_v0102`，再核对[引脚表](../../../03-board/02-decoder/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
