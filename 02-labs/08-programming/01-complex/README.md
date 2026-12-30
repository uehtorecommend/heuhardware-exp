# 8.1　基本模型机 · 复杂程序

[第 8 次完整教程](../README.md) · [同次课件](../../../01-courseware/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/07-08-computer/)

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

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#8_1)

<details>
<summary>验收自测　把 X 改成 FFH，第三个输出应为多少？先按模 256 计算。</summary>

按八位取模，4×FFH+18（十进制）=1038（十进制），低八位是 0EH。这里的 18 表示两个常数 9 相加。

</details>

## 上板前

请到 [computer_schematic_board0102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `computer_schematic_board0102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
