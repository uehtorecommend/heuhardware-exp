# KX-CDS 上板与引脚

[资料目录](../../) · [仿真工程](../02-labs/) · [原始引脚分配表 2.0](kx-cds-pins.xlsx) · [实验台使用方法](../../课堂PPT/support/01-KX-CDS实验台使用方法.pdf)

按电路选一行，进入后看面板步骤和引脚表。14 个工程共 33 套可选配置，均面向 **Cyclone IV E · EP4CE55F23C8**。每套配置的顶层、电路、引脚和时序约束配套使用。

## 先选工程和面板模式

| 电路与操作 | 工程 | 模式 | 候选 Revision |
|---|---|---:|---|
| [选择器](01-mux/) | [mux21a0102.qpf](01-mux/mux21a0102.qpf) | 0 / 5 | `mux21a0102`、`mux8_8_board0102`、`mux81_board0102` |
| [译码器](02-decoder/) | [decoder240102.qpf](02-decoder/decoder240102.qpf) | 5 | `decoder240102`、`decoder24_v0102` |
| [计数器](02-counter/) | [LabCounter0102.qpf](02-counter/LabCounter0102.qpf) | 0 | `LabCounter0102`、`counter80102` |
| [寄存器](02-register/) | [LabReg0102.qpf](02-register/LabReg0102.qpf) | 0 | `LabReg0102`、`reg8_v0102` |
| [运算器](03-alu/) | [ALU0102.qpf](03-alu/ALU0102.qpf) | 1 | `ALU0102`、`alu181_80102` |
| [只读存储器](03-rom/) | [ROM0102.qpf](03-rom/ROM0102.qpf) | 0 | `ROM0102`、`rom64x240102`、`rom_1port_ip0102` |
| [读写存储器](03-ram/) | [RAM0102.qpf](03-ram/RAM0102.qpf) | 1 | `RAM0102`、`ram256x80102`、`ram_1port_ip0102` |
| [串口通信](03-uart/) | [uart_test0102.qpf](03-uart/uart_test0102.qpf) | 5 | `uart_test0102`、`uart_board0102` |
| [总线](04-bus/) | [BUS0102.qpf](04-bus/BUS0102.qpf) | 0 / 1 | `BUS0102`、`bus_lab_board0102` |
| [节拍发生器](05-timing/) | [Timing0102.qpf](05-timing/Timing0102.qpf) | 5 | `Timing0102`、`timing40102` |
| [PC 与 AR](05-pc-ar/) | [PC_AR0102.qpf](05-pc-ar/PC_AR0102.qpf) | 0 | `PC_AR0102` |
| [微程序控制器](06-controller/) | [uController0102.qpf](06-controller/uController0102.qpf) | 0 | `uController_board0102`、`micro_controller_board0102` |
| [模型机与移位](07-08-computer/) | [computer0102.qpf](07-08-computer/computer0102.qpf) | 0 | `computer_schematic_board0102`、`computer_base_board0102`、`computer_shift_board0102`、`shift80102`、`computer_base_debug0102`、`computer_shift_debug0102` |
| [PS/2 电子琴](08-ps2/) | [ps2_board0102.qpf](08-ps2/ps2_board0102.qpf) | 5 | `ps2_board0102` |

## 从接线到下载

1. 看核心板型号，按所在小节确认 KX-CDS 模式、跳线、电源和复位极性。接线前断电。尤其注意左下十芯口和右上 JQ18 的同名拨码信号对应不同管脚。
2. 打开本目录内的 QPF，进入 `Project → Revisions`。选择上表及子页中对应的配置并设为当前版本。用 `Assignments → Pin Planner` 抽查端口方向、Location 和 IO Standard。
3. 执行 `Processing → Start Compilation`。在 Compilation Report 的 Fitter 报告中核对管脚。编译成功且 Assembler 生成了当前版本的 SOF，再进行下一步。
4. 在 `Tools → Programmer` 的 Hardware Setup 中选择实际的 USB-Blaster，模式选 JTAG。核对识别出的器件和板子一致，添加 `output_files/<Revision>/<Revision>.sof`，勾选 Program/Configure，点 Start，进度到 100% 后复位测试。
5. 测试模型机时还要用控制台写入程序，再读回核对。VWF 是仿真输入，仿真波形不会跟随 SOF 下载。按键切换一次可能出现多个边沿，手动时钟优先用板载脉冲源。

![KX-CDS 核心板标注图，来源为引脚分配表](kx-cds-board.png)

### 先核对这几组信号

| 用途 | 位置与引脚 | 说明 |
|---|---|---|
| 20 MHz / 50 MHz | B11 / G22 | UART 与 PS/2 板级版用 B11，Verilog 模型机板级版用 G22 |
| 左下十芯口 DOUT1–5 | G4、H4、J4、J3、B2 | ALU 和 BUS 使用，按键和拨码功能查各工程表 |
| 扩展板 DB10 / DB11 | AA14 / AB15 | UART 的 RX / TX，接线前确认模块方向及共地 |
| PS/2 时钟 / 数据 | L22 / L21 | 按参考工程选用，连接器需对照实物 |
| 核心板蜂鸣器 | C20 | PS/2 电子琴使用。第 1 次选择器走扩展板 DBT1 |
| 扩展板时钟 | W22 / W21 | 分别是 CLKB0 / CLKB1，选择器演示要接 J13 时钟源 |

## 从命令行生成 SOF

在 `Course_files` 中使用 Python 3.9 或更高版本。先看列表和预览，安装 Quartus 后运行最后一条。命令只负责本地编译，不连接板卡。

```powershell
python 04-tools/build_board.py --list
python 04-tools/build_board.py --all --dry-run
python 04-tools/build_board.py --revision mux21a0102
```

如果未将 Quartus 加入 PATH，可用 `--quartus` 指定本地 `quartus_sh.exe` 的完整路径。用 `--all` 依次构建 33 个版本时需要较长时间和额外磁盘空间。输出目录已被 Git 忽略。

## SignalTap 观察模型机

1. 在 [整机工程](07-08-computer/) 选 `computer_base_debug0102` 或 `computer_shift_debug0102`。打开相同名字的 STP，选择已连接的下载器并编译该配置。
2. 下载匹配的 SOF。先写入并校验程序，把采样时钟选为工程里的 `clk50`。在信号列表中定位 `out_valid`、`pc`、`ir`、`led`、`uaddr`。
3. 把 `out_valid` 的上升沿作为触发条件，先启动采集，再让控制台进入执行状态。读触发附近的 `led`，再通过 `ir` 判断是哪条指令产生了输出。
4. 若提示节点找不到，先检查当前 Revision、STP 和 SOF 的文件名是否相同。按 50 MHz 采样时，连续指令之间的间隔可能超出单个采样窗口。可分次触发观察。

仓库提供可重建的源工程、QSF、SDC 和两份 STP。这里的引脚已按表核对。下载、按钮电平、时序裕量和 SignalTap 实测仍需在相应的实验台上确认。
