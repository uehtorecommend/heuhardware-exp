# 3.10　UART · 接收与回显

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-uart/)

**选做 · Verilog**　顶层 `uart_demo0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [uart_demo0102.qpf](uart_demo0102.qpf)，查看[顶层设计](uart_demo0102.v)和[工程设置](uart_demo0102.qsf)。
2. 读 FIFO 的 push 与 pop 条件。欢迎语占用发送器时，收到的有效数据先写入队列。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 放大 31625.5 ns 附近的单周期 frame_error，再跳到 56443.5 ns 和 60784.5 ns 查看回显。

仿真延长到 70 µs，才能看完两帧回显。板级封装改变默认时钟参数以匹配板上的 20 MHz。

## 欢迎语期间接收，之后按序发送

![欢迎语期间接收，之后按序发送](wave.svg)

两个有效字节 55H、A5H 依次发出。坏停止位只产生一次帧错误，overflow 保持 0。仿真加速时钟为 1 ns，源模块的分频参数按 50 MHz 设置。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_10)

**验收要点**　扩展版在欢迎语期间排队接收。区分停止位错误和队列溢出，再核对有效字节的发送顺序。

- [31625.5 ns](../../../04-tools/waves.html#3_10~31625.5)　查看接收线和两个错误标志。这一帧应不应该进队列？　`rx · frame_error · overflow`
- [60784.5 ns](../../../04-tools/waves.html#3_10~60784.5)　从第二个回显起始位向后读八位，回到接收端找它对应的帧。　`rx · tx · frame_error · overflow`

**自己试**　在副本中把第三帧的停止位改为高电平，重新仿真并统计欢迎语之后的回显帧数。

**对照资料**　[UART 调试 · 第 4 页](../../../../课堂PPT/support/07-UART接线与调试.pdf#page=4)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把显示范围缩小到 31620–31632 ns，能否找到宽度恰好 1 ns 的错误脉冲？</summary>

31625.5–31626.5 ns 有一个高脉冲。在全程视图中很容易错过它。

</details>

## 上板前

请到 [uart_board0102 对应的板级工程](../../../03-board/03-uart/) 选择 Revision `uart_board0102`，再核对[引脚表](../../../03-board/03-uart/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
