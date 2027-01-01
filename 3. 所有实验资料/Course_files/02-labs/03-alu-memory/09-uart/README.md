# 3.9　UART · 参考电路

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-uart/)

**选做 · Verilog**　顶层 `uart_test0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [uart_test0102.qpf](uart_test0102.qpf)，查看[顶层设计](uart_test0102.v)和[工程设置](uart_test0102.qsf)。
2. 将时钟隐藏，只看低有效复位、RX 和 TX。先观察空闲高电平和每帧的起始低电平。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. RX 在 30000 ns 开始发送。每帧按起始位、8 个低位在先的数据位、停止位解码。

仿真时钟按比例加速。板上为 20 MHz、115200、8N1。该顶层的 rst_n 低有效。

## 辨认两个串口回显帧

![辨认两个串口回显帧](wave.svg)

TX 先发送 HELLO KOXIN 和回车换行，随后回显 55H 与 A5H。这里用 1 ns 的加速时钟看功能，板上使用 20 MHz。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_9)

**验收要点**　在讲义的欢迎语之后继续验证回显。加速波形里先认起始位，再按低位在先读数据。

- [30000 ns](../../../04-tools/waves.html#3_9~30000)　从 RX 的下降沿开始，量出首帧相邻跳变的间隔。　`rst_n · uart_rx · uart_tx`
- [31648.5 ns](../../../04-tools/waves.html#3_9~31648.5)　以 TX 的下降沿重新对齐，比较收发两帧中间的八个数据位。　`rst_n · uart_rx · uart_tx`

**自己试**　独立找到第二个回显帧，在纸上标出每个数据位的采样中心，拼出字节再对照接收帧。

**对照资料**　[UART 调试 · 第 2–4 页](../../../../课堂PPT/support/07-UART接线与调试.pdf#page=2)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　若串口助手全是乱码，应先核对哪些参数和接线方向？</summary>

先查实际时钟、分频参数与终端是否为 115200、8N1，再查 TX/RX 交叉连接、共地和复位电平。

</details>

## 上板前

请到 [uart_test0102 对应的板级工程](../../../03-board/03-uart/) 选择 Revision `uart_test0102`，再核对[引脚表](../../../03-board/03-uart/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
