"""Read-only Git checks for the course repository. Python 3.9+."""
from collections import Counter
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]

# Probe nested paths as well as the root. Patterns with a slash in .gitignore
# otherwise easily miss all nested Quartus projects.
SOURCES = (
    "1. 课程大纲，上课安排和简要总结/01-计算机硬件综合课程设计教学大纲.pdf",
    "1. 课程大纲，上课安排和简要总结/02-八次课安排.md",
    "1. 课程大纲，上课安排和简要总结/03-三个实验项目总结.md",
    "3. 所有实验资料/电子教材/textbook.pdf",
    "3. 所有实验资料/Course_files/index.html",
    "5. 实验报告模板及参考示例/参考示例/波形/1_1.svg",
    "4. 实验考试（包含预习测试和总测试）题目及答案/自测.html",
    "4. 实验考试（包含预习测试和总测试）题目及答案/01-预习测试/01-题干与选项.md",
    "4. 实验考试（包含预习测试和总测试）题目及答案/02-总测试/01-题干与选项.md",
    "4. 实验考试（包含预习测试和总测试）题目及答案/01-预习测试/02-参考答案与解析.md",
    "4. 实验考试（包含预习测试和总测试）题目及答案/02-总测试/02-参考答案与解析.md",
    "4. 实验考试（包含预习测试和总测试）题目及答案/04-微程序与波形核对.md",
    "4. 实验考试（包含预习测试和总测试）题目及答案/03-同题换序对照.md",
    ".gitignore", "5. 实验报告模板及参考示例/实验报告写作示例.docx", "2. 实验所需软件[Quartus Prime Lite]下载安装/find-quartus.cmd", "3. 所有实验资料/课堂PPT/lesson.pdf",
    "3. 所有实验资料/课堂PPT/support/notes.docx", "5. 实验报告模板及参考示例/report-template.docx",
    "3. 所有实验资料/Course_files/01-parts/uart/start.do", "3. 所有实验资料/Course_files/02-labs/project/rtl/uart.sv",
    "3. 所有实验资料/Course_files/02-labs/project/ROM0102.qpf", "3. 所有实验资料/Course_files/02-labs/project/ROM0102.qsf",
    "3. 所有实验资料/Course_files/02-labs/project/ROM0102.bdf", "3. 所有实验资料/Course_files/02-labs/project/ROM0102.bsf",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/testbench.v", "3. 所有实验资料/Course_files/02-labs/project/simulation/tb.vhd",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/qsim/inspect.do", "3. 所有实验资料/Course_files/02-labs/project/work/test.sv",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/source.vwf", "3. 所有实验资料/Course_files/02-labs/project/waveform.vcd",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/memory/init.mem", "3. 所有实验资料/Course_files/03-board/project/pins.csv",
    "3. 所有实验资料/Course_files/03-board/project/clock.sdc", "3. 所有实验资料/Course_files/03-board/project/debug.stp",
    "3. 所有实验资料/Course_files/03-board/project/mem/data.hex", "3. 所有实验资料/Course_files/03-board/project/mem/data.mif",
)
PRODUCTS = (
    "2. 实验所需软件[Quartus Prime Lite]下载安装/local/setup.bat",
    "2. 实验所需软件[Quartus Prime Lite]下载安装/components/QuartusLiteSetup.exe",
    "2. 实验所需软件[Quartus Prime Lite]下载安装/CycloneIV.qdz",
    "2. 实验所需软件[Quartus Prime Lite]下载安装/Quartus-lite.tar",
    "3. 所有实验资料/课堂PPT/lesson.mkv",
    "3. 所有实验资料/课堂PPT/recording.mp4",
    "5. 实验报告模板及参考示例/参考示例/working.docx",
    "5. 实验报告模板及参考示例/参考示例/review.pdf",
    "2. 实验所需软件[Quartus Prime Lite]下载安装/local/readme.txt", "2. 实验所需软件[Quartus Prime Lite]下载安装/setup.exe", "archive.tar.gz",
    "3. 所有实验资料/课堂PPT/lesson.mp4", "3. 所有实验资料/课堂PPT/recording.webm",
    "3. 所有实验资料/Course_files/02-labs/project/db/builder.cdb", "3. 所有实验资料/Course_files/02-labs/project/output_files/test.sof",
    "3. 所有实验资料/Course_files/02-labs/project/incremental_db/comp.v", "3. 所有实验资料/Course_files/02-labs/project/proj.qws",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/qsim/ROM0102.do", "3. 所有实验资料/Course_files/02-labs/project/work/_vmake",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/qsim/work/_info", "3. 所有实验资料/Course_files/02-labs/project/ROM0102.pin",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/modelsim/ROM0102_modelsim.xrf",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/qsim/work/_lib1_0.qpg",
    "3. 所有实验资料/Course_files/02-labs/project/simulation/qsim/x.sft", "3. 所有实验资料/Course_files/02-labs/project/a.msim.vcd",
    "3. 所有实验资料/Course_files/03-board/project/tmp/pin.db", "3. 所有实验资料/Course_files/03-board/project/test.fit.summary",
    "5. 实验报告模板及参考示例/working.docx", "5. 实验报告模板及参考示例/working.pdf", "5. 实验报告模板及参考示例/~$draft.docx",
    "3. 所有实验资料/课堂PPT/~$notes.docx", ".env", "work.zip", "build.jic",
)


def git(*args, data=None):
    result = subprocess.run(["git", "-C", str(ROOT), *args], input=data,
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if result.returncode != 0 and not (args[0] == "check-ignore" and result.returncode == 1):
        raise RuntimeError("Git 命令失败，请在完整的 Git 工作副本内运行。")
    return set(result.stdout.decode("utf-8").strip("\0").split("\0")) - {""}


def main():
    if not (ROOT / ".git").exists():
        raise RuntimeError("此目录没有 .git，请在 git clone 得到的工作副本内运行。")
    probes = b"".join(p.encode("utf-8") + b"\0" for p in SOURCES + PRODUCTS)
    ignored = git("check-ignore", "-z", "--stdin", "--no-index", data=probes)
    mismatches = ignored.symmetric_difference(PRODUCTS)
    tracked = git("ls-files", "-z")
    flagged = git("ls-files", "-z", "-ci", "--exclude-standard")
    missing = git("ls-files", "-z", "--deleted")
    other = git("ls-files", "-z", "--others", "--exclude-standard")
    counts = Counter(Path(f).suffix for f in tracked)
    print(f"已跟踪 {len(tracked)} 个文件，其中 QPF {counts['.qpf']} 个，"
          f"VWF {counts['.vwf']} 个，VCD {counts['.vcd']} 个。")
    print(f"已测 {len(SOURCES)} 条输入路径和 {len(PRODUCTS)} 条生成物或本地文件路径。")
    errors = 0
    for msg, paths in (("与预期不符的规则", mismatches), ("已跟踪但命中忽略规则", flagged),
                       ("工作区缺失", missing), ("未加入版本库", other)):
        print(f"{msg}　{len(paths)}")
        errors += len(paths)
    if errors:
        print("运行 git status --short 和 git ls-files -ci --exclude-standard 逐项确认。")
        for name in sorted(mismatches):
            print("  " + name)
    return int(errors > 0)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, RuntimeError) as exc:
        print(exc, file=sys.stderr)
        sys.exit(2)
