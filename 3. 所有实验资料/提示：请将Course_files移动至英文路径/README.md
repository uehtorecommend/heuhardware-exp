# 请将 Course_files 移动至英文路径

**保留一份完整资料包，另复制 `Course_files` 到短英文路径。** 旧版 Quartus 遇到中文、空格或过长路径时，生成的仿真命令可能找不到文件。

1. 打开第 3 个目录，选中整个 `Course_files`，复制到 `D:\HEU\`。保留其内部目录层级。
2. 在复制后的 `Course_files\02-labs\01-mux\01-mux21` 里找到 `mux21a0102.qpf`。进 Quartus，点 `File → Open Project` 打开。
3. 编译后打开同目录的 `waveform.vwf`，点 `Simulation → Run Functional Simulation`。用 15 ns 和 535 ns 对照选择端与输出。
4. 若仿真仍报旧路径，进入波形编辑器的 `Simulation → Simulation Settings`，恢复当前工程默认设置并重新保存 VWF。

```text
D:\HEU\Course_files\
    01-parts\
    02-labs\01-mux\01-mux21\mux21a0102.qpf
    03-board\
    04-tools\waves.html
    index.html
```

只阅读教程和波形时，可以直接双击整包根目录的 `index.html`。课件、电子书、题目和模板位于其他目录，完整离线访问需要保留它们。

[工程目录](../Course_files/)　[安装与排错](../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/)　[检查工具](../Course_files/04-tools/)
