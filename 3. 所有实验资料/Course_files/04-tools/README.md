# 看波形、核对程序和复跑验证

[资料目录](../../) · [实验目录](../02-labs/) · [上板说明](../03-board/)

## 先看必做要求，再定位时间

打开 [index.html](../index.html) → 选必做实验 → 看 PPT 要求 → 点时间。自己指定时刻时只填数字，点“定位”或按回车。进入波形页后，看橙色虚线和每个信号最右边的值。

![选 1.1，再定位到 535 ns，核对 y 的读数](time-guide.png)

[必做要求与波形参考时刻](../02-labs/review.md) · [在 Quartus 结果窗口找时间](../../课堂PPT/01-二选一选择器.pdf#page=18)

## 波形实验台的其他操作

下载完整仓库，在文件管理器中打开 `Course_files → 04-tools`，双击 [waves.html](waves.html)。GitHub 的文件页只显示源码。如果只保存这一个 HTML，35 组波形、讲解和自测仍可离线查看，跳转到 QPF 目录和原文件需要保留仓库结构。

1. 默认只显示 13 项必做实验。查看其他内容时先切换到“选做”或“全部”，再用编号、信号名或关键词筛选，例如 `6.2`、`uaddr`、`frame_error`。小屏使用页面顶部的下拉菜单。
2. 点 **讲解片段** 回到推荐位置，点 **全程** 查看所有阶段。按 `+` 和 `−` 缩放，或按住 Shift 滚动滚轮。点击图中任意时刻，右侧一列给出该时刻每个信号的值。
3. 时间栏接收纳秒数，允许小数。用左右键或前后沿按钮跳到可见信号的变化时刻。图下的滑杆覆盖整段仿真。高频时钟过密时会显示变化段数，放大后展开。
4. 自动进制将 `uaddr` 和 `exec_uaddr` 以八进制显示，其他总线以十六进制显示。单击“对照波形”下方的时间按钮可以直接定位。第 3.10 节的 `31625.5 ns` 按钮会放大到帧错误附近。
5. 先回答“自己推一遍”，再展开参考答案。若关键信号不够，可切到 **全部信号**。
6. 在 **验收要点** 里点任一时刻，标尺会跳过去，相关信号的名称会高亮。需要时自动展开更多信号。课件链接直接指向 PDF 页码。二进制长读数完整列在图下。

![模型机第一次 OUT，左侧读指令，右侧读光标值](../02-labs/07-computer/01-basic/wave.svg)

## 用 Python 核对资料

以下命令在 `Course_files` 中运行。用 Python 3.9 或更高版本即可，脚本只依赖标准库。功能检查需要保持随附测试数据不变，建议在仓库外复制工程做自己的实验。

```powershell
python 04-tools/check.py
python 04-tools/assemble.py 02-labs/07-computer/01-basic/lesson7_user.asm --input 0x01 --count 5
python 04-tools/assemble.py 02-labs/08-programming/01-complex/complex.asm --input 0xFF
python 04-tools/assemble.py 02-labs/08-programming/04-extended/shifts.asm --input 0x01
```

- [check.py](check.py) 核对 QPF 和 QSF 引用、部分子图及初始化文件、HEX 校验和、引脚表、调试配置、VWF 和 VCD 的端口与输入。还会按实验检查组合逻辑、装载、读写、取指、控制序列和串口帧。它检查保存的结果，不调用 Quartus。
- [assemble.py](assemble.py) 组装课程示例用的 R0 指令子集，按地址打印应写入的字节，并用指令级模型预测 OUT。地址和数据可写成 `0x0A`、`0AH` 或十进制 `10`，支持标签、`.ORG`、`.BYTE`。未指定的间隙补零。基本指令为 IN、ADD、STA、OUT、JMP，移位扩展为 RR、RRC、RL、RLC。它不写入硬件，也不会替你改 VWF。
- 上述三份程序的预期输出分别为 `03 05 07 09 0B`、`06 05 0E`、`80 C0 81 03 82 41`。程序输出按低八位保留。

## 检查 Git 是否收齐文件

在完整 Git 工作副本的 `Course_files` 中运行 `python 04-tools/check_git.py`。[检查脚本](check_git.py)会列出文件计数，检查工作区缺失、未跟踪和已跟踪但命中忽略规则的情况，并用嵌套工程的样例路径测试 [.gitignore](https://github.com/uehtorecommend/heuhardware-exp/blob/main/.gitignore)。它只读文件和版本索引。下载的 ZIP 没有 Git 历史，解压后可以直接用上面的 `check.py` 核对工程。

如果新写的仿真文件没有出现在 `git status` 中，执行 `git check-ignore -v -- 文件路径` 找到具体规则。保留自己编写的测试平台和仿真脚本，重新编译生成的数据库与下载文件留在工程的输出目录。

## 重新运行可移植的 Verilog 示例

装有 Icarus Verilog 的电脑可以把 `iverilog` 和 `vvp` 所在目录加入当前会话的 PATH，再运行以下命令。整理时使用了 [MSYS2 提供的 Icarus Verilog 13.0](https://packages.msys2.org/packages/mingw-w64-ucrt-x86_64-iverilog)。

```powershell
python 04-tools/rtl_check.py --list
python 04-tools/rtl_check.py 4.2
python 04-tools/rtl_check.py 3.9 3.10 6.2 8.4
python 04-tools/rtl_check.py
```

[rtl_check.py](rtl_check.py) 从 VWF 读取激励，在临时目录生成测试平台，编译当前 Verilog 源码，再逐段对照结果。完整测试覆盖 18 个工程、19 组输入。比较时允许存储器模型在有效沿后 1 ps 才更新，并单独处理未初始化寄存器和 RAM 首次写入前的未知值。2.5 在此环境走行为模型，Quartus 综合时使用 LPM_COUNTER。

选择 4.2 或运行全部测试时，还会按第 4 次课的功能表执行 [13 种总线传输](../02-labs/04-bus/02-bus-ir/tb/tb_bus_paths.sv)。看到 `PASS  4.2   13 bus paths` 表示这组额外检查通过。它使用独立的 SystemVerilog 测试平台。

## 生成板级文件

```powershell
python 04-tools/build_board.py --list
python 04-tools/build_board.py --all --dry-run
python 04-tools/build_board.py --revision computer_schematic_board0102
```

前两条只读配置。第三条需要已安装 Quartus，并在选中工程的 `output_files` 下生成 SOF。[build_board.py](build_board.py) 不会自动连接下载器。更多操作见[板卡目录](../03-board/)。

## 仿真数据怎么来的

- 工程来自课程设计文件和配套例程。第 7 次课的运行输入是 01H，加数是 02H。波形图和查看器使用相同的端口数据。
- 原有输入未变的项目取自 ModelSim 功能仿真记录。对未记录的输入时钟，按 VWF 补齐。改过输入、控制时序或测试范围的项目，按本地已有 Quartus 功能网表做了功能级复算，能用独立 Verilog 实现复现的项目另做源码对照。这里不包含厂商仿真库或旧编译数据库。
- 仿真示例中的 UART、PS/2 采用压缩时间轴。图里的仿真周期不直接代表实物晶振。第 6 次注意八进制微地址，移位实验还要看 s=00 的约定。
- 未对整理后的全部工程重新进行 Quartus 布局布线、时序签核或实物下载。BDF、VHDL 和 Intel IP 的完整复现请按[软件与仿真步骤](../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/)运行。实物结果应以自己的编译报告、引脚核对和实验台测量为准。

## 更新离线阅读页

直接阅读时，双击 `Course_files` 里的 [index.html](../index.html) 即可。若修改过 Markdown 教程，希望同步到阅读页，可在装有 `markdown-it-py==4.0.0` 的 Python 环境里进入完整资料的 `Course_files`，执行 `python 04-tools/update_reader.py`。加上 `--check` 只检查页面是否同步。[更新脚本](update_reader.py)会同步阅读页正文和首页的推荐时间，保留 Markdown、工程和波形原文件。
