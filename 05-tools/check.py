"""Offline checks for the supplied teaching examples. Python 3.9+, no packages."""
from bisect import bisect_right
import csv
from decimal import Decimal
from itertools import chain, groupby
from pathlib import Path
import re
import sys
from xml.etree import ElementTree as ET
from assemble import assemble, run

ROOT = Path(__file__).resolve().parents[1]


def expect(ok, what):
    if not ok:
        raise ValueError(what)


def text(path):
    return path.read_text(encoding="utf-8-sig")


def read_hex(path):
    result = {}
    lines = text(path).splitlines()
    for line in lines:
        expect(line.startswith(":"), path.name + " record")
        row = bytes.fromhex(line[1:])
        expect(sum(row) % 256 == 0 and len(row) == row[0]+5, path.name + " checksum")
        if row[3] == 1:
            continue
        addr = int.from_bytes(row[1:3], "big")
        expect(row[3] == 0 and row[0] == 3 and addr not in result, path.name + " format")
        result[addr] = int.from_bytes(row[4:-1], "big")
    expect(lines[-1].upper() == ":00000001FF" and set(result) == set(range(len(result))), path.name)
    return result


def vwf(path):
    """Read the subset of Quartus VWF used here, including nested clock repeats."""
    s = text(path)
    expect("TIME_UNIT = ns;" in s, "expected ns in VWF")
    end = int(Decimal(re.search(r"DATA_DURATION = ([\d.]+)", s)[1])*1000)
    ports = {}
    for name, body in re.findall(r'SIGNAL\("([^"\[]+)"\)\s*\{([^}]+)\}', s):
        ports[name] = (int(re.search(r"WIDTH = (\d+)", body)[1]),
                       re.search(r"DIRECTION = (\w+)", body)[1])
    def parse_node(tokens):
        expect(next(tokens) == "NODE" and next(tokens) == "{", "VWF node")
        repeats = int(next(tokens))
        steps = []
        for token in tokens:
            if token == "}":
                return steps * repeats
            if token == "NODE":
                steps.extend(parse_node(chain(["NODE"], tokens)))
            else:
                delta = int(Decimal(next(tokens))*1000)
                expect(delta > 0, "non-positive VWF segment")
                steps.append((delta, token.lower()))
        raise ValueError("VWF has an unclosed node")
    bits = {}
    for name, body in re.findall(r'TRANSITION_LIST\("([^"]+)"\)\s*\{(.*?)\n\}', s, re.S):
        tokens = iter(re.findall(r"NODE|\{|\}|[\d.]+|(?<=LEVEL )[A-Z]", body))
        timeline = parse_node(tokens)
        t = 0
        changes = []
        for delta, value in timeline:
            if not changes or changes[-1][1] != value:
                changes.append((t, value))
            t += delta
        expect(t == end, f"{name} length {t} ps, expected {end} ps")
        bits[name] = changes
    inputs = {}
    for name, (width, direction) in ports.items():
        if direction != "INPUT":
            continue
        if width == 1:
            inputs[name] = bits[name]
            continue
        events = sorted((t, i, v) for i in range(width) for t, v in bits[f"{name}[{i}]"])
        vector = ["x"] * width
        inputs[name] = []
        for t, batch in groupby(events, key=lambda e: e[0]):
            for _, i, bit in batch:
                vector[width-i-1] = bit
            inputs[name].append((t, "".join(vector)))
    return end, ports, inputs


def vcd(path):
    """Read the normalized single-scope port traces stored next to each VWF."""
    ids, waves = {}, {}
    t = 0
    scale = False
    with path.open(encoding="ascii") as f:
        for raw in f:
            line = raw.strip()
            if line.startswith("$timescale"):
                scale = line == "$timescale 1ps $end"
            elif line.startswith("$var "):
                _, _, width, symbol, name, *_ = line.split()
                expect(name not in waves and symbol not in ids, "duplicate VCD signal")
                ids[symbol] = (name, int(width))
                waves[name] = []
            elif line.startswith("#"):
                current = int(line[1:])
                expect(current >= t, "VCD timestamp order")
                t = current
            elif line and line[0] in "01xzbr":
                if line[0] == "b":
                    value, symbol = line[1:].split()
                else:
                    value, symbol = line[0], line[1:]
                name, width = ids[symbol]
                expect(len(value) == width and not set(value)-set("01xz"), "VCD width or value")
                waves[name].append((t, value))
    expect(scale and waves and all(a and a[0][0] == 0 for a in waves.values()), "VCD header")
    return t, waves


def value_at(wave, ps):
    i = bisect_right(wave, (ps, "~"))-1
    expect(i >= 0, "time before trace")
    return int(wave[i][1], 2)


def check_config(project, board=False):
    root = project.parent
    revs = re.findall(r'^PROJECT_REVISION\s*=\s*"([^"]+)"', text(project), re.M)
    expect(revs and len(revs) == len(set(revs)), "Missing or duplicate revisions")
    expect(set(revs) == {f.stem for f in root.glob("*.qsf")}, "Revision settings mismatch")
    rows = []
    if board:
        with (root/"pins.csv").open(encoding="utf-8-sig", newline="") as stream:
            rows = list(csv.reader(stream))[1:]
        expect({r[0] for r in rows} == set(revs), "Unknown board revision")
    for rev in revs:
        s = text(root/(rev+".qsf"))
        expect(re.search(r'-name DEVICE\s+"?EP4CE55F23C8"?\s*$', s, re.M), rev+" target")
        top = re.search(r'-name TOP_LEVEL_ENTITY "?([^"\s]+)', s)[1]
        files = [a.strip('"') for a in re.findall(r"^set_global_assignment -name \w+_FILE (.+)$", s, re.M)]
        for name in files:
            target = root/name
            expect(target.is_file() and root.resolve() in target.resolve().parents, "Missing or external file "+name)
        sources = [root/n for n in files if n.lower().endswith((".bdf", ".v", ".vhd"))]
        expect(any(p.stem == top for p in sources), "Missing top level "+top)
        for p in sources:
            data = text(p)
            for name in re.findall(r'"([^"\n]+\.(?:hex|mif|mem|vh))"', data, re.I):
                expect((root/name).is_file(), "Missing initialization "+name)
            if p.suffix==".bdf":
                for symbol in re.findall(r'\(symbol\s*\(rect[^)]+\)\s*\(text "([^"]+)"', data):
                    if symbol.endswith("0102"):
                        expect(any(f.stem.lower()==symbol.lower() for f in sources), "Missing child "+symbol)
        if not board:
            continue
        mapped = re.findall(r'^set_location_assignment PIN_([A-Z]+\d+) -to\s+"?([^"\s]+)"?', s, re.M)
        pairs = {(signal, pin) for pin, signal in mapped}
        listed = [(r[2], r[3]) for r in rows if r[0] == rev]
        expect(pairs == set(listed) and len(mapped) == len(listed) == len(pairs), rev+" pins.csv")
        expect(len({p for _, p in pairs}) == len(pairs) == len({n for n, _ in pairs}), rev+" duplicate pin")
        standards = re.findall(r'^set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to "?([^"\s]+)', s, re.M)
        expect(set(standards) == {n for n, _ in pairs}, rev+" IO standard")
        expect(any(n.endswith(".sdc") for n in files), rev+" timing")
        if "_debug" in rev:
            cfg = ET.parse(root/(rev+".stp")).getroot()
            expect(cfg.get("sof_file") == f"output_files/{rev}/{rev}.sof", rev+" SignalTap path")
            expect(len(re.findall(r'-name CONNECT_TO_SLD_NODE_ENTITY_PORT ', s)) > 0, rev+" SignalTap nodes")
    return len(revs), len(rows)


def uart_bytes(trace, bit_ps, end):
    """8N1, little-endian bit order within a data byte."""
    wait_until = 0
    result = bytearray()
    for t, level in trace:
        if level != "0" or t < wait_until:
            continue
        expect(t+bit_ps*9.5 < end, "Partial transmit frame")
        result.append(sum(value_at(trace, t+round((j+1.5)*bit_ps)) << j for j in range(8)))
        wait_until = t+round(9.5*bit_ps)
        expect(value_at(trace, wait_until) == 1, "Missing UART stop bit")
    return bytes(result)


def alu(a, b, m, cn, s):
    logic = [~a, ~(a | b), ~a & b, 0, ~(a & b), ~b, a ^ b, a & ~b,
             ~a | b, ~(a ^ b), b, a & b, 255, a | ~b, a | b, a]
    arithmetic = [a, a | b, a | ~b, -1, a+(a & ~b), (a | b)+(a & ~b), a-b-1,
                  (a & ~b)-1, a+(a & b), a+b, (a | ~b)+(a & b), (a & b)-1,
                  a+a, (a | b)+a, (a | ~b)+a, a-1]
    return (logic[s] if m else arithmetic[s]+(1-cn)) & 255

def check_trace(path, key):
    end, ports, inputs = vwf(path)
    last, v = vcd(path.with_suffix(".vcd"))
    expect(last == end and set(ports) == set(v), "VWF / VCD length or port list")
    for name, (width, _) in ports.items():
        expect(len(v[name][0][1]) == width, "Width mismatch "+name)
    for name, changes in inputs.items():
        expect(changes == v[name], "Stimulus mismatch "+name)
    def sample(name, ns):
        return value_at(v[name], round(ns*1000))
    def values(name):
        return [int(x, 2) for _, x in v[name]]
    def rising(name):
        return [t/1000 for t, x in v[name] if x == "1" and t]
    def series(name, times, wanted):
        found = [sample(name, t) for t in times]
        expect(found == list(wanted), f"{name}: {found} != {list(wanted)}")
    def word(name, ns, wanted):
        found = sample(name, ns)
        expect(found == wanted, f"{name} at {ns} ns is {found:X}, expected {wanted:X}")
    programs = {"7.1": (1600,1200,29600), "8.1": (400,300,40400),
                "8.2": (535,240,3095), "8.4": (535,240,16055)}
    if key in programs:
        source = next(path.parent.glob("*.asm"))
        memory = assemble(text(source))
        first, interval, execute = programs[key]
        times = [5]+[first+(i-1)*interval+5 for i in range(1,len(memory))]
        expect(times[-1] < execute, "program exceeds input window")
        series("d0", times, memory)
        if "out_valid" in v:
            out_times = rising("out_valid")
        else:
            out_times = [t/1000 for t,_ in v["led"] if t > 1000*execute]
        result = run(memory, sample("d0",execute+10), len(out_times))
        series("led",out_times,result)
    if key == "1.1":
        for t in range(5, 1000, 10):
            word("y", t, sample("b" if sample("s", t) else "a", t))
    elif key in ("1.2", "1.3"):
        expect(set(values("sel")) == set(range(8)), "selector coverage")
        for t, b in v["sel"]:
            word("y", t/1000+1, sample("d"+str(int(b, 2)), t/1000+1))
    elif key in ("2.1", "2.4"):
        for t in range(50, 800, 100):
            if key == "2.1":
                result = sum(sample("F"+str(i), t)<<i for i in range(4))
                addr = sample("A", t) + 2*sample("B", t)
            else:
                result, addr = sample("f", t), sample("ba", t)
            expect(result == 1 << addr, "not one-hot")
    elif key in ("2.2", "2.5"):
        for t in rising("clock"):
            if sample("aclr", t):
                expected = 0
            elif sample("aload", t):
                expected = sample("data", t)
            else:
                expected = (sample("q", t-0.5)+1) % 256
            word("q", t+0.5, expected)
        if key=="2.2":
            series("q", [165, 275, 295, 325], [250, 255, 0, 0])
        else:
            series("q", [410, 620, 720, 790, 960], [1, 2, 0, 2, 3])
    elif key in ("2.3", "2.6"):
        q, d, c = ("Q", "D", "CLK") if key=="2.3" else ("q", "d", "clock")
        for t in rising(c):
            word(q, t+1, sample(d, t-1))
        expect({t for t, _ in v[q][1:]} <= {t for t, b in v[c] if b=="1"}, "register changed without edge")
    elif key in ("3.1", "3.4"):
        a,b,m,cn,s,f = ("A","B","M","CN","S","F") if key=="3.1" else ("a","b","m","cn","s","f")
        cases = set()
        for t, _ in v[s]:
            ns = t/1000+2
            args = [sample(x, ns) for x in (a,b,m,cn,s)]
            expect(args[:2] == [1,2], "ALU example operands")
            cases.add((args[2], args[3] if not args[2] else None, args[4]))
            word(f, ns, alu(*args))
        expect(len(cases)==48, "ALU function coverage")
    elif key in ("3.2", "3.5", "3.6"):
        if key=="3.2":
            table = read_hex(path.parent/"ucode.hex")
        elif key=="3.5":
            table = [int(x,16) for x in text(path.parent/"mem/ucode.mem").split()]
        else:
            table = {int(i,16):int(j,16) for i,j in re.findall(r"(\w+)\s*:\s*(\w+);", text(path.parent/"mem/ip_rom.mif"))}
        visited = set()
        for t in rising("clock"):
            if "clken" not in v or sample("clken", t):
                addr = sample("address", t)
                visited.add(addr)
                expected = table[addr]
            word("q", t+0.1, expected)
        expect(visited == set(range(64)), "all 64 ROM addresses required")
    elif key in ("3.3","3.7","3.8"):
        mem = {}
        we = "we" if key=="3.3" else "wren"
        for t in rising("clock"):
            addr = sample("address", t)
            if "clken" in v and not sample("clken", t):
                word("q",t+1,sample("q",t-1))
            elif sample(we,t):
                if key=="3.7" and addr in mem:
                    word("q", t+1, mem[addr])
                mem[addr] = sample("data",t)
                if key!="3.7":
                    word("q",t+1,mem[addr])
            elif addr in mem:
                word("q", t+1, mem[addr])
        expect(mem[1]==16 and mem[10]==52, "RAM program")
        if path.stem=="program-read":
            series("address",range(2500,4900,200),[0,1,2,10,3,4,11,5,6,11,7,8])
    elif key in ("3.9","3.10"):
        tx, duration = ("uart_tx",173000) if key=="3.9" else ("tx",434000)
        expect(uart_bytes(v[tx],duration,end)==b"HELLO KOXIN\r\n\x55\xa5", "greeting or echo")
        if key=="3.10":
            expect(values("frame_error")==[0,1,0] and values("overflow")==[0], "UART flags")
    elif key=="4.1":
        writes = [t for t in rising("clk3") if sample("we",t)]
        reads = [t for t in rising("clk3") if not sample("we",t)]
        expect(len(writes)==len(reads)==3 and max(writes)<min(reads), "write before read")
        series("bus",writes,[3,2,1])
        series("led",rising("clk4"),[3,2,1])
    elif key=="4.2":
        if path.stem=="fetch-ir":
            times=[t for t in rising("clk") if sample("ld_ir",t)]
            series("ir",times,[0,16,32,48,64,16])
            series("ar",times,[0,1,3,5,7,1])
        else:
            series("led",[2501,3901],[3,1])
            word("ir",3101,2)
    elif key=="5.1":
        for i in range(4):
            expect(rising("T"+str(i+1)) == [a+100*i for a in [150,1050,1450,1850,2550]], "T phase")
    elif key in ("5.2","5.4"):
        series("ar",range(300,2300,200),[0,1,2,10,3,4,11,5,6,11])
        series("pc",[900,1500,2100,2900],[3,5,7,1])
        word("ar",2900,1)
    elif key=="5.3":
        series("t",[260,360,460,560,660,1060],[1,2,4,8,0,1])
        expect(set(values("t"))=={0,1,2,4,8}, "T is one-hot or idle")
    elif key in ("6.1","6.2"):
        write = [0o00,0o21,0o24,0o30]
        read = [0o00,0o20,0o22,0o27]
        execute = [0,0o23,1,2,0o10,1,2,0o11,3,4,5,6,1,2,0o12,7,0o15,
                   1,2,0o13,0o16,0o17,0o25,1,2,0o14,0o26]
        if key=="6.1":
            table = read_hex(path.parent/"ucode.hex")
            for start, addresses in ((51,write),(651,read),(1251,execute)):
                series("M",[start+80*i for i in range(len(addresses))],[table[a] for a in addresses])
        else:
            for start, addresses in ((110,write),(1870,read),(3470,execute)):
                series("exec_uaddr",[start+80*i for i in range(len(addresses))],addresses)
    elif key=="7.1":
        series("led",[38671,47471,56271,65071,73871],[3,5,7,9,11])
        series("PC",[39871,40271,40671],[9,1,2])
        series("d0",[12450,29701],[2,1])
    elif key=="8.1":
        series("led",[44568,46368,48168],[12,13,22])
        expect(values("I")[-1] == 64, "self jump")
    elif key in ("8.2","8.4"):
        out = rising("out_valid")
        expected = range(3,67,2) if key=="8.2" else [128,192,129,3,130,65]
        series("led",out,expected)
    elif key=="8.3":
        series("q",[155,255,455,1155,1255,1790,2100],[129,129,3,129,192,135,135])
    elif key=="8.5":
        expect(values("scan_code")==[0,22] and values("note")==[0,1,0] and values("error")==[0], "PS/2")
        expect(values("speaker")==[0,1,0], "speaker")
    else:
        raise ValueError("No checks for "+key)


def main():
    labs = sorted((ROOT/"02-labs").glob("*/*/*.qpf"))
    boards = sorted((ROOT/"03-board").glob("*/*.qpf"))
    examples = sorted((ROOT/"01-courseware/parts").glob("*/*.qpf"))
    expect((len(labs),len(boards),len(examples))==(33,14,2), "incomplete project set")
    for p in ROOT.rglob("*.hex"):
        if "db" not in p.parts and "output_files" not in p.parts and "simulation" not in p.parts:
            read_hex(p)
    for project in examples:
        check_config(project)
    nrev = npin = count = 0
    for project in boards:
        try:
            nr, np = check_config(project, True)
        except Exception as e:
            raise ValueError(f"{project.name}: {e}") from e
        nrev += nr
        npin += np
    expect((nrev,npin)==(33,859), "board coverage")
    print(f"PASS  {len(boards)} board projects, {nrev} revisions, {npin} pin assignments")
    for project in labs:
        folder = project.parent
        key = ".".join(str(int(d.name[:2])) for d in (folder.parent,folder))
        try:
            check_config(project)
            for path in sorted(folder.glob("*.vwf")):
                check_trace(path,key)
                print(f"PASS  {key:<4} {project.stem:<26} {path.stem}")
                count+=1
        except Exception as e:
            raise ValueError(f"{key} {project.name}: {e}") from e
    expect(count==35, "waveform count")
    print(f"PASS  {len(labs)} labs, {count} trace pairs, {len(examples)} reference projects")
    print("This checks source references and saved traces. It does not run Quartus or access the board.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, IndexError, ValueError) as exc:
        sys.exit(f"FAIL  {exc}")
