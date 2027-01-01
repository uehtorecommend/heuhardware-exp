# 5.2　程序计数器 PC 与地址寄存器 AR

**PPT 要求**　模拟顺序取指、插入数据访问和跳转，核对 AR 的地址序列与 PC 的变化。

[PPT 第 30 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=30) · [PPT 第 24 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=24) · [PPT 第 36 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=36)

**对照提示**　PPT 末段是 07 → 08 → 01。现有波形在 2700 ns 多出 09，请在副本中调整跳转时机。

[第 5 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/05-时序与PC-AR.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/05-pc-ar/)

**必做 · BDF**　顶层 `PC_AR0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [PC_AR0102.qpf](PC_AR0102.qpf)，查看[顶层设计](PC_AR0102.bdf)和[工程设置](PC_AR0102.qsf)。
2. 检查 LPM_COUNTER、BUSMUX 与 LPM_FF。pc_b=1 让 AR 取沿前的 PC，pc_b=0 让 AR 取外部 bus。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 比较 700、900、1100 ns 三个上升沿。后段在 2800 ns 预先切换跳转使能，到 2900 ns 再采样。

跳转控制在 2800 ns 提前稳定，避免与 2900 ns 的采样沿同时变化。上板目录采用同接口 Verilog 版。

## 插入数据地址时，顺序 PC 留在原处

![插入数据地址时，顺序 PC 留在原处](wave.svg)

900 ns 后 ar=0A、pc=03。1100 ns 后 ar=03、pc=04。取一次数据没有消耗下一条指令的顺序地址。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#5_2)

**验收要点**　对照程序计数器和地址寄存器，说明两次取指之间插入一次数据访问为何不影响执行顺序。

- [905 ns](../../../04-tools/waves.html#5_2~905)　访问 0AH 时，下一条指令的地址保存在哪里？　`pc_b · pc_inc · bus · pc · ar`
- [1105 ns](../../../04-tools/waves.html#5_2~1105)　ar 取到的是 pc 加一前还是加一后的值？　`pc_b · pc_inc · bus · pc · ar`

**自己试**　在工程副本中只把 1000 至 1200 ns 的 bus 改成 AAH，验证 ar 的来源。

**对照资料**　[第 5 次课 · 第 27 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=27) · [第 5 次课 · 第 30 页](../../../../课堂PPT/05-时序与PC-AR.pdf#page=30)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把 pc_inc 在 900 ns 也置为 1，哪条顺序指令会被跳过？</summary>

本应保持在 03 的 PC 会多加 1，导致 03 地址的 STA 操作码被跳过，下一字节会被误当作指令。

</details>

## 上板前

请到 [PC_AR0102 对应的板级工程](../../../03-board/05-pc-ar/) 选择 Revision `PC_AR0102`，再核对[引脚表](../../../03-board/05-pc-ar/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
