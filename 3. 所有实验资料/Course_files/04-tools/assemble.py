"""Two-pass assembler for the course's base and shift examples (R0 form)."""
import argparse
from pathlib import Path
import re

OPS = {name: i*16 for i, name in enumerate("IN ADD STA OUT JMP RR RRC RL RLC".split())}
ADDRESS = {"ADD", "STA", "OUT", "JMP"}
IDENT = re.compile(r"[A-Za-z_][A-Za-z_0-9]*")


def number(s):
    """Decimal, 0xAB and ABH literals. Reject operands outside one byte."""
    v = int(s[:-1], 16) if s.upper().endswith("H") else int(s, 16 if s.lower().startswith("0x") else 10)
    if not 0 <= v <= 255:
        raise ValueError(f"byte out of range: {s}")
    return v


def assemble(source):
    symbols, records = {}, []
    pc = 0
    for line_no, raw in enumerate(source.splitlines(), 1):
        line = raw.split(";", 1)[0].strip()
        if ":" in line:
            name, line = line.split(":", 1)
            name = name.strip().upper()
            if not IDENT.fullmatch(name) or name in symbols or pc > 255:
                raise ValueError(f"line {line_no}: bad label {name}")
            symbols[name] = pc
        words = line.replace(",", " ").split()
        if not words:
            continue
        op, args = words[0].upper(), words[1:]
        if op == ".ORG":
            if len(args) != 1:
                raise ValueError(f"line {line_no}: .ORG needs an address")
            pc = number(args[0])
            continue
        if op == ".BYTE" and args:
            size = len(args)
        elif op in OPS and len(args) == int(op in ADDRESS):
            size = 1 + len(args)
        else:
            raise ValueError(f"line {line_no}: invalid statement {line.strip()}")
        if pc + size > 256:
            raise ValueError(f"line {line_no}: program exceeds 256 bytes")
        records.append((pc, op, args, line_no))
        pc += size
    data = {}
    for start, op, args, n in records:
        values = [] if op == ".BYTE" else [OPS[op]]
        for token in args:
            try:
                values.append(symbols[token.upper()] if token.upper() in symbols else number(token))
            except ValueError as exc:
                raise ValueError(f"line {n}: invalid byte or missing label {token}") from exc
        for pos, val in enumerate(values, start):
            if pos in data:
                raise ValueError(f"line {n}: address {pos:02X} already written")
            data[pos] = val
    if not data:
        raise ValueError("program is empty")
    return bytes(data.get(addr, 0) for addr in range(max(data)+1))


def run(image, switch, count=6, limit=4096):
    """Instruction-level example model. No micro-timing or external I/O."""
    if len(image) > 256 or not 0 <= switch <= 255:
        raise ValueError("bad input or program size")
    ram = bytearray(256)
    ram[:len(image)] = image
    pc = r0 = carry = 0
    output = []
    for _ in range(limit):
        start = pc
        op = ram[pc]
        pc = (pc+1) & 255
        if op in (16,32,48,64):
            addr = ram[pc]
            pc = (pc+1) & 255
        if op == 0:
            r0 = switch
        elif op == 16:
            total = r0+ram[addr]
            r0, carry = total & 255, total >> 8
        elif op == 32:
            ram[addr] = r0
        elif op == 48:
            output.append(ram[addr])
            if len(output) >= count:
                return output
        elif op == 64:
            if addr == start:
                return output
            pc = addr
        elif op in (80,96):
            r0, carry = (r0 >> 1) | (((r0 & 1) if op == 80 else carry) << 7), r0 & 1
        elif op in (112,128):
            r0, carry = ((r0 << 1) & 255) | ((r0 >> 7) if op == 112 else carry), r0 >> 7
        else:
            raise ValueError(f"unsupported opcode {op:02X} at {start:02X}")
    raise ValueError(f"step limit reached ({limit}); check JMP destinations")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("source", type=Path, help="assembly text using the R0 instruction subset")
    p.add_argument("--input", default="0x01", help="IN byte, decimal or hex with 0x or H")
    p.add_argument("--count", type=int, default=6, help="maximum number of OUT bytes to show")
    args = p.parse_args()
    try:
        if not 1 <= args.count <= 256:
            raise ValueError("--count must be between 1 and 256")
        image = assemble(args.source.read_text(encoding="utf-8-sig"))
        print("Address   RAM bytes (hex)")
        for i in range(0,len(image),16):
            print(f"{i:02X}        {image[i:i+16].hex(' ').upper()}")
        print("OUT       "+bytes(run(image,number(args.input),args.count)).hex(" ").upper())
    except (ValueError, OSError) as error:
        p.error(str(error))


if __name__ == "__main__":
    main()
