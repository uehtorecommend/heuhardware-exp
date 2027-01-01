# 2.3　8 位寄存器

**PPT 要求**　在连续几个时钟上升沿写入不同数据，观察并解释 Q 何时更新。

[PPT 第 41 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=41) · [PPT 第 31 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=31) · [PPT 第 42 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=42)

**对照提示**　比较两个上升沿之间 D 和 Q 的变化。

[第 2 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/02-译码器计数器寄存器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/02-register/)

**必做 · BDF**　顶层 `LabReg0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [LabReg0102.qpf](LabReg0102.qpf)，查看[顶层设计](LabReg0102.bdf)和[工程设置](LabReg0102.qsf)。
2. 展开自制的 Reg8 元件，核对八个 D 触发器共享同一根 CLK，总线 D[7..0] 与 Q[7..0] 位序一致。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 用 100 ns 周期的 CLK，在下降沿附近换数据，放大 200–300 ns。

## 数据先变，寄存器到沿才更新

![数据先变，寄存器到沿才更新](wave.svg)

200 ns 时 D 变成 B2，Q 仍为 01。250 ns 上升沿到达，Q 才更新为 B2。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#2_3)

**验收要点**　沿着共用的 CLK 找出 8 位数据一起写入的时刻，区分输入改变和寄存器更新。

- [205 ns](../../../04-tools/waves.html#2_3~205)　D 已换成 B2H，Q 里还存着哪一次采样的值？　`CLK · D · Q`
- [251 ns](../../../04-tools/waves.html#2_3~251)　对照刚经过的上升沿，核对 Q 的高、低四位。　`CLK · D · Q`

**自己试**　在工程副本中连续两拍分别送入 80H、01H，检查最高位和最低位的接线。

**对照资料**　[第 2 次课 · 第 31 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=31) · [第 2 次课 · 第 41 页](../../../../课堂PPT/02-译码器计数器寄存器.pdf#page=41)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　本电路没有外部清零，怎样给它建立确定的初始状态？</summary>

把 D 置 00，再给一次有效上升沿。对没有复位端的寄存器，第一次采样前不要依赖显示值。

</details>

## 上板前

请到 [LabReg0102 对应的板级工程](../../../03-board/02-register/) 选择 Revision `LabReg0102`，再核对[引脚表](../../../03-board/02-register/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
