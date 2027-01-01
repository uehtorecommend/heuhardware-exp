# 3.3　256 × 8 位 RAM

**PPT 要求**　依次写入一段程序，再依次读回核对。也可写入多组数据，再指定地址读出。

[PPT 第 59 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=59) · [PPT 第 53 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=53) · [PPT 第 60 页（选做）](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=60)

**对照提示**　先做 waveform.vwf。第 60 页的取指与数据访问是选做。

[第 3 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/03-ALU-ROM-RAM.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/03-ram/)

**必做 · BDF**　顶层 `RAM0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [RAM0102.qpf](RAM0102.qpf)，查看[顶层设计](RAM0102.bdf)和[工程设置](RAM0102.qsf)。
2. 核对地址和数据都是 8 位。把 we、clock、address、data、q 排在一起。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 开始时 we=1，每个地址保持两个时钟周期。2000 ns 撤销写使能，2200 ns 开始从 00 读回。

第二份波形是选做，单独模拟读地址序列。普通数据 34H 来自课件的 RAM 示例。第 7 次整机程序另有自己的加数。

## 先写程序，再按地址读回

![先写程序，再按地址读回](wave.svg)

写入期间地址 01 存入 10。读回时，2400 ns 选地址 01，2450 ns 上升沿后 q=10。读阶段即使 data 保持 34，也不会改写 RAM。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#3_3)

**验收要点**　跟踪同一个存储单元，区分输入端当前的数据和先前写入的内容。

- [1650.001 ns](../../../04-tools/waves.html#3_3~1650.001)　找出写到 08 地址的字节，在课件程序表中标出它的位置。　`clock · we · address · data · q`
- [3850.001 ns](../../../04-tools/waves.html#3_3~3850.001)　再次访问 08 时，data 和 q 已不同。哪一个能证明原值还在？　`clock · we · address · data · q`

**自己试**　在副本中只改写入 08 的字节，重新仿真，检查 07 和 0A 的读数是否也变了。

**对照资料**　[第 3 次课 · 第 52–53 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=52) · [第 3 次课 · 第 59 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=59)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　把 we 一直留在 1，第二轮再访问地址 01 时会发生什么？</summary>

再次访问会发生写入，若此时 data 仍是 34，原来的 10 就会被 34 覆盖。

</details>

<details>
<summary>选做 · 依照第 60 页模拟取指和数据访问</summary>

## 顺序取指中插入一次数据访问

1. 打开 program-read.vwf。前 12 次写入准备 00 至 0B 的内容，后半段只改变地址。
2. 在 2400 ns 后按 00、01、02、0A、03、04、0B、05、06、0B、07、08 的顺序读。

![顺序取指中插入一次数据访问](program-read.svg)

3100 ns 后地址 0A 返回 34。下一次访问地址 03，回到顺序指令流。0B 这里预置为 00，这组单独的 RAM 激励不执行加法。

[输入 VWF](program-read.vwf) · [结果 VCD](program-read.vcd) · [静态图](program-read.svg) · [离线查看器](../../../04-tools/waves.html#3_3@program-read)

**验收要点**　这组波形只模拟访存顺序。遇到存数指令的目标地址，要看写使能是否真的有效。

- [3701 ns](../../../04-tools/waves.html#3_3@program-read~3701)　读完 04 后转到 0B，此拍有没有写入动作？　`clock · we · address · q`
- [4301 ns](../../../04-tools/waves.html#3_3@program-read~4301)　读完 06 后又到 0B，对照上次读数，能否据此验证存数？　`clock · we · address · q`

**自己试**　在副本中把第一次访问 0B 改成写入 5A，保留第二次读出，自己核对结果。

**对照资料**　[第 3 次课 · 第 53 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=53) · [第 3 次课 · 第 60 页](../../../../课堂PPT/03-ALU-ROM-RAM.pdf#page=60)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　为什么 02 地址内存放的 0A 与 0A 地址内存放的 34 含义不同？</summary>

地址 02 存的是 ADD 的地址字节 0A，地址 0A 存的 34 才是参加运算的数据。取指、取地址、取数据需要区分。

</details>

</details>

## 上板前

请到 [RAM0102 对应的板级工程](../../../03-board/03-ram/) 选择 Revision `RAM0102`，再核对[引脚表](../../../03-board/03-ram/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
