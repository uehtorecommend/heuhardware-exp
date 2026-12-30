"""Read-only Git checks for the course repository. Python 3.9+."""
from collections import Counter
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]

# Probe nested paths as well as the root. Patterns with a slash in .gitignore
# otherwise easily miss all nested Quartus projects.
SOURCES = (
    ".gitignore", "00-start/find-quartus.cmd", "01-courseware/lesson.pdf",
    "01-courseware/support/notes.docx", "04-report/report-template.docx",
    "01-courseware/parts/uart/start.do", "02-labs/project/rtl/uart.sv",
    "02-labs/project/ROM0102.qpf", "02-labs/project/ROM0102.qsf",
    "02-labs/project/ROM0102.bdf", "02-labs/project/ROM0102.bsf",
    "02-labs/project/simulation/testbench.v", "02-labs/project/simulation/tb.vhd",
    "02-labs/project/simulation/qsim/inspect.do", "02-labs/project/work/test.sv",
    "02-labs/project/simulation/source.vwf", "02-labs/project/waveform.vcd",
    "02-labs/project/simulation/memory/init.mem", "03-board/project/pins.csv",
    "03-board/project/clock.sdc", "03-board/project/debug.stp",
    "03-board/project/mem/data.hex", "03-board/project/mem/data.mif",
)
PRODUCTS = (
    "00-start/local/readme.txt", "00-start/setup.exe", "archive.tar.gz",
    "01-courseware/lesson.mp4", "01-courseware/recording.webm",
    "02-labs/project/db/builder.cdb", "02-labs/project/output_files/test.sof",
    "02-labs/project/incremental_db/comp.v", "02-labs/project/proj.qws",
    "02-labs/project/simulation/qsim/ROM0102.do", "02-labs/project/work/_vmake",
    "02-labs/project/simulation/qsim/work/_info", "02-labs/project/ROM0102.pin",
    "02-labs/project/simulation/modelsim/ROM0102_modelsim.xrf",
    "02-labs/project/simulation/qsim/work/_lib1_0.qpg",
    "02-labs/project/simulation/qsim/x.sft", "02-labs/project/a.msim.vcd",
    "03-board/project/tmp/pin.db", "03-board/project/test.fit.summary",
    "04-report/working.docx", "04-report/working.pdf", "04-report/~$draft.docx",
    "01-courseware/~$notes.docx", ".env", "work.zip", "build.jic",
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
