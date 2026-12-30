# 13 项必做实验与 PPT 要求

[实验目录](README.md) · [课程考核与报告要求](../01-courseware/00-课程概述.pdf#page=29) · [软件与波形定位](../00-start/)

点实验名看步骤，点页码查 PPT。打开 [离线首页](../index.html) 后可以直接点时间。两个时刻只供对照，仿真要覆盖本行的全部要求。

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

<details>
<summary>展开选做和对照实验 · 22 组波形</summary>

| 选做或对照 | 观察重点 | 波形参考时刻 |
|---|---|---|
| [1.2 八选一选择器 · case](01-mux/02-mux81-case/) | 分清通道编号和通道数据。两轮都选第 3 号通道，核对送出的整个字节。 | [350 ns](../05-tools/waves.html#1_2~350) · [1150 ns](../05-tools/waves.html#1_2~1150) |
| [1.3 八选一选择器 · 数据选择](01-mux/03-mux81-index/) | 把 3 位的 sel 和 8 位的 y 分开读。怎样证明输出依次增大是选通的结果？ | [50 ns](../05-tools/waves.html#1_3~50) · [1550 ns](../05-tools/waves.html#1_3~1550) |
| [2.4 2-4 译码器](02-logic/04-decoder-rtl/) | 把十六进制的 f 展开成四位二进制，说明左移位数与输出位置的关系。 | [50 ns](../05-tools/waves.html#2_4~50) · [650 ns](../05-tools/waves.html#2_4~650) |
| [2.5 计数器 · 异步置数](02-logic/05-counter-rtl/) | 保持 aload 有效，只撤销 aclr。重新置数是否需要等到时钟上升沿？ | [760 ns](../05-tools/waves.html#2_5~760) · [790 ns](../05-tools/waves.html#2_5~790) |
| [2.6 寄存器 · 上升沿采样](02-logic/06-register-rtl/) | 在相邻两个上升沿之间追踪 23H，解释为什么输入出现过这个值，输出却没有。 | [85 ns](../05-tools/waves.html#2_6~85) · [155 ns](../05-tools/waves.html#2_6~155) |
| [3.3 顺序取指中插入一次数据访问](03-alu-memory/03-ram/) | 这组波形只模拟访存顺序。遇到存数指令的目标地址，要看写使能是否真的有效。 | [3701 ns](../05-tools/waves.html#3_3@program-read~3701) · [4301 ns](../05-tools/waves.html#3_3@program-read~4301) |
| [3.4 ALU · 48 组输入](03-alu-memory/04-alu-rtl/) | 用 Verilog 版的两组分支对照功能表，重点看模式位怎样改变运算。 | [650 ns](../05-tools/waves.html#3_4~650) · [2250 ns](../05-tools/waves.html#3_4~2250) |
| [3.5 ROM · 读微代码](03-alu-memory/05-rom-rtl/) | 本版用 ucode.mem 初始化。首行对应地址 00，查表时要换算行号。 | [2450.001 ns](../05-tools/waves.html#3_5~2450.001) · [2550.001 ns](../05-tools/waves.html#3_5~2550.001) |
| [3.6 ROM · 单端口 IP](03-alu-memory/06-rom-ip/) | 本扩展改用八位 ROM，增加时钟使能。比较同一地址在两种使能状态下的输出。 | [350.001 ns](../05-tools/waves.html#3_6~350.001) · [6750.001 ns](../05-tools/waves.html#3_6~6750.001) |
| [3.7 RAM · 先读后写](03-alu-memory/07-ram-rtl/) | 本版连续两拍写同一地址。对照非阻塞赋值，判断 q 读到哪一拍的内容。 | [251 ns](../05-tools/waves.html#3_7~251) · [351 ns](../05-tools/waves.html#3_7~351) |
| [3.8 RAM · 单端口 IP](03-alu-memory/08-ram-ip/) | 这个单端口 IP 另有 clken。判定写请求能否生效，要同时检查它和 wren。 | [251 ns](../05-tools/waves.html#3_8~251) · [4551 ns](../05-tools/waves.html#3_8~4551) |
| [3.9 UART · 参考电路](03-alu-memory/09-uart/) | 在讲义的欢迎语之后继续验证回显。加速波形里先认起始位，再按低位在先读数据。 | [30000 ns](../05-tools/waves.html#3_9~30000) · [31648.5 ns](../05-tools/waves.html#3_9~31648.5) |
| [3.10 UART · 接收与回显](03-alu-memory/10-uart-demo/) | 扩展版在欢迎语期间排队接收。区分停止位错误和队列溢出，再核对有效字节的发送顺序。 | [31625.5 ns](../05-tools/waves.html#3_10~31625.5) · [60784.5 ns](../05-tools/waves.html#3_10~60784.5) |
| [4.2 总线扩展 · 指令寄存器 IR](04-bus/02-bus-ir/) | 本版用 Verilog 串起两次传输。总线数值没变时，也要用选择端辨认来源。 | [3700 ns](../05-tools/waves.html#4_2~3700) · [3900 ns](../05-tools/waves.html#4_2~3900) |
| [4.2 只把操作码锁存到 IR](04-bus/02-bus-ir/) | 通过跳转指令区分操作码和目标地址。这里的访问顺序由输入波形给定。 | [12300 ns](../05-tools/waves.html#4_2@fetch-ir~12300) · [12900 ns](../05-tools/waves.html#4_2@fetch-ir~12900) |
| [5.3 四相节拍与单步请求](05-timing-address/03-timing-rtl/) | 区分单步请求和四拍输出。结合 phase 与 t，判断松开 step 会不会中断这一组。 | [255 ns](../05-tools/waves.html#5_3~255) · [555 ns](../05-tools/waves.html#5_3~555) |
| [5.4 PC 与 AR · 同信号对照](05-timing-address/04-pc-ar-rtl/) | 本例的 ar 在跳转前多出一次 09H。对照总线数据和控制线，定位多出的一拍。 | [2705 ns](../05-tools/waves.html#5_4~2705) · [2905 ns](../05-tools/waves.html#5_4~2905) |
| [6.2 微地址分支与控制字](06-microcontroller/02-controller-rtl/) | 本例用 exec_uaddr 标记当前控制字的地址。对照 uaddr，分清选好下址和取到新控制字的时刻。 | [4010 ns](../05-tools/waves.html#6_2~4010) · [4030 ns](../05-tools/waves.html#6_2~4030) |
| [8.2 基本模型机 · Verilog 核心](08-programming/02-core/) | 本例运行程序 1。沿 r0、存储器和 led 追踪同一笔结果，区分加法写回和输出。 | [4170 ns](../05-tools/waves.html#8_2~4170) · [5050 ns](../05-tools/waves.html#8_2~5050) |
| [8.3 双向移位寄存器](08-programming/03-shift/) | 使能时，独立仿真版在 s=0 时保持，板级版清零。循环移位时另看移出位的去向。 | [250 ns](../05-tools/waves.html#8_3~250) · [450 ns](../05-tools/waves.html#8_3~450) |
| [8.4 支持九条指令的模型机](08-programming/04-extended/) | 比较两种右移的最高位来源。判断带进位移入的值时，要查移位前的 fc。 | [16970 ns](../05-tools/waves.html#8_4~16970) · [18250 ns](../05-tools/waves.html#8_4~18250) |
| [8.5 PS/2 键盘电子琴](08-programming/05-ps2/) | 电子琴是教材拓展。本例用压缩时钟，重点看收帧、选音和扬声器翻转的先后。 | [5302.7 ns](../05-tools/waves.html#8_5~5302.7) · [24386.5 ns](../05-tools/waves.html#8_5~24386.5) |

</details>
