# 第 8 次课　复杂程序、移位指令和外设

[第 7 次](../07-computer/) · [全部实验](../README.md) · [本次课件](../../01-courseware/07-08-基本模型机与扩展.pdf)

| 必做实验 | PPT 要求 | 课件 | 工程与上板 |
|---|---|---|---|
| [8.1 基本模型机 · 复杂程序](01-complex/) | 用 IN、ADD、STA、OUT、JMP 五种基本指令自行编写复杂测试程序并仿真。 | [PPT 第 39 页](../../01-courseware/07-08-基本模型机与扩展.pdf#page=39) | [QPF](01-complex/computer0102.qpf) · [上板](../../03-board/07-08-computer/) |

先用五条基本指令独立写程序。下方的三次输出只是一种测试方案。

## 程序 A　用五条指令算三个数

1. 打开 [8.1 工程](01-complex/)和 [complex.asm](01-complex/complex.asm)。顶层和第 7 次同名，打开时确认路径包含 `08-programming`。这里采用课件代码 2 的扩展示例，多保留两次计算结果，并在结尾跳回自身。
2. 在地址 40H 留出 x，41H 写入常数 09，42H 用作结果单元。IN 先读 X，STA 保存 X。两次 ADD x 后得到 3X，再 ADD nine。每次先存结果，再输出，OUT 不改变 R0。
3. 在波形中用 SWB/SWA=01 写入，20200 ns 切到 00 读回，40400 ns 切到 11 执行。运行输入取 01。此工程的时钟周期是 5 ns，STEP 的周期是 100 ns。按本工程的时间窗核对读数。

```text
起始地址    从左到右依次写入
00          00 20 40 10 40 10 40 10 41 20 42 30 42 10 40 20
10          42 30 42 10 41 20 42 30 42 40 19
1B–3F       补 00
40          00 09 00
```

| OUT | 表达式 | X=01H | X=FFH，低八位 | 标准输入的波形位置 |
|---:|---|---|---|---|
| 1 | 3X + 9 | 0C | 06 | 44567.5 ns |
| 2 | 4X + 9 | 0D | 05 | 46367.5 ns |
| 3 | 4X + 18 | 16 | 0E | 48167.5 ns |

![三次输出与自跳转](01-complex/wave.svg)

表中常数 9 和 18 用十进制写。第三次输出后 I 保持 JMP 的操作码 40H，程序在 19H 自跳转，不会继续把数据区当作指令执行。可用下列命令先检查机器码。

```powershell
python 05-tools/assemble.py 02-labs/08-programming/01-complex/complex.asm --input 0xFF
```

<details>
<summary>展开本次选做和对照工程 · 4 个工程</summary>

| 工程、波形与问答 | 类型 | 顶层 | 实现 | 上板说明 |
|---|---|---|---|---|
| [8.2　基本模型机 · Verilog 核心](02-core/) | 选做 | [computer_core0102](02-core/computer_core0102.qpf) | Verilog | [computer_base_board0102](../../03-board/07-08-computer/) |
| [8.3　双向移位寄存器](03-shift/) | 选做 | [shift80102](03-shift/shift80102.qpf) | Verilog | [shift80102](../../03-board/07-08-computer/) |
| [8.4　支持九条指令的模型机](04-extended/) | 选做 | [computer_shift0102](04-extended/computer_shift0102.qpf) | Verilog | [computer_shift_board0102](../../03-board/07-08-computer/) |
| [8.5　PS/2 键盘电子琴](05-ps2/) | 选做 | [ps2_piano0102](05-ps2/ps2_piano0102.qpf) | Verilog | [ps2_board0102](../../03-board/08-ps2/) |

## 程序 B　把进位带入下一条指令

1. 先跑 [8.3 移位单元](03-shift/)。在上升沿令 s=11 装载 81H。m=0 时做循环移位，m=1 时由 c0 补位，移出位记在 cn。先分别测试左移 01 和右移 10。
2. 再打开 [8.4 扩展整机](04-extended/)。检查顶层 SHIFT=1，微代码是 `mem/ucode_shift64.mem`。从 [shifts.asm](04-extended/shifts.asm) 找到临时单元 40H 和常数单元 41H。41H 的加数设为 7F。
3. 用 `out_valid` 作标志，取它每次置高时的 led。输出前一拍已有进位变化，不能只对比最后一个数。

| 操作 | 操作码 | 结果 | 时刻 |
|---|---|---|---:|
| RR，循环右移 | 50 | 80 | 17850 ns |
| RRC，带进位右移 | 60 | C0 | 19130 ns |
| RL，循环左移 | 70 | 81 | 20410 ns |
| RLC，带进位左移 | 80 | 03 | 21690 ns |
| ADD，03+7F | 10 41 | 82 | 23130 ns |
| RRC，带进位右移 | 60 | 41 | 24410 ns |

![扩展模型机六次输出](04-extended/wave.svg)

**处理课件第 35 页的歧义**。表中 s=00 一行，文字写保持，数值列画了 0。[8.3](03-shift/) 跟随文字，enable=1 且 s=00 时保持。[板级版](../../03-board/07-08-computer/) 跟随数值列，enable=1 且 s=00 时清零。关闭 enable 时两版都保持。验收时应说明自己采用哪一种约定。

## 另外三种练习

- [8.2 基本机 Verilog 版](02-core/)与第 7 次的循环相加程序对应，按 out_valid 比较输出序列，注意时间轴不同。
- 用[SignalTap 的上板步骤](../../03-board/)选择基本机或移位机的 debug 配置。连接真实实验台后，先让采集等待触发，再启动程序。没有硬件时用 VCD 练习找信号。
- [8.5 PS/2 键盘电子琴](05-ps2/)独立运行。从 16H 按下，到 F0、16H 松开，依次观察 scan_code、note、speaker。仿真采用缩短的时钟周期。[实物版的引脚](../../03-board/08-ps2/)与手册里用单线外接扬声器的示例不同。

</details>

---

[第 7 次](../07-computer/) · [全部实验](../README.md) · [本次课件](../../01-courseware/07-08-基本模型机与扩展.pdf)
