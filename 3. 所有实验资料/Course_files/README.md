# Course_files

把本目录整体复制到 `D:\HEU\Course_files` 等不含空格的英文路径。保留完整资料包，用它打开课堂 PPT、教材和报告模板。

1. **只看波形**　双击 [index.html](index.html) → 选实验 → 点时间。也可直接打开 [04-tools/waves.html](04-tools/waves.html)。
2. **自己做**　进入 [02-labs](02-labs/)，按课次、小题打开 `.qpf`。先编译，再打开同目录的 `.vwf` 做功能仿真。
3. **上板**　到 [03-board](03-board/) 选工程、Revision 和面板模式，核对管脚后在本机重新编译生成 SOF。

| 目录 | 内容 |
|---|---|
| [01-parts](01-parts/) | 框图、微代码与 UART、PS/2 例程 |
| [02-labs](02-labs/) | 8 次课的 33 个独立实验工程，含 35 组波形 |
| [03-board](03-board/) | 14 个板级工程、33 套配置、引脚表和信号说明 |
| [04-tools](04-tools/) | 波形实验台、检查脚本、汇编工具、编译入口 |

第一次打开可在本目录运行 `python 04-tools/check.py`。有 33 个实验、35 对波形、2 个参考例程通过，说明资料完整。该命令不运行 Quartus，也不连接实验台。

[必做清单和 PPT 页码](02-labs/review.md)　[路径说明](../提示：请将Course_files移动至英文路径/)　[全部资料](../)
