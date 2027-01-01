# 8.5　PS/2 键盘电子琴

[第 8 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/08-ps2/)

**选做 · Verilog**　顶层 `ps2_piano0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [ps2_piano0102.qpf](ps2_piano0102.qpf)，查看[顶层设计](ps2_piano0102.v)和[工程设置](ps2_piano0102.qsf)。
2. 先读接收器的帧校验，再看键盘模块如何处理 F0 断码前缀。将 scan_code 设为十六进制。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 观察扫描码 16H 的按下与 F0、16H 的释放序列。看 note 持续时间，再看 speaker 的实际翻转。

本 VWF 用 0.2 ns 的压缩时钟演示按键过程。引脚和发声频率要按实物版时钟参数检查。

## 按下、发声和松键是三个事件

![按下、发声和松键是三个事件](wave.svg)

5302.5 ns 后检测到 16H，随后 note=1。24386.5 ns 扬声器输出变高，36702.7 ns 松键后 note 回零。error 全程为 0。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#8_5)

**验收要点**　电子琴是教材拓展。本例用压缩时钟，重点看收帧、选音和扬声器翻转的先后。

- [5302.7 ns](../../../04-tools/waves.html#8_5~5302.7)　收到 16H 后，哪一路已经响应按键？　`scan_code · error · note · speaker`
- [24386.5 ns](../../../04-tools/waves.html#8_5~24386.5)　按键未变，扬声器为何到这时才第一次翻转？　`scan_code · note · speaker`

**自己试**　在波形文件副本中翻转第一帧的奇偶校验位，重跑后查看 error 和 note。

**对照资料**　[KX-CDS 讲义 · 第 90–91 页](../../../../电子教材/02-KX-CDS说明书及实验讲义.pdf#page=90)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　松键时扫描码仍然是 16H，为什么不能只用扫描码判断琴键是否按下？</summary>

按下和松开共用同一扫描码。释放时先有 F0 前缀，接收器据此清除正在发声的键。

</details>

## 上板前

请到 [ps2_board0102 对应的板级工程](../../../03-board/08-ps2/) 选择 Revision `ps2_board0102`，再核对[引脚表](../../../03-board/08-ps2/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
