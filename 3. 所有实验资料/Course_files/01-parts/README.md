# 配套元件、微代码及外设例程

[回到课件](../../课堂PPT/README.md) · [直接运行实验](../02-labs/) · [KX-CDS 上板](../03-board/)

这里保留从空白工程搭电路时会用到的参考文件。同名元件在不同课次的端口可能不同，先看符号再复制。已经打开第 6–8 次课完整工程的同学不需要拿这些文件覆盖现有模块。

## 搭框图

1. 新建空白工程，选 `EP4CE55F23C8`。把要用的 BDF 复制进工程目录，执行 `Project → Add/Remove Files in Project`。
2. 先看 [Timing](schematic/Timing.bdf)、[微地址寄存器](schematic/uARReg.bdf)、[微控制](schematic/uControl.bdf) 和译码器 [2-4](schematic/decode2_4.bdf)、[A](schematic/decodea.bdf)、[B](schematic/decodeb.bdf)、[C](schematic/decodec.bdf)。分别打开需要复用的子图，在 `File → Create/Update` 中生成符号。
3. 在自己的顶层图里插入子图。连总线前检查位宽，单独确认复位的有效电平和 T1–T4 的接法。寄存器组可对照 [RegControl](schematic/RegControl.bdf) 和 [Registers_3](schematic/Registers_3.bdf)。
4. 安排移位扩展时，先读 [SHEFT.vhd](schematic/SHEFT.vhd) 的装载、左移、右移与保持，再对照 [8.3 的测试](../02-labs/08-programming/03-shift/)。不同版本的保持条件见该页。

## 选微代码

| 文件 | 深度与宽度 | 什么时候用 |
|---|---|---|
| [base64.hex](memory/base64.hex) | 64 × 24 | 6 位微地址的基本模型机，首字为 `018110` |
| [base128.hex](memory/base128.hex) | 128 × 24 | 参考包中地址空间较大的原版，检查地址宽度后再选 |
| [shift128.hex](memory/shift128.hex) | 128 × 24 | 带移位的原始控制表，首字为 `018108`，分支入口也随之改变 |

这里的 64 和 128 指存储字数。给 ROM 指定文件时，在 IP 的初始化设置或 BDF 的 `LPM_FILE` 参数中填实际文件名。第 3 次课 ROM 练习中还有一段专门用于观察读数的测试字，别直接用它替换整机的控制表。第 8 次 Verilog 扩展工程自带它要读的 `mem/ucode_shift64.mem`。

## 外设参考

- [UART 工程](uart/uart_test.qpf)配合[接线讲义](../../课堂PPT/support/07-UART接线与调试.pdf)使用。按顶层的 20 MHz 调整了 SDC 和测试时钟，清理了未使用的调试路径，回车换行改用十六进制字节。[测试平台](uart/uart_test_tb.v)收完欢迎语即结束。若使用 Icarus Verilog，在 `uart` 目录执行下面两条命令。
- [PS/2 电子琴](ps2/PIANO.qpf)保留旧版 [PIANO.bdf](ps2/PIANO.bdf) 和 PLL 参考文件。将旧配置里缺失的 `PS2Interface.vhd` 指向实际声明该实体的 `PS2.vhd`，并去掉旧下载链路径。只需查看示范用元件时，打开主框图即可。

```powershell
iverilog -g2005 -s uart_test_tb -o uart.vvp src/uart_test.v src/uart_rx.v src/uart_tx.v uart_test_tb.v
vvp uart.vvp
```

使用 ModelSim 时，在 Transcript 窗口将工作目录切换到包含 `uart_test.qpf` 的 [uart](uart/) 文件夹，输入 `do start.do`。这个[启动脚本](uart/start.do)会编译收发模块和测试平台，显示复位、收发引脚与解码结果。时钟周期为 50 ns，接收满 13 个字节后停下，最后两个字节为 `0D 0A`。

本目录两套旧版例程用于读源码。实际下载优先用带独立复位、引脚和时序说明的 [UART 板级工程](../03-board/03-uart/) 或 [PS/2 板级工程](../03-board/08-ps2/)。
