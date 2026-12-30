# 八次实验怎么做

[回到首页](../README.md) · [安装与建工程](../00-start/) · [课件](../01-courseware/) · [板卡](../03-board/) · [报告模板](../04-report/)

先看 [13 项必做实验与 PPT 要求](review.md)，按原页确认要验证的功能，再进相应工程。下载后打开 [index.html](../index.html)，可直接定位波形。选做和对照工程放在各次课的折叠区。

| 必做实验 | PPT 要求与原页 | 波形参考时刻 |
|---|---|---|
| [1.1 二选一选择器](01-mux/01-mux21/) | 用 VHDL 设计二选一选择器，仿真两种选择状态，再上板验证。 [PPT 第 3 页](../01-courseware/01-二选一选择器.pdf#page=3) | [15 ns](../05-tools/waves.html#1_1~15) · [535 ns](../05-tools/waves.html#1_1~535) |
| [2.1 2-4 译码器](02-logic/01-decoder/) | 用门电路搭译码器，遍历 BA 的四种组合，逐项核对 F3～F0。 [PPT 第 12 页](../01-courseware/02-译码器计数器寄存器.pdf#page=12) | [255 ns](../05-tools/waves.html#2_1~255) · [355 ns](../05-tools/waves.html#2_1~355) |
| [2.2 8 位计数器](02-logic/02-counter/) | 用 lpm_counter 分别验证并行置数、计数和清零，结合波形说明功能。 [PPT 第 30 页](../01-courseware/02-译码器计数器寄存器.pdf#page=30) | [295 ns](../05-tools/waves.html#2_2~295) · [325 ns](../05-tools/waves.html#2_2~325) |
| [2.3 8 位寄存器](02-logic/03-register/) | 在连续几个时钟上升沿写入不同数据，观察并解释 Q 何时更新。 [PPT 第 41 页](../01-courseware/02-译码器计数器寄存器.pdf#page=41) | [205 ns](../05-tools/waves.html#2_3~205) · [251 ns](../05-tools/waves.html#2_3~251) |
| [3.1 8 位 ALU](03-alu-memory/01-alu/) | 用本组数据仿真 32 种功能的 48 种情况，任选 5 种手算对照，再上板演示。 [PPT 第 10 页](../01-courseware/03-ALU-ROM-RAM.pdf#page=10) | [190 ns](../05-tools/waves.html#3_1~190) · [510 ns](../05-tools/waves.html#3_1~510) |
| [3.2 64 × 24 位 ROM](03-alu-memory/02-rom/) | 用 lpm_rom 和微代码 HEX 初始化 ROM，依次读出所有单元，逐字核对。 [PPT 第 29 页](../01-courseware/03-ALU-ROM-RAM.pdf#page=29) | [102 ns](../05-tools/waves.html#3_2~102) · [105.001 ns](../05-tools/waves.html#3_2~105.001) |
| [3.3 256 × 8 位 RAM](03-alu-memory/03-ram/) | 依次写入一段程序，再依次读回核对。也可写入多组数据，再指定地址读出。 [PPT 第 59 页](../01-courseware/03-ALU-ROM-RAM.pdf#page=59) | [1650.001 ns](../05-tools/waves.html#3_3~1650.001) · [3850.001 ns](../05-tools/waves.html#3_3~3850.001) |
| [4.1 总线传输](04-bus/01-bus/) | 连续写入多笔数据，全部写完再依次读到 LED。读回期间保持写使能关闭。 [PPT 第 19 页](../01-courseware/04-总线传输.pdf#page=19) | [210 ns](../05-tools/waves.html#4_1~210) · [480 ns](../05-tools/waves.html#4_1~480) |
| [5.1 时序发生器](05-timing-address/01-timing/) | 分别仿真单步和连续运行，结合电路解释一轮节拍后为何停止或继续，再上板演示。 [PPT 第 10 页](../01-courseware/05-时序与PC-AR.pdf#page=10) | [555 ns](../05-tools/waves.html#5_1~555) · [1455 ns](../05-tools/waves.html#5_1~1455) |
| [5.2 PC 与 AR](05-timing-address/02-pc-ar/) | 模拟顺序取指、插入数据访问和跳转，核对 AR 的地址序列与 PC 的变化。 **示例比课件多一拍 09。** [PPT 第 30 页](../01-courseware/05-时序与PC-AR.pdf#page=30) | [905 ns](../05-tools/waves.html#5_2~905) · [1105 ns](../05-tools/waves.html#5_2~1105) |
| [6.1 微程序控制器](06-microcontroller/01-controller/) | 核对写、读、执行三种入口及五条指令的微地址序列，说明每一步的控制信号。 [PPT 第 17 页](../01-courseware/06-微程序控制器.pdf#page=17) | [1970.001 ns](../05-tools/waves.html#6_1~1970.001) · [2130.001 ns](../05-tools/waves.html#6_1~2130.001) |
| [7.1 基本模型机 · 程序 1](07-computer/01-basic/) | 写入并读回程序 1，再运行循环加法。ADD 的两个操作数分别取两位组员的学号末两位。 [PPT 第 38 页](../01-courseware/07-08-基本模型机与扩展.pdf#page=38) | [28270 ns](../05-tools/waves.html#7_1~28270) · [38670 ns](../05-tools/waves.html#7_1~38670) |
| [8.1 基本模型机 · 复杂程序](08-programming/01-complex/) | 用 IN、ADD、STA、OUT、JMP 五种基本指令自行编写复杂测试程序并仿真。 [PPT 第 39 页](../01-courseware/07-08-基本模型机与扩展.pdf#page=39) | [46367.5 ns](../05-tools/waves.html#8_1~46367.5) · [48167.5 ns](../05-tools/waves.html#8_1~48167.5) |

## 按次课找教程

| 次课 | 动手教程 | 必做工程 | 选做或对照工程 | 读图重点 |
|---|---|---:|---:|---|
| 01 | [用 VHDL 做二选一选择器](01-mux/) | 1 | 2 | s 选中哪一路 |
| 02 | [译码器、计数器与寄存器](02-logic/) | 3 | 3 | 先清零还是先装载，哪个沿写入 |
| 03 | [运算器与存储器](03-alu-memory/) | 3 | 7 | CN 极性、ROM 字宽、RAM 同址读写 |
| 04 | [沿着总线写入和读回数据](04-bus/) | 1 | 1 | 先写后读，IR 只接收操作码 |
| 05 | [时序发生器、程序计数器与地址寄存器](05-timing-address/) | 2 | 2 | PC 暂停时 AR 如何读操作数 |
| 06 | [从微地址读懂控制信号](06-microcontroller/) | 1 | 1 | 八进制微地址与控制字 |
| 07 | [在模型机上跑通五条指令](07-computer/) | 1 | 0 | 从 OUT 对照 JMP 的去向 |
| 08 | [复杂程序、移位指令和外设](08-programming/) | 1 | 4 | 三次计算、移位进位与断码 |

## 先选阅读方式

1. **只读波形**。GitHub 内各工程的 README 已嵌入关键信号图。完整下载后双击 [waves.html](../05-tools/waves.html)，默认展示必做实验。点“选做”或“全部”可以查看其他组，用标尺、进制和前后沿按钮查看完整数据。无需联网。
2. **用 Quartus 修改**。完整复制一份小题目录，打开同名 QPF，编译后再打开 VWF。大多数文件名后缀 `0102` 是示例。先用原名复现，再在自己的副本里修改实体、符号、父图、工程设置、波形脚本及相关路径。
3. **复查仿真数据**。在仓库根目录执行 `python 05-tools/check.py`。如果有 Icarus Verilog，可以再运行 `python 05-tools/rtl_check.py` 重跑适用的 Verilog 模块。方法和边界见[验证说明](../05-tools/)。

## 为什么工程数和波形数不同

报告里的基本模型机跨两次课。第 7、8 次各保留一份顶层同名、程序不同的工程，所以有 13 个按必做任务组织的入口。另有 20 个选做或对照实现，包含第 5 次 PC/AR 的 Verilog 版。编号用于查找工程，实际分组与要求以任课教师为准。

每个工程默认运行 `waveform.vwf`。以下两个目录各有第二组输入，合计 35 组波形。

- [3.3 的 program-read.vwf](03-alu-memory/03-ram/program-read.vwf)用于模拟程序执行时的 RAM 访问顺序。
- [4.2 的 fetch-ir.vwf](04-bus/02-bus-ir/fetch-ir.vwf)只在读取操作码时装入 IR。

## 文件速查

| 扩展名 | 用途 |
|---|---|
| QPF / QSF | 打开工程 / 顶层、器件、文件清单及约束 |
| BDF / BSF | 框图实现 / 在父图中放置的元件符号，两者不能互相代替 |
| VHD / V | VHDL / Verilog 源文件 |
| HEX / MIF / MEM | 初始化内容，按各工程使用的位宽和路径选择 |
| ASM | 模型机示例程序。实际写入数据来自 VWF 或控制台 |
| VWF / VCD / SVG | 可编辑输入、端口事件、关键区间波形图 |
| SDC / STP / SOF | 时序约束、SignalTap 配置、经编译后产生的板卡下载文件 |
