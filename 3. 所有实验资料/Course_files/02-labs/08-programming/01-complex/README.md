# 8.1　基本模型机 · 复杂程序

**PPT 要求**　用 IN、ADD、STA、OUT、JMP 五种基本指令自行编写复杂测试程序并仿真。

[PPT 第 39 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=39) · [PPT 第 3 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=3) · [PPT 第 27 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=27)

**对照提示**　仓库的三次 OUT 是示例。移位扩展、Verilog 模型机和硬件测试在第 39 页列为选做。

[第 8 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/07-08-computer/)

**必做 · BDF**　顶层 `computer0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [computer0102.qpf](computer0102.qpf)，查看[顶层设计](computer0102.bdf)和[工程设置](computer0102.qsf)。
2. 打开 complex.asm，将 x、nine、result 分别定位到 40H、41H、42H。检查终止处的自跳转和常数 09。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 40400 ns 开始运行，输入 01。把三个 OUT 附近分别放大，观察 LED_B 选通和 led 的更新时刻。

本工程使用的程序或初始化文件包括 [complex.asm](complex.asm)、[lpm_rom00102.hex](lpm_rom00102.hex)。

本例是扩展后的代码 2。汇编末尾的 JMP 自跳转使最后一次结果留在输出端。

## 三个输出验证同一个累加器

![三个输出验证同一个累加器](wave.svg)

44567.5、46367.5、48167.5 ns 后依次得到 0C、0D、16。它们对应 3X+9、4X+9、4X+18，数据只保留低八位。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#8_1)

**验收要点**　本例把程序 2 扩展到三次 OUT。对照汇编，找出每两次输出之间新增的那条 ADD。

- [46367.5 ns](../../../04-tools/waves.html#8_1~46367.5)　从第二次 OUT 往前找，这次加的是输入值还是常数？　`PC · I · LED_B · bus · led`
- [48167.5 ns](../../../04-tools/waves.html#8_1~48167.5)　比较后两次读数，差值对应哪个内存单元？　`PC · I · LED_B · bus · led`

**自己试**　在纸上把常数 09H 改为 04H，推算哪两次相邻输出的差保持不变。

**对照资料**　[第 7、8 次课 · 第 27 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=27) · [第 7、8 次课 · 第 39 页](../../../../课堂PPT/07-08-基本模型机与扩展.pdf#page=39)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把 X 改成 FFH，第三个输出应为多少？先按模 256 计算。</summary>

按八位取模，4×FFH+18（十进制）=1038（十进制），低八位是 0EH。这里的 18 表示两个常数 9 相加。

</details>

## 选做上板前

请到 [computer_schematic_board0102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `computer_schematic_board0102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
