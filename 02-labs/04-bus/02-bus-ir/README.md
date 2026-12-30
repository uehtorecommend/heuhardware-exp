# 4.2　总线扩展 · 指令寄存器 IR

[第 4 次完整教程](../README.md) · [同次课件](../../../01-courseware/04-总线传输.pdf) · [安装与仿真](../../../00-start/) · [上板说明](../../../03-board/04-bus/)

**选做 · Verilog**　顶层 `bus_lab0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [bus_lab0102.qpf](bus_lab0102.qpf)，查看[顶层设计](bus_lab0102.v)和[工程设置](bus_lab0102.qsf)。
2. 找到四选一的四个来源。sel=0、1、2、3 分别接 key、r1、r2、ram_q。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 先装 ar，再用 read_en 把 RAM 内容装入 ram_q，下一拍令 sel=3，给 ld_ir 或 ld_led。

有两份输入。基础版用于分辨寄存器和 RAM，扩展版对照课程要求只在取到操作码时更新 IR。

## 从 RAM 读出后，分别送 IR 和 LED

![从 RAM 读出后，分别送 IR 和 LED](wave.svg)

2900 ns 读出地址 01 的数据 02，3100 ns 再装入 ir。led 此时仍是 03，因为没有新的 ld_led。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../05-tools/waves.html#4_2)

<details>
<summary>验收自测　为何同一上升沿既给 read_en 又给 ld_ir，可能拿到上次的 ram_q？</summary>

非阻塞赋值在本轮沿后统一更新。ir 在同一沿看到的是原来的 ram_q，应等读操作完成再给装入沿。

</details>

## 只把操作码锁存到 IR

1. 打开 fetch-ir.vwf。程序已从 key 写入，读阶段反复执行装地址、读 RAM、送目标寄存器三个步骤。
2. 观察 ld_ir 有效的周期。指令所在地址为 00、01、03、05、07，操作数地址和数据访问期间关闭 ld_ir。

![只把操作码锁存到 IR](fetch-ir.svg)

IR 依次得到 00、10、20、30、40。首个 00 与复位值相同，要看 5700 ns 的装入沿。8100 ns 装入 STA，12900 ns 回到 ADD。

[输入 VWF](fetch-ir.vwf) · [结果 VCD](fetch-ir.vcd) · [静态图](fetch-ir.svg) · [离线查看器](../../../05-tools/waves.html#4_2@fetch-ir)

<details>
<summary>验收自测　查找总线为 34 时的 IR。为什么数据不应被当作下一条指令？</summary>

在地址 0A 读到 34 时，ir 仍应是 10H。地址 0A 是数据单元，未给 ld_ir，下一条操作码要等到 03 地址。

</details>

## 上板前

请到 [bus_lab_board0102 对应的板级工程](../../../03-board/04-bus/) 选择 Revision `bus_lab_board0102`，再核对[引脚表](../../../03-board/04-bus/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
