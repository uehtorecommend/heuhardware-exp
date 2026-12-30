"""Replay the portable Verilog examples using Icarus Verilog. No Quartus installation required."""
import argparse
import bisect
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

from check import ROOT, expect, text, vcd, vwf

# BDF, VHDL and Intel memory IP projects need the vendor tools.
CODES = {"1.2","1.3","2.4","2.5","2.6","3.4","3.5","3.7","3.9","3.10",
         "4.2","5.3","5.4","6.2","8.2","8.3","8.4","8.5"}


def testbench(top, end, ports, inputs):
    lines = ["`timescale 1ps/1ps", "module bench;"]
    names = list(ports)
    for n,(width,kind) in ports.items():
        expect(re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*", n), "invalid port name")
        decl = "reg" if kind=="INPUT" else "wire"
        size = f"[{width-1}:0] " if width>1 else ""
        lines.append(f"{decl} {size}{n};")
    lines.append(top+" dut("+",".join(f".{n}({n})" for n in names)+");")
    outputs = [n for n in names if n not in inputs]
    lines += ["initial begin", '$dumpfile("outputs.vcd");', "$dumpvars(0,"+",".join(outputs)+");",
              f"#{end} $finish;", "end"]
    for n, a in inputs.items():
        lines.append("initial begin")
        width = ports[n][0]
        regular = width==1 and len(a)>16 and all(
            (t == i*a[1][0] and bit==a[i%2][1]) for i,(t,bit) in enumerate(a))
        if regular:
            lines.append(f"{n}=1'b{a[0][1]}; repeat({len(a)-1}) #{a[1][0]} {n}=~{n};")
        else:
            previous = 0
            for t,v in a:
                expect(not set(v)-set("01"),"requires binary inputs")
                wait = f"#{t-previous} " if t!=previous else ""
                lines.append(f"{wait}{n}={width}'b{v};")
                previous=t
        lines.append("end")
    return "\n".join(lines+["endmodule",""])


def read_result(path):
    names, result = {}, {}
    t = 0
    for line in text(path).splitlines():
        if line.startswith("$var "):
            item = line.split()
            names[item[3]] = (item[4],int(item[2]))
            result[item[4]] = []
        elif line.startswith("#"):
            t=int(line[1:])
        elif line and line[0] in "01xzb":
            if line[0]=="b":
                bits,key=line[1:].split()
            else:
                bits,key=line[0],line[1:]
            n,w=names[key]
            value=bits.rjust(w, bits[0] if bits[0] in "xz" else "0")
            if result[n] and result[n][-1][0]==t:
                result[n][-1]=(t,value)
            else:
                result[n].append((t,value))
    return t,result


def get(wave,t):
    i=bisect.bisect_right(wave,(t,"~"))-1
    expect(i>=0,"missing first value")
    return wave[i][1]


def unknown_allowed(code, name, t, expected):
    # Allow only explicit pre-initialization windows in the supplied stimulus.
    if (code, name) in {("2.6","q"),("3.5","q")}:
        return t < 50000
    if code=="3.7" and name=="q":
        if t < 50000:
            return True
        # During a write, this design returns the previous value of that location.
        ns=t/1000
        return ns<2000 and (ns % 200)<150 and ns % 200>=50
    if code=="4.2" and name in ("ram_q","bus"):
        return t < next(tm for tm,b in expected["read_en"] if b=="1")+100000
    return False


def compare(code, refs, results, end):
    samples=0
    for n,actual in results.items():
        ref=refs[n]
        # Compare values on every interval partitioned by either trace.
        # FPGA memory models may update 1 ps after the edge.
        times=sorted({t for t,_ in actual+ref if t<end})
        for t,t2 in zip(times,times[1:]+[end]):
            if t2-t<=1:
                continue
            x=t+min(2,t2-t-1)
            a,b=get(actual,x),get(ref,x)
            if "x" in a and unknown_allowed(code,n,x,refs):
                continue
            expect(a==b,f"{code} {n} at {x} ps: rtl={a}, trace={b}")
            samples+=1
    return samples


def run_case(project, code, stimulus, ic, vvp):
    folder=project.parent
    end,ports,inputs=vwf(stimulus)
    length,refs=vcd(stimulus.with_suffix(".vcd"))
    expect(length==end and all(refs[n]==inp for n,inp in inputs.items()),"stale input trace")
    expect(re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*",project.stem),"invalid top name")
    with tempfile.TemporaryDirectory(prefix="heu-rtl-") as tmp:
        cwd=Path(tmp)
        src=[]
        for f in sorted(folder.glob("*.v")):
            shutil.copyfile(f,cwd/f.name)
            src.append(f.name)
        if (folder/"mem").is_dir():
            shutil.copytree(folder/"mem",cwd/"mem")
        (cwd/"bench.v").write_text(testbench(project.stem,end,ports,inputs),encoding="ascii")
        env=os.environ.copy()
        if os.name=="nt":
            env["PATH"]=str(Path(ic).parent)+os.pathsep+env.get("PATH","")
            env["TMP"]=env["TEMP"]=env["TMPDIR"]="."
        for args in ([ic,"-g2005","-s","bench","-o","run.vvp",*src,"bench.v"],[vvp,"run.vvp"]):
            proc=subprocess.run(args,cwd=cwd,env=env,input=b"",capture_output=True,timeout=120)
            log=(proc.stdout+proc.stderr).decode(errors="replace")
            expect(not proc.returncode and not re.search(r"(?im)^(?:ERROR|FATAL):",log),
                   f"{code} {Path(args[0]).name} returned {proc.returncode}\n{log[-1200:]}")
        last,actual=read_result(cwd/"outputs.vcd")
        expect(last==end and set(actual)==set(ports)-set(inputs),"output port/time mismatch")
        return compare(code,refs,actual,end)


def check_bus_paths(folder, ic, vvp):
    """Check the additional 13 transfers from the lesson 4 function table."""
    with tempfile.TemporaryDirectory(prefix="heu-bus-") as tmp:
        cwd = Path(tmp)
        for source in (folder/"bus_lab0102.v", folder/"tb"/"tb_bus_paths.sv"):
            shutil.copyfile(source, cwd/source.name)
        env = os.environ.copy()
        if os.name == "nt":
            env["PATH"] = str(Path(ic).parent) + os.pathsep + env.get("PATH", "")
            env["TMP"] = env["TEMP"] = env["TMPDIR"] = "."
        for args in ([ic, "-g2012", "-s", "tb_bus_paths", "-o", "paths.vvp",
                      "bus_lab0102.v", "tb_bus_paths.sv"], [vvp, "paths.vvp"]):
            result = subprocess.run(args, cwd=cwd, env=env, input=b"", capture_output=True, timeout=120)
            log = (result.stdout + result.stderr).decode(errors="replace")
            expect(result.returncode == 0, "4.2 bus paths\n" + log[-1200:])
        expect("PASS: all 13 bus paths" in log, "4.2 incomplete transfer test")
        print("PASS  4.2   13 bus paths")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("case",nargs="*",help="e.g. 1.2 6.2 (use --list for supported projects)")
    parser.add_argument("--list",action="store_true")
    args=parser.parse_args()
    if args.list:
        print(" ".join(sorted(CODES,key=lambda s:tuple(map(int,s.split("."))))))
        return
    selected=set(args.case) if args.case else CODES
    if not selected<=CODES:
        parser.error("unavailable cases "+", ".join(sorted(selected-CODES))+"; use --list")
    ic,vvp=shutil.which("iverilog"),shutil.which("vvp")
    if not ic or not vvp:
        parser.error("put the Icarus Verilog bin directory on PATH for this session")
    complete=set()
    count=0
    for p in sorted((ROOT/"02-labs").glob("*/*/*.qpf")):
        code=".".join(str(int(d.name[:2])) for d in (p.parent.parent,p.parent))
        if code not in selected:
            continue
        for wave in sorted(p.parent.glob("*.vwf")):
            samples=run_case(p,code,wave,ic,vvp)
            print(f"PASS  {code:<4} {wave.stem:<14} {samples} output intervals")
            count+=1
            complete.add(code)
        if code=="4.2":
            check_bus_paths(p.parent, ic, vvp)
    expect(complete==selected,"incomplete project set")
    print(f"PASS  {len(complete)} portable Verilog projects, {count} traces")


if __name__=="__main__":
    try:
        main()
    except (OSError,ValueError,subprocess.TimeoutExpired) as exc:
        sys.exit(f"FAIL  {exc}")
