# 8.4　支持九条指令的模型机

[第 8 次完整教程](../README.md) · [同次课件](../../../01-courseware/07-08-基本模型机与扩展.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/07-08-computer/)

**选做 · Verilog**　顶层 `computer_shift0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [computer_shift0102.qpf](computer_shift0102.qpf)，查看[顶层设计](computer_shift0102.v)和[工程设置](computer_shift0102.qsf)。
2. 打开 shifts.asm 和 mem/ucode_shift64.mem。按 RR、RRC、RL、RLC、ADD、RRC 的次序逐段核对，移位后先 STA 再 OUT。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 执行输入为 01，41H 单元存 7F。分别在 out_valid 的六个高脉冲处读取 led，并对照进位 fc。

本工程使用的程序或初始化文件包括 [ucode.mem](mem/ucode.mem)、[ucode_shift64.mem](mem/ucode_shift64.mem)、[shifts.asm](shifts.asm)。

检查 SHIFT 置为 1，扩展微程序与九条指令配套使用。程序输入为 01，附加常数为 7F。

## 九条指令走完六次输出

![九条指令走完六次输出](wave.svg)

六个结果是 80、C0、81、03、82、41。23130 ns 的 82 来自 03+7F，最后一个带进位右移给出 41。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#8_4)

<details>
<summary>验收自测　若错用了基础版微代码，哪一条新增指令最先偏离预期？</summary>

IN 后的 RR 是第一条新增指令，操作码为 50H。还要核对扩展控制表使用的分支入口，错表可能让更早的取指也偏离预期。

</details>

## 上板前

请到 [computer_shift_board0102 对应的板级工程](../../../03-board/07-08-computer/) 选择 Revision `computer_shift_board0102`，再核对[引脚表](../../../03-board/07-08-computer/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
