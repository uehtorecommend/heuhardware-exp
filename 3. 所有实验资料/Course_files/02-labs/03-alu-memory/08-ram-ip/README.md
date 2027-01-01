# 3.8　RAM · 单端口 IP

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-ram/)

**选做 · Verilog + IP**　顶层 `ram_1port_ip0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [ram_1port_ip0102.qpf](ram_1port_ip0102.qpf)，查看[顶层设计](ram_1port_ip0102.v)和[工程设置](ram_1port_ip0102.qsf)。
2. 检查 IP 的同端口读写模式和 clken 接线。先写入程序，再读回一遍。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 4400–4800 ns 暂停时钟使能。将地址设为 01，数据为 FF，在暂停期间给一个写请求。

单端口 IP 打开新数据读出模式，末段另测 clken=0 抑制写入。

## 关掉 clken 后尝试写 FF

![关掉 clken 后尝试写 FF](wave.svg)

时钟使能为 0 时输出保持，写请求没有生效。4850 ns 上升沿后读回 10，5150 ns 后地址 0A 仍返回 34。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_8)

**验收要点**　这个单端口 IP 另有 clken。判定写请求能否生效，要同时检查它和 wren。

- [251 ns](../../../04-tools/waves.html#3_8~251)　地址 01 正常写入，观察写入沿刚过时 q 对应哪份数据。　`clken · wren · address · data · q`
- [4551 ns](../../../04-tools/waves.html#3_8~4551)　同址请求写 FF。与上次相比，哪一个控制条件不同？　`clken · wren · address · data · q`

**自己试**　在副本中将 clken 提前到 4600 ns 恢复，数清还剩几个有效写入沿，再核对读回值。

**对照资料**　[第 3 次课 · 第 52 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=52)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　怎样利用这两个读数区分“禁止写入”和“只冻结显示”？</summary>

使能恢复后重新访问 01，读回原来的 10，说明写入被阻止。再读 0A 得 34，说明存储器仍在响应地址。

</details>

## 上板前

请到 [ram_1port_ip0102 对应的板级工程](../../../03-board/03-ram/) 选择 Revision `ram_1port_ip0102`，再核对[引脚表](../../../03-board/03-ram/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
