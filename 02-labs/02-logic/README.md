# 第 2 次课　译码器、计数器与寄存器

[第 1 次](../01-mux/) · [全部实验](../README.md) · [本次课件](../../01-courseware/02-译码器计数器寄存器.pdf) · [第 3 次](../03-alu-memory/)

| 必做实验 | PPT 要求 | 课件 | 工程与上板 |
|---|---|---|---|
| [2.1 2-4 译码器](01-decoder/) | 用门电路搭译码器，遍历 BA 的四种组合，逐项核对 F3～F0。 | [PPT 第 12 页](../../01-courseware/02-译码器计数器寄存器.pdf#page=12) | [QPF](01-decoder/decoder240102.qpf) · [上板](../../03-board/02-decoder/) |
| [2.2 8 位计数器](02-counter/) | 用 lpm_counter 分别验证并行置数、计数和清零，结合波形说明功能。 | [PPT 第 30 页](../../01-courseware/02-译码器计数器寄存器.pdf#page=30) | [QPF](02-counter/LabCounter0102.qpf) · [上板](../../03-board/02-counter/) |
| [2.3 8 位寄存器](03-register/) | 在连续几个时钟上升沿写入不同数据，观察并解释 Q 何时更新。 | [PPT 第 41 页](../../01-courseware/02-译码器计数器寄存器.pdf#page=41) | [QPF](03-register/LabReg0102.qpf) · [上板](../../03-board/02-register/) |

本次有三个独立顶层。先用门电路完成译码，再用异步装载计数器和上升沿寄存器区分“立即变化”与“等到时钟沿”。

## 先画 2-4 译码器

1. 在新工程中选 `File → New → Block Diagram/Schematic File`。通过 Symbol 工具放两个 INPUT、四个 OUTPUT、两个 NOT 和四个 AND2。给输入命名 A、B，给输出命名 F0–F3。
2. 约定 B 在高位。把每一项接到一个与门。F0 接非 B 和非 A，F1 接非 B 和 A，F2 接 B 和非 A，F3 接 B 和 A。交叉线要看连接点。
3. 编译后建立 800 ns 波形。A 的周期是 200 ns，B 的周期是 400 ns。先查前四段，再看是否重复。对照 [2.1 的图](01-decoder/)。

| BA | F3 F2 F1 F0 | 位置 |
|---|---|---|
| 00 | 0001 | F0 |
| 01 | 0010 | F1 |
| 10 | 0100 | F2 |
| 11 | 1000 | F3 |

## 再做 8 位计数器

1. 打开 [2.2](02-counter/) 顶层 BDF，双击自定义符号，查看它调用的 `lpm_counter`。从头搭建时可在 IP Catalog 搜索 LPM_COUNTER，选择宽度 8、方向 UP，并添加异步清零和装载端口。
2. 给 `data[7..0]`、`q[7..0]` 接总线，给 clock、aclr、aload 接单线。查看工程里的 VHDL 包装模块，确保这两个异步控制没有被接反。
3. 让时钟周期为 20 ns。先拉高清零，再释放。160 ns 装入 FA，180 ns 撤销装载。从 190 ns 数到 290 ns，应经过 FB、FC、FD、FE、FF、00。
4. 320 ns 同时请求清零和装载。此时即使 data=20H，q 也应该是 00。

![先装载再溢出，最后清零](02-counter/wave.svg)

## 最后看寄存器怎样保持

1. 按课件第 33–39 页打开 74273 的内部图，先另存至自己的工程。修改成八位寄存器，把公共时钟连到八个触发器，核对 D 与 Q 从第 7 位到第 0 位的对应关系。
2. 在保存的子图中执行 `File → Create/Update → Create Symbol Files for Current File`。回到顶层，从 Project 分类插入符号。工程同时需要 BDF 实现与用于放置的 BSF 符号。
3. 在 [2.3](03-register/) 看 200–250 ns。D 先变成 B2，Q 等到 250 ns 才跟上。

**验收练习**。为什么计数器可以在时钟沿之间改变，而寄存器不行？指出计数器的异步控制，再指出寄存器唯一的写入条件。上板分别参考[译码](../../03-board/02-decoder/)、[计数](../../03-board/02-counter/)、[寄存](../../03-board/02-register/)。

<details>
<summary>展开本次选做和对照工程 · 3 个工程</summary>

| 工程、波形与问答 | 类型 | 顶层 | 实现 | 上板说明 |
|---|---|---|---|---|
| [2.4　2-4 译码器](04-decoder-rtl/) | 选做 | [decoder24_v0102](04-decoder-rtl/decoder24_v0102.qpf) | Verilog | [decoder24_v0102](../../03-board/02-decoder/) |
| [2.5　计数器 · 异步置数](05-counter-rtl/) | 选做 | [counter80102](05-counter-rtl/counter80102.qpf) | Verilog | [counter80102](../../03-board/02-counter/) |
| [2.6　寄存器 · 上升沿采样](06-register-rtl/) | 选做 | [reg8_v0102](06-register-rtl/reg8_v0102.qpf) | Verilog | [reg8_v0102](../../03-board/02-register/) |

[2.4 的 Verilog](04-decoder-rtl/)可以和 2.1 的门电路对照。

再用 [2.5](05-counter-rtl/) 观察清零撤销但装载仍有效的不同情况。

在 [2.6](06-register-rtl/) 看 75–140 ns，短暂的 23H 没有被任何上升沿采到。

</details>

---

[第 1 次](../01-mux/) · [全部实验](../README.md) · [本次课件](../../01-courseware/02-译码器计数器寄存器.pdf) · [第 3 次](../03-alu-memory/)
