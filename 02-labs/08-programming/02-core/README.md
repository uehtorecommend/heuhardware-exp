# 8.2　基本模型机 · Verilog 核心

[第 8 次完整教程](../README.md) · [同次课件](../../../01-courseware/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/07-08-computer/)

**选做 · Verilog**　顶层 `computer_core0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [computer_core0102.qpf](computer_core0102.qpf)，查看[顶层设计](computer_core0102.v)和[工程设置](computer_core0102.qsf)。
2. 看 computer_core 的 PC_AR、微控制器、寄存器和输出逻辑。给定程序与第 7 次课一致。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 以 out_valid=1 为采样条件，依次读取 led。不要把这个版本的绝对时间套用到框图工程。

本工程使用的程序或初始化文件包括 [lesson7_user.asm](lesson7_user.asm)、[ucode.mem](mem/ucode.mem)、[ucode_shift64.mem](mem/ucode_shift64.mem)。

这里运行循环相加程序。若要运行 8.1 的复杂程序，需要改变 RAM 写入序列和运行输入。

## 按有效脉冲读取循环结果

![按有效脉冲读取循环结果](wave.svg)

5050、6810、8570 ns 的脉冲分别输出 03、05、07。完整波形包含 32 次输出，末次是 41H。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#8_2)

<details>
<summary>验收自测　若两个连续输出数据相同，只数 led 的变化次数会漏掉哪类情况？</summary>

相邻两次 OUT 可能写入相同数值，电平并不变化。按 out_valid 的有效脉冲个数统计写入次数。

</details>

## 上板前

请到 [computer_base_board0102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `computer_base_board0102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
