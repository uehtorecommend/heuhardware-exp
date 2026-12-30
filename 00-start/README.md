# 从本地安装包到第一条波形

[总目录](../README.md) · [第一次课](../02-labs/01-mux/) · [Quartus 波形操作图解](../01-courseware/support/02-Quartus波形图仿真.pdf) · [常见报错](../01-courseware/support/03-实验问题与解决方法.pdf)

这里以 Windows、Quartus Prime Lite 17.1 和同版本的 ModelSim-Altera 为例。课程的仿真器是 **ModelSim**，与《电路与电子》中的 Multisim 用途不同。只想读波形时，可以在下载仓库后打开 [离线波形查看器](../05-tools/waves.html)，无需安装软件。

## 1　找到安装文件

先把整个仓库放在简短的英文路径下，例如 `D:\HEU\hardware`。旧版 Quartus 在部分带中文、空格或过长的目录中生成仿真脚本时会报路径错误。

在资源管理器中双击 [find-quartus.cmd](find-quartus.cmd)。它只会定位安装包并在资源管理器中选中，不会安装软件、执行压缩包里的脚本或访问网络。GitHub 页面上的文件链接用于查看脚本，需要下载后在本地运行。

- 默认查找 `Quartus-lite-17.1.0.590-windows.zip`。先检查本目录的 `local` 子目录和仓库附近，再查用户的下载目录、桌面、常见下载目录及几个盘符根目录。
- 也可以把从课程渠道拿到的安装包放在 `00-start\local\`。若完整解压到该目录，保留 `setup.bat` 和 `components` 的相对位置。
- 文件另有名字或放在其他位置时，在 PowerShell 中指定路径。`--check` 只输出位置，不打开窗口。

```powershell
$env:QUARTUS_PACKAGE = 'D:\Packages\Quartus-lite-17.1.0.590-windows.zip'
.\00-start\find-quartus.cmd --check
Get-FileHash -Algorithm SHA256 -LiteralPath $env:QUARTUS_PACKAGE
```

本资料配套的本地副本大小为 3,863,430,306 字节，SHA-256 为 `2BC5C669B77B5B3AAC3055CEF0AD2E11C66191DBF2A732ED39028FA0D9AA69ED`。这个值用于对比是否为同一份副本。其他版本需按自己的来源核验。仓库不分发安装程序、安装压缩包或驱动。

## 2　装好三个组件

1. 把可信的课程安装包完整解压到空间充足的英文目录。先检查目录结构。`setup.bat` 与 `components` 同级，后者含 `QuartusLiteSetup-17.1.0.590-windows.exe`、`ModelSimSetup-17.1.0.590-windows.exe`、`cyclone-17.1.0.590.qdz` 和帮助组件。不要单独挪走 EXE 再安装。
2. 运行解压目录中的 `setup.bat`，按安装向导选择 Quartus Prime Lite、ModelSim-Altera Starter Edition 和 Cyclone IV 器件支持。安装到尽量短的英文目录。若仿真器没有随主程序安装，再从同一目录运行 ModelSim 安装程序。
3. 启动 Quartus。打开 `Tools → Options → EDA Tool Options`，把 ModelSim-Altera 路径指到实际包含 `vsim.exe` 的目录。常见结尾是 `modelsim_ase\win32aloem`。选择目录即可。
4. 在 `Assignments → Device` 中确认能选 `Cyclone IV E` 和 `EP4CE55F23C8`。如果系列缺失，回到安装程序补装器件支持。只做仿真可以先不接实验台。

## 3　打开工程并观察 y

1. 打开 `File → Open Project`，进入 [1.1 工程文件夹](../02-labs/01-mux/01-mux21/)，选择 `mux21a0102.qpf`。左侧 Hierarchy 的顶层应为 `mux21a0102`。
2. 打开同名 VHDL 文件，读 `if s = '0'` 这一段。先预测 s 的值如何决定 y，再选 `Processing → Start Compilation`。等编译结束，先消除所有 Error。
3. 用 `File → Open` 打开同目录的 `waveform.vwf`。在波形编辑器里选 `Simulation → Run Functional Simulation`。使用功能仿真观察逻辑关系。
4. 结果窗口放大到 480–540 ns。a 与 b 相同时，无法判断选中了哪一路。移到 **535 ns**，这时 s=1、a=1、b=0，y 应为 0。再移到 **15 ns**，a 和 b 仍为 1 和 0，但 s=0，y 应为 1。
5. 再做一次自己的测试。另存一份 VWF，把 s 的切换点改到 400 ns，预测 415 ns 时的 y，重跑后用时间标尺核对。

![二选一选择器的结果波形](../02-labs/01-mux/01-mux21/wave.svg)

## 4　从空白工程复现

| 步骤 | 操作 | 自检 |
|---|---|---|
| 建工程 | `File → New Project Wizard`，给新目录、工程名和顶层名，选上面的器件 | 一个目录放一个工程，顶层名和实体声明大小写一致 |
| 写电路 | `File → New` 选 VHDL、Verilog 或 Block Diagram/Schematic File，保存并加入工程 | 框图中总线写成 `D[7..0]`，总线用粗线，单信号用细线 |
| 建元件 | 需要复用子图时打开源文件，选 `File → Create/Update → Create Symbol Files for Current File` | 在顶层的 Symbol 工具里能从 Project 分类找到子图 |
| 建波形 | 编译后选 `File → New → University Program VWF`，保存到 QPF 同目录 | 先在 `Edit → Set End Time` 设总时长，再设置输入 |
| 加节点 | 在名称区双击空白行，按 `Node Finder → List` 查找管脚，选中并加入输入、输出 | 检查总线位宽，右键切换 Binary、Hexadecimal 或 Octal |
| 给激励 | 框选时间段设 0、1、Clock 或总线值，时序电路先复位 | 让数据和同步控制在有效沿前稳定，只给输入赋值 |
| 看结果 | 运行功能仿真，放大、拖动时间标尺，记录输入与输出 | 同步 RAM、寄存器需结合有效沿判断，初始未知值不能当作 0 |

## 卡住时先定位哪一步失败

- **打不开工程或工具栏灰色**。用 Open Project 打开 QPF。只打开 V、VHD 或 BDF 不会建立完整工程环境。
- **顶层未定义**。检查 Files 中有没有目标源文件，再比对 QSF 的 TOP_LEVEL_ENTITY 和实体名。更换工程编号时，父图中的子符号名、初始化文件引用和 VWF 的仿真设置也要跟着更新。
- **Node Finder 没有管脚**。先做分析与综合，确认当前工程、顶层和 Revision，再用 Pins 过滤器查找。
- **仿真仍在找旧路径**。在波形编辑器 `Simulation → Simulation Settings` 恢复本工程的默认设置，重新保存 VWF。复核生成脚本里工程名、VWF、输出目录和 EDA Tool Options，必要时在新英文目录重建波形。查看[图解第 2–6 页](../01-courseware/support/02-Quartus波形图仿真.pdf)。
- **波形看起来是一条直线**。先核对复位极性、使能、End Time，再放大数个周期。UART 和 PS/2 的快时钟在全程视图会挤在一起。
- **准备上板**。转到 [KX-CDS 目录](../03-board/)。实验工程中的部分接口只有仿真端口，下载请用板级配置。
