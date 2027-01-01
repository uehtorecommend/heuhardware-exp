# 4.2　总线扩展 · 指令寄存器 IR

[第 4 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/04-总线传输.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/04-bus/)

**选做 · Verilog**　顶层 `bus_lab0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [bus_lab0102.qpf](bus_lab0102.qpf)，查看[顶层设计](bus_lab0102.v)和[工程设置](bus_lab0102.qsf)。
2. 找到四选一的四个来源。sel=0、1、2、3 分别接 key、r1、r2、ram_q。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 先装 ar，再用 read_en 把 RAM 内容装入 ram_q，下一拍令 sel=3，给 ld_ir 或 ld_led。

有两份输入。基础版用于分辨寄存器和 RAM，扩展版对照课程要求只在取到操作码时更新 IR。

## 从 RAM 读出后，分别送 IR 和 LED

![从 RAM 读出后，分别送 IR 和 LED](wave.svg)

2900 ns 读出地址 01 的数据 02，3100 ns 再装入 ir。led 此时仍是 03，因为没有新的 ld_led。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#4_2)

**验收要点**　本版用 Verilog 串起两次传输。总线数值没变时，也要用选择端辨认来源。

- [3700 ns](../../../04-tools/waves.html#4_2~3700)　跟踪 RAM 输出经过总线的路径，核对 R2 的装入使能。　`sel · ram_q · bus · ld_r2 · r2`
- [3900 ns](../../../04-tools/waves.html#4_2~3900)　比较两拍的 sel，指出这次实际驱动总线的部件。　`sel · r2 · bus · ld_led · led`

**自己试**　在副本中取消 3600 至 3800 ns 的 R2 装入脉冲，预测末次显示并重新仿真。

**对照资料**　[第 4 次课 · 第 4 页](../../../../课堂PPT/04-总线传输.pdf#page=4)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　为何同一上升沿既给 read_en 又给 ld_ir，可能拿到上次的 ram_q？</summary>

非阻塞赋值在本轮沿后统一更新。ir 在同一沿看到的是原来的 ram_q，应等读操作完成再给装入沿。

</details>

## 只把操作码锁存到 IR

1. 打开 fetch-ir.vwf。程序已从 key 写入，读阶段反复执行装地址、读 RAM、送目标寄存器三个步骤。
2. 观察 ld_ir 有效的周期。指令所在地址为 00、01、03、05、07，操作数地址和数据访问期间关闭 ld_ir。

![只把操作码锁存到 IR](fetch-ir.svg)

IR 依次得到 00、10、20、30、40。首个 00 与复位值相同，要看 5700 ns 的装入沿。8100 ns 装入 STA，12900 ns 回到 ADD。

[输入 VWF](fetch-ir.vwf) · [结果 VCD](fetch-ir.vcd) · [静态图](fetch-ir.svg) · [离线查看器](../../../04-tools/waves.html#4_2@fetch-ir)

**验收要点**　通过跳转指令区分操作码和目标地址。这里的访问顺序由输入波形给定。

- [12300 ns](../../../04-tools/waves.html#4_2@fetch-ir~12300)　读到 08 单元里的跳转目标时，IR 还保留着什么？　`ar · ram_q · bus · ld_ir · ir`
- [12900 ns](../../../04-tools/waves.html#4_2@fetch-ir~12900)　把这次的 ar 与上次的 bus 对照，再看哪一拍允许更新 IR。　`ar · ram_q · bus · ld_ir · ir`

**自己试**　在纸上把跳转目标改为 03，列出要同步修改的写入字节、下一次装入 AR 的值和预期操作码。

**对照资料**　[第 4 次课 · 第 24 页](../../../../课堂PPT/04-总线传输.pdf#page=24)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　查找总线为 34 时的 IR。为什么数据不应被当作下一条指令？</summary>

在地址 0A 读到 34 时，ir 仍应是 10H。地址 0A 是数据单元，未给 ld_ir，下一条操作码要等到 03 地址。

</details>

## 选做　按课件功能表验证 13 种总线传输

[第 4 次课件](../../../../课堂PPT/04-总线传输.pdf#page=4)第 4 页给出了功能表，第 19 页把这项测试列为选做。这里用本目录的 [bus_lab0102.v](bus_lab0102.v) 和 [自检程序](tb/tb_bus_paths.sv) 逐行验证。先完成原来的 RAM 写入与读回。挑一条路径，自己推一遍选通信号，再对照自检结果。

1. 在当前工程目录打开终端，确认能运行 `iverilog` 和 `vvp`。也可以在 `Course_files` 中运行 `python 04-tools/rtl_check.py 4.2`，把两组波形和 13 条路径一起检查。
2. 运行下面两条命令。第二条结束时应显示 `PASS: all 13 bus paths`。若失败，先看路径编号，再检查 `sel`、装入使能和 RAM 的读写顺序。
3. 每拍只选一个总线来源、执行一个动作。`sel` 取 0、1、2、3 时，分别选 `key`、`r1`、`r2`、`ram_q`。表中的地址和数据用十六进制表示。

```powershell
iverilog -g2012 -s tb_bus_paths -o bus-paths.vvp bus_lab0102.v tb/tb_bus_paths.sv
vvp bus-paths.vvp
```

<details>
<summary>展开逐项对照表和测试前的准备</summary>

| 编号 | 传输路径 | sel | 目标动作 | 预期结果 |
|---:|---|---:|---|---|
| 1 | KEY → R1 | 0 | `ld_r1` | R1 = 31 |
| 2 | KEY → R2 | 0 | `ld_r2` | R2 = 6C |
| 3 | KEY → RAM | 0 | `write_en` | RAM[80] = A5 |
| 4 | RAM → R1 | 3 | `ld_r1` | R1 = A5 |
| 5 | RAM → R2 | 3 | `ld_r2` | R2 = 3C |
| 6 | R1 → RAM | 1 | `write_en` | RAM[81] = 96 |
| 7 | R2 → RAM | 2 | `write_en` | RAM[82] = 5A |
| 8 | R1 → R2 | 1 | `ld_r2` | R2 = 96 |
| 9 | R2 → R1 | 2 | `ld_r1` | R1 = 67 |
| 10 | R1 → LED | 1 | `ld_led` | LED = 67 |
| 11 | R2 → LED | 2 | `ld_led` | LED = 89 |
| 12 | RAM → LED | 3 | `ld_led` | LED = 5A |
| 13 | KEY → LED | 0 | `ld_led` | LED = FE |

表中只列实际传输的那一拍。读 RAM 时先用 `ld_ar` 装地址，再用 `read_en` 读到 `ram_q`，最后选 `sel=3` 锁存到目标。写 RAM 也要先装地址。程序在第 5 项前把 3C 写到 83 地址，在第 6、7、9、10 项前依次准备 R1=96、R2=5A、R2=67、R2=89，避免两条来源数值相同而看不出选错。

自检程序用下降沿设置控制、上升沿后 1 ns 读数。每次写入后从端口读回，并在全部写完后复查四个地址。整个过程要求 IR 保持 00。需要验证取指时，再运行本目录的 `fetch-ir.vwf`。

</details>

## 上板前

请到 [bus_lab_board0102 对应的板级工程](../../../03-board/04-bus/) 选择 Revision `bus_lab_board0102`，再核对[引脚表](../../../03-board/04-bus/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
