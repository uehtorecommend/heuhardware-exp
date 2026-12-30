# heuhardware-exp
哈工程HEU《计算机硬件综合课程设计》课程资料

全套资源合集，适用19版与24版培养方案。

26版可供参考，但不排除换题可能。

## 资源内容
1. 实验必备软件`Quartus Prime`、`ModelSim`（注意：不是《电路与电子I》系列课程的 `Multisim` ） 全套软件资源和下载安装教程
2. 全部课程课件（8次课的所有课件）、参考书目电子版、部分选做实验单独讲解、引脚约束图
3. 所有实验的代码、框图（包括必做内容、选做内容），仿真波形图及其讲解（参照波形图验收时讲解会用到），选做实验包含的引脚约束，板卡文件。
4. 实验报告模板（需要将工程文件截图上传模板）

## 特别提醒
本实验课程学分为1（24版），26版中该课程学分为**2**，开课时间为第2~5周（不同专业时间不同，部分专业8-12周，13-16周均有开设），考察类型为考查课。该课程对**优秀率存在限制**，若需要达到优秀评级，需提交**所有工程源文件**，并在必做实验中完整按照仿真要求设计仿真波形，理解波形与电路含义，并在验收过程中回答老师提问。

因而，若你的工程文件大部分为AI生成，请**自行检查，并充分理解各组成部分。**

当然，只要课上手绘认真做，课后当然也可以用AI补全内容。

选做实验重要程度较低，仅在**同等必做实验分数**情况下以选做实验完成程度区分位次。

如果这份实验教程有帮助到你，欢迎为我的项目标记Star！

如果针对实验教程有任何修改建议、错误指正以及内容拓展和其他内容建议，欢迎通过`Issues`功能和`Pull Request`功能提出相关建议。

---

## 从这里开始

**先做 [13 项必做实验](02-labs/review.md)**。点实验名看操作，点页码查课件。GitHub 预览若停在首页，可在下载后的 PDF 中输入所标页码。

**[下载实验资料 ZIP](https://github.com/uehtorecommend/heuhardware-exp/archive/refs/heads/main.zip) → 全部解压 → 双击 `index.html`**　已下载的同学直接打开首页。资料包与安装包分开。

| 我想做什么 | 最短路线 |
|---|---|
| **看波形时间** | 首页选必做实验 → 看 PPT 要求 → 点时间 → 看橙色虚线和图右侧的读数。试试 `1.1` 的 `15 ns` 和 `535 ns`。**不用装软件**。 |
| **下载软件** | 已有课程包，双击 `00-start\find-quartus.cmd` 定位。没有包，打开[官方 17.1 下载页](https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-edition-design-software-version-17-1-windows) → `Multiple Download` → 下载 `.tar` 整包。 |
| **自己跑一次** | 安装包解压 → `setup.bat` → 装好 Quartus、ModelSim 和 Cyclone IV → [打开 1.1 工程并仿真](00-start/)。 |

### 必做实验与 PPT 要求

| 必做实验 | PPT 要求 | 课件原页 |
|---|---|---|
| [1.1 二选一选择器](02-labs/01-mux/01-mux21/) | 用 VHDL 设计二选一选择器，仿真两种选择状态，再上板验证。 | [PPT 第 3 页](01-courseware/01-二选一选择器.pdf#page=3) |
| [2.1 2-4 译码器](02-labs/02-logic/01-decoder/) | 用门电路搭译码器，遍历 BA 的四种组合，逐项核对 F3～F0。 | [PPT 第 12 页](01-courseware/02-译码器计数器寄存器.pdf#page=12) |
| [2.2 8 位计数器](02-labs/02-logic/02-counter/) | 用 lpm_counter 分别验证并行置数、计数和清零，结合波形说明功能。 | [PPT 第 30 页](01-courseware/02-译码器计数器寄存器.pdf#page=30) |
| [2.3 8 位寄存器](02-labs/02-logic/03-register/) | 在连续几个时钟上升沿写入不同数据，观察并解释 Q 何时更新。 | [PPT 第 41 页](01-courseware/02-译码器计数器寄存器.pdf#page=41) |
| [3.1 8 位 ALU](02-labs/03-alu-memory/01-alu/) | 用本组数据仿真 32 种功能的 48 种情况，任选 5 种手算对照，再上板演示。 | [PPT 第 10 页](01-courseware/03-ALU-ROM-RAM.pdf#page=10) |
| [3.2 64 × 24 位 ROM](02-labs/03-alu-memory/02-rom/) | 用 lpm_rom 和微代码 HEX 初始化 ROM，依次读出所有单元，逐字核对。 | [PPT 第 29 页](01-courseware/03-ALU-ROM-RAM.pdf#page=29) |
| [3.3 256 × 8 位 RAM](02-labs/03-alu-memory/03-ram/) | 依次写入一段程序，再依次读回核对。也可写入多组数据，再指定地址读出。 | [PPT 第 59 页](01-courseware/03-ALU-ROM-RAM.pdf#page=59) |
| [4.1 总线传输](02-labs/04-bus/01-bus/) | 连续写入多笔数据，全部写完再依次读到 LED。读回期间保持写使能关闭。 | [PPT 第 19 页](01-courseware/04-总线传输.pdf#page=19) |
| [5.1 时序发生器](02-labs/05-timing-address/01-timing/) | 分别仿真单步和连续运行，结合电路解释一轮节拍后为何停止或继续，再上板演示。 | [PPT 第 10 页](01-courseware/05-时序与PC-AR.pdf#page=10) |
| [5.2 PC 与 AR](02-labs/05-timing-address/02-pc-ar/) | 模拟顺序取指、插入数据访问和跳转，核对 AR 的地址序列与 PC 的变化。 **示例比课件多一拍 09。** | [PPT 第 30 页](01-courseware/05-时序与PC-AR.pdf#page=30) |
| [6.1 微程序控制器](02-labs/06-microcontroller/01-controller/) | 核对写、读、执行三种入口及五条指令的微地址序列，说明每一步的控制信号。 | [PPT 第 17 页](01-courseware/06-微程序控制器.pdf#page=17) |
| [7.1 基本模型机 · 程序 1](02-labs/07-computer/01-basic/) | 写入并读回程序 1，再运行循环加法。ADD 的两个操作数分别取两位组员的学号末两位。 | [PPT 第 38 页](01-courseware/07-08-基本模型机与扩展.pdf#page=38) |
| [8.1 基本模型机 · 复杂程序](02-labs/08-programming/01-complex/) | 用 IN、ADD、STA、OUT、JMP 五种基本指令自行编写复杂测试程序并仿真。 | [PPT 第 39 页](01-courseware/07-08-基本模型机与扩展.pdf#page=39) |

![1.1 波形定位示意图，选实验、点 535 ns、在 y 这一行读数](05-tools/time-guide.png)

**找其他时刻**　在首页选好实验，输入数字再点“定位”。例如选 `7.1`，输入 `38670`，看 `led`。在 Quartus 里操作请看[时间标线图解第 18 页](01-courseware/01-二选一选择器.pdf#page=18)。

[软件安装与排错](00-start/) · [课件与教材](01-courseware/) · [33 个实验工程](02-labs/) · [必做清单与时间表](02-labs/review.md) · [引脚与上板](03-board/) · [报告模板](04-report/report-template.docx) · [离线工具](05-tools/)

<details>
<summary>看图对照 1.1 的两个时刻</summary>

![二选一选择器在 15 ns 和 535 ns 的两条选通路径](05-tools/mux-compare.png)

</details>

### 验收时怎样讲一张波形图

以[第 7 次课](02-labs/07-computer/)为例，运行前把 02H 写入 RAM 的 0AH 单元，运行时从开关输入 01H。在下图中，I=30H 说明正在执行 OUT。38670 ns 时 led 锁存 03H。继续向右看，40270 ns 的 PC 从 09H 跳回 01H，下一轮跳过 IN，因而第二次会输出 05H。

![模型机第一次 OUT 与 JMP 回跳的仿真波形](02-labs/07-computer/01-basic/wave.svg)

### 课前准备和验收

- [本地安装入口](00-start/find-quartus.cmd)可以在 Windows 上定位已有的 Quartus 17.1 安装包。软件准备和工具配置见[安装步骤](00-start/)。
- [参考元件与示例](01-courseware/parts/)包括框图、微代码、UART 和 PS/2 电路。想从空白工程开始，可以对照课件逐个搭建。
- [KX-CDS 上板目录](03-board/)按电路列出了 Revision、面板模式和[引脚分配表](03-board/kx-cds-pins.xlsx)。确认器件为 `EP4CE55F23C8` 后，再在本地编译对应版本，生成 SOF。
- [波形检查与汇编工具](05-tools/)可以核对示例结果、重跑适用的 Verilog 仿真，把模型机程序转成 RAM 写入表。完整编译与上板请用实际工程和实验台核验。
- 写报告前先看[截图清单](04-report/)，检查信号名、时间刻度、进制和读数是否完整。
