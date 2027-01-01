# 从下载到看到第一条波形

**[下载实验资料 ZIP](https://github.com/uehtorecommend/heuhardware-exp/archive/refs/heads/main.zip) → 全部解压 → 双击根目录的 `index.html`。**

只拿到五个资料目录时，打开 `3. 所有实验资料 → Course_files → index.html`。

**先看必做要求**　[13 项必做清单](../3.%20所有实验资料/Course_files/02-labs/review.md)列出了 PPT 页码和验证重点。

**只想看结果**　首页选 `1.1 二选一选择器` → 点 `535 ns` → 在图最右列找 y，`y = 0`。点 `15 ns` 再看一次。无需安装 Quartus。

![从选择实验到定位 535 ns，最右列显示标尺对应的各路数值](../3.%20所有实验资料/Course_files/04-tools/time-guide.png)

## 1　找软件，选一种方式就够

| 手头有什么 | 怎么做 |
|---|---|
| 已装好 Quartus 和 ModelSim | 直接跳到第 3 步，打开 `.qpf`。 |
| 有课程发的安装包 | 进入第 2 个目录，双击 `find-quartus.cmd`。它会在文件管理器里选中安装包。 |
| 还没拿到安装包 | 打开 [Altera 官网的 Quartus Prime Lite 17.1 Windows 版](https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-edition-design-software-version-17-1-windows) → 找 `Multiple Download` → 在 `Quartus-lite-17.1.0.590-windows.tar` 这一行点 `Download`，约 5.8 GB。 |

下载后，把安装包单独解压到无空格的短英文路径，找到 `setup.bat` 和旁边的 `components` 文件夹。官网 17.1 是旧版本，按课程要求选用。若学校指定了别的版本，以当次通知为准。

<details>
<summary>没找到安装包，或只想下载单独组件</summary>

在浏览器按 `Ctrl + J` 打开下载记录，找到带 `Quartus-lite` 的文件，点文件夹图标。如果文件名没有改动，定位脚本也能识别 `Quartus-lite-17.1.0.590-windows.zip` 和同名的 `.tar`。它只查找本机文件。

官网分项下载时，在同一个目录放好 `QuartusLiteSetup-17.1.0.590-windows.exe`、`ModelSimSetup-17.1.0.590-windows.exe` 和 `cyclone-17.1.0.590.qdz`，运行 QuartusLiteSetup。分项下载的文件不需要 `setup.bat`。

- 也可以把从课程渠道拿到的安装包放在软件目录的 `local` 子目录。若完整解压到该目录，保留 `setup.bat` 和 `components` 的相对位置。
- 文件另有名字或放在其他位置时，在第 2 个目录中打开 PowerShell 指定路径。`--check` 只输出位置，不打开窗口。

```powershell
$env:QUARTUS_PACKAGE = 'D:\Packages\Quartus-lite-17.1.0.590-windows.zip'
.\find-quartus.cmd --check
Get-FileHash -Algorithm SHA256 -LiteralPath $env:QUARTUS_PACKAGE
```

课程软件安装包 ZIP 的大小为 3,863,430,306 字节，SHA-256 为 `2BC5C669B77B5B3AAC3055CEF0AD2E11C66191DBF2A732ED39028FA0D9AA69ED`。官网 TAR 内容不同，请按官网提供的信息核验。仓库不分发安装程序、安装压缩包或驱动。

</details>

## 2　装好三个组件

1. 把可信的课程安装包完整解压到空间充足的英文目录。先检查目录结构。`setup.bat` 与 `components` 同级，后者含 `QuartusLiteSetup-17.1.0.590-windows.exe`、`ModelSimSetup-17.1.0.590-windows.exe`、`cyclone-17.1.0.590.qdz` 和帮助组件。不要单独挪走 EXE 再安装。
2. 运行解压目录中的 `setup.bat`，按安装向导选择 Quartus Prime Lite、ModelSim-Altera Starter Edition 和 Cyclone IV 器件支持。安装到尽量短的英文目录。若仿真器没有随主程序安装，再从 `components` 文件夹运行 ModelSim 安装程序。
3. 启动 Quartus。打开 `Tools → Options → EDA Tool Options`，把 ModelSim-Altera 路径指到实际包含 `vsim.exe` 的目录。常见结尾是 `modelsim_ase\win32aloem`。选择目录即可。
4. 在 `Assignments → Device` 中确认能选 `Cyclone IV E` 和 `EP4CE55F23C8`。如果系列缺失，回到安装程序补装器件支持。只做仿真可以先不接实验台。

## 3　打开工程，自己跑一次

先把“3. 所有实验资料”里的整个 `Course_files` 复制到 `D:\HEU\Course_files` 等短英文路径。打开复制后的工程。保留原资料目录，方便对照课件。

**打开 `.qpf` → 编译 → 打开 `.vwf` → 运行功能仿真。**

[1.1 工程目录](../3.%20所有实验资料/Course_files/02-labs/01-mux/01-mux21/)　`Course_files → 02-labs → 01-mux → 01-mux21`

1. 打开 `File → Open Project`，进入 [1.1 工程文件夹](../3.%20所有实验资料/Course_files/02-labs/01-mux/01-mux21/)，选择 `mux21a0102.qpf`。左侧 Hierarchy 的顶层应为 `mux21a0102`。
2. 打开同名 VHDL 文件，读 `if s = '0'` 这一段。先预测 s 的值如何决定 y，再选 `Processing → Start Compilation`。等编译结束，先消除所有 Error。
3. 用 `File → Open` 打开同目录的 `waveform.vwf`。在波形编辑器里选 `Simulation → Run Functional Simulation`。使用功能仿真观察逻辑关系。
4. 结果窗口出现后，用下面的方法找到 15 ns 和 535 ns。

## 4　怎么定位具体时间

| 正在用什么 | 选时间 | 在哪里读数 |
|---|---|---|
| [离线首页](../3.%20所有实验资料/Course_files/index.html) | 选实验 → 点推荐时间。要查别的时间，在输入框填数字，点“定位”。 | 波形图的橙色虚线表示当前时刻，看图**最右一列**。 |
| [波形实验台](../3.%20所有实验资料/Course_files/04-tools/waves.html#1_1~535) | 在图上方的时间框输入 `535`，按回车或点“定位”。小数也可以，例如实验 3.10 的 `31625.5`。 | 左侧找信号名，沿同一行读右边的数。点“前一沿”“后一沿”比较变化前后。 |
| Quartus 仿真结果 | 选工具栏的箭头，拖动时间轴上的标线，看 `Master Time Bar`，直到显示 `535 ns`。拖不准就先放大附近区域。 | 看左侧的 `Value at` 列。对照[标线操作第 18 页](../3.%20所有实验资料/课堂PPT/01-二选一选择器.pdf#page=18)和[时间条图解第 19 页](../3.%20所有实验资料/课堂PPT/support/02-Quartus波形图仿真.pdf#page=19)。 |

`Set End Time` 设置的是仿真总时长。想看某一刻，移动标线即可。`1 µs = 1000 ns`，输入框按纳秒读数。

**1.1 自检**　两次采样都是 a=1、b=0。[15 ns](../3.%20所有实验资料/Course_files/04-tools/waves.html#1_1~15) 时 s=0、y=1，[535 ns](../3.%20所有实验资料/Course_files/04-tools/waves.html#1_1~535) 时 s=1、y=0。自己另存一份 VWF，把 s 的切换点改到 400 ns，先预测 415 ns 的输出再验证。

![二选一选择器的结果波形](../3.%20所有实验资料/Course_files/02-labs/01-mux/01-mux21/wave.svg)

## 进阶　从空白工程复现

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
- **仿真仍在找旧路径**。在波形编辑器 `Simulation → Simulation Settings` 恢复本工程的默认设置，重新保存 VWF。复核生成脚本里工程名、VWF、输出目录和 EDA Tool Options，必要时在新英文目录重建波形。查看[图解第 2–6 页](../3.%20所有实验资料/课堂PPT/support/02-Quartus波形图仿真.pdf)。
- **波形看起来是一条直线**。先核对复位极性、使能、End Time，再放大数个周期。UART 和 PS/2 的快时钟在全程视图会挤在一起。
- **准备上板**。转到 [KX-CDS 目录](../3.%20所有实验资料/Course_files/03-board/)。实验工程中的部分接口只有仿真端口，下载请用板级配置。
