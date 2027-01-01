# 6.2　微地址分支与控制字

[第 6 次完整教程](../README.md) · [同次课件](../../../../课堂PPT/06-微程序控制器.pdf) · [安装与仿真](../../../../../2.%20实验所需软件%5BQuartus%20Prime%20Lite%5D下载安装/) · [上板说明](../../../03-board/06-controller/)

**选做 · Verilog**　顶层 `micro_controller0102`，器件 `EP4CE55F23C8`。

1. 把整个工程目录复制到简短的英文路径。用 `File → Open Project` 打开 [micro_controller0102.qpf](micro_controller0102.qpf)，查看[顶层设计](micro_controller0102.v)和[工程设置](micro_controller0102.qsf)。
2. 先在三个控制台阶段之间给 rst 脉冲，使控制器回到入口。T1 取控制字并记下 exec_uaddr，T2 更新顺序微地址，T4 合入分支。
3. 执行 `Processing → Start Compilation`。完成后打开 [waveform.vwf](waveform.vwf)，选 `Simulation → Run Functional Simulation`。
4. 进入执行阶段后，把 ir 依次换成 00、10、20、30、40。观察 3870、3950、4030 ns 以及后续每隔 80 ns 的地址。

本工程使用的程序或初始化文件包括 [ucode.mem](mem/ucode.mem)、[ucode_shift64.mem](mem/ucode_shift64.mem)。

切换写、读和执行前均重新复位。exec_uaddr 是取 ROM 时保存的地址，uaddr 可以在当前微周期内提前改变。

## 把执行中的地址和下一地址分开

![把执行中的地址和下一地址分开](wave.svg)

4030 ns 对应八进制 11，4350 ns 对应 06，控制字为 959A01。这里判断执行序列应读 exec_uaddr。

[输入 VWF](waveform.vwf) · [结果 VCD](waveform.vcd) · [静态图](wave.svg) · [离线查看器](../../../04-tools/waves.html#6_2)

**验收要点**　本例用 exec_uaddr 标记当前控制字的地址。对照 uaddr，分清选好下址和取到新控制字的时刻。

- [4010 ns](../../../04-tools/waves.html#6_2~4010)　T4 已选好 ADD 入口，此时控制字还属于哪个微地址？　`t · ir · uaddr · exec_uaddr · word`
- [4030 ns](../../../04-tools/waves.html#6_2~4030)　进入下一轮 T1，哪两项一起更新？　`t · uaddr · exec_uaddr · word`

**自己试**　找到 STA 的操作码 20H，在纸上列出同样两拍的微地址。

**对照资料**　[第 6 次课 · 第 13 页](../../../../课堂PPT/06-微程序控制器.pdf#page=13) · [第 6 次课 · 第 24 页](../../../../课堂PPT/06-微程序控制器.pdf#page=24)　[其他实验的要点](../../review.md)

<details>
<summary>验收自测　只拨动 swb 和 swa 而不给控制器重新进入 00 的机会，会一直走哪一条路径？</summary>

第一次进入写命令后，21 → 24 → 30 会继续循环。切换开关后还要使微地址回到能识别新命令的入口。

</details>

## 上板前

请到 [micro_controller_board0102 对应的板级工程](../../../03-board/06-controller/) 选择 Revision `micro_controller_board0102`，再核对[引脚表](../../../03-board/06-controller/pins.csv)。先读本目录的仿真波形，下载时使用板级工程重新编译得到的 SOF。
