"""Build one KX-CDS revision or all listed revisions. No JTAG access."""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1] / "03-board"


def catalog():
    result = {}
    for project in sorted(ROOT.glob("*/*.qpf")):
        text = project.read_text(encoding="utf-8")
        for revision in re.findall(r'^PROJECT_REVISION\s*=\s*"([\w.-]+)"', text, re.M):
            config = project.parent / (revision + ".qsf")
            if revision in result or not config.is_file():
                raise ValueError("Missing or duplicate revision " + revision)
            settings = config.read_text(encoding="utf-8")
            if not re.search(r"-name DEVICE\s+\"?EP4CE55F23C8\"?\s*$", settings, re.M):
                raise ValueError("Unexpected device in " + config.name)
            if not re.search(r'-name PROJECT_OUTPUT_DIRECTORY\s+"?output_files/' + re.escape(revision) + r'"?\s*$', settings, re.M):
                raise ValueError("Unexpected output path in " + config.name)
            if not re.search(r"^set_location_assignment PIN_", settings, re.M):
                raise ValueError("Missing pin constraints in " + config.name)
            result[revision] = project
    if not result:
        raise ValueError("No board projects found under " + str(ROOT))
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    which = parser.add_mutually_exclusive_group(required=True)
    which.add_argument("--list", action="store_true", help="list board revisions")
    which.add_argument("--all", action="store_true", help="build every board revision in sequence")
    which.add_argument("--revision", help="build one exact revision, e.g. mux21a0102")
    parser.add_argument("--quartus", help="full path to quartus_sh, or use PATH/QUARTUS_ROOTDIR")
    parser.add_argument("--dry-run", action="store_true", help="print commands without running them")
    args = parser.parse_args()
    projects = catalog()
    if args.list:
        for rev, project in projects.items():
            print(f"{rev:35s} {project.relative_to(ROOT)}")
        return 0
    if args.revision and args.revision not in projects:
        parser.error("unknown revision, use --list")
    program = args.quartus or shutil.which("quartus_sh")
    if not program and os.environ.get("QUARTUS_ROOTDIR"):
        folder = Path(os.environ["QUARTUS_ROOTDIR"])
        for directory in ("bin64", "bin"):
            for filename in ("quartus_sh.exe", "quartus_sh"):
                exe = folder / directory / filename
                if exe.is_file():
                    program = str(exe)
                    break
    if program and Path(program).is_file():
        program = str(Path(program).resolve())
    if not args.dry_run and (not program or not shutil.which(program)):
        parser.error("quartus_sh not found. Supply --quartus with the executable path.")
    jobs = list(projects) if args.all else [args.revision]
    for rev in jobs:
        project = projects[rev]
        args_list = [program or "quartus_sh", "--flow", "compile", project.stem, "-c", rev]
        print(project.parent.name, subprocess.list2cmdline(args_list), flush=True)
        if args.dry_run:
            continue
        sof = project.parent / "output_files" / rev / (rev + ".sof")
        old = sof.stat().st_mtime_ns if sof.is_file() else None
        started = time.time()
        proc = subprocess.run(args_list, cwd=project.parent)
        if proc.returncode:
            print("Compilation failed for " + rev, file=sys.stderr)
            return proc.returncode
        if not sof.is_file() or sof.stat().st_size == 0:
            raise RuntimeError("No programming file produced: " + str(sof))
        if sof.stat().st_mtime_ns == old:
            print("Output already present. Verify the compilation report before using it.")
        print(f"SOF  {sof.relative_to(ROOT)}  ({time.time()-started:.1f} s)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
