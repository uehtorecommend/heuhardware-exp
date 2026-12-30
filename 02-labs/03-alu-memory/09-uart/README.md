# 3.9　UART · 参考电路

[第 3 次完整教程](../README.md) · [同次课件](../../../01-courseware/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/03-uart/)

**选做 · Verilog**　顶层 `uart_test0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [uart_test0102.qpf](uart_test0102.qpf)，查看[顶层设计](uart_test0102.v)和[工程设置](uart_test0102.qsf)。
2. 将时钟隐藏，只看低有效复位、RX 和 TX。先观察空闲高电平和每帧的起始低电平。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. RX 在 30000 ns 开始发送。每帧按起始位、8 个低位在先的数据位、停止位解码。

仿真时钟按比例加速。板上为 20 MHz、115200、8N1。该顶层的 rst_n 低有效。

## 辨认两个串口回显帧

![辨认两个串口回显帧](wave.svg)

TX 先发送 HELLO KOXIN 和回车换行，随后回显 55H 与 A5H。这里用 1 ns 的加速时钟看功能，板上使用 20 MHz。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#3_9)

<details>
<summary>验收自测　若串口助手全是乱码，应先核对哪些参数和接线方向？</summary>

先查实际时钟、分频参数与终端是否为 115200、8N1，再查 TX/RX 交叉连接、共地和复位电平。

</details>

## 上板前

请到 [uart_test0102 对应的板级工程](../../../03-board/03-uart/) 选择 Revision `uart_test0102`，再核对[引脚表](../../../03-board/03-uart/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
