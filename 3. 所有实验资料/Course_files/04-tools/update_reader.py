"""Refresh the embedded Markdown pages in index.html (optional markdown-it-py)."""
from pathlib import Path
from urllib.parse import unquote, quote, urlsplit
import argparse
import json
import re
import sys

COURSE = Path(__file__).resolve().parents[1]
ROOT = COURSE.parents[1]
# Keep existing bookmarks in both copies of the reader.
ROUTES = {
    "3. 所有实验资料/Course_files/01-parts": "01-courseware/parts",
    "3. 所有实验资料/电子教材": "01-courseware/books",
    "3. 所有实验资料/课堂PPT": "01-courseware",
    "2. 实验所需软件[Quartus Prime Lite]下载安装": "00-start",
    "3. 所有实验资料/Course_files/02-labs": "02-labs",
    "3. 所有实验资料/Course_files/03-board": "03-board",
    "5. 实验报告模板及参考示例": "04-report",
    "3. 所有实验资料/Course_files/04-tools": "05-tools",
    "1. 课程大纲，上课安排和简要总结": "outline",
    "4. 实验考试（包含预习测试和总测试）题目及答案": "exam",
    "3. 所有实验资料/提示：请将Course_files移动至英文路径": "english-path",
    "3. 所有实验资料/Course_files": "course",
    "3. 所有实验资料": "materials"
}
INDEX = ROOT / "index.html"
START = '<script id="pages" type="application/json">'
TIMING = '<script id="timing" type="application/json">'
END = '</script>'


def route(path):
    for folder, key in sorted(ROUTES.items(), key=lambda kv: -len(kv[0])):
        if path.startswith(folder + "/"):
            return key + path[len(folder):]
    return path


def documents():
    # Include course guides only. Do not automatically bundle working notes.
    allowed = [
        "1. 课程大纲，上课安排和简要总结/02-八次课安排.md",
        "1. 课程大纲，上课安排和简要总结/03-三个实验项目总结.md",
        "1. 课程大纲，上课安排和简要总结/README.md",
        "1.下载/README.md",
        "2. 实验所需软件[Quartus Prime Lite]下载安装/README.md",
        "3. 所有实验资料/Course_files/01-parts/README.md",
        "3. 所有实验资料/Course_files/02-labs/README.md",
        "3. 所有实验资料/Course_files/02-labs/review.md",
        "3. 所有实验资料/Course_files/03-board/README.md",
        "3. 所有实验资料/Course_files/04-tools/README.md",
        "3. 所有实验资料/Course_files/README.md",
        "3. 所有实验资料/README.md",
        "3. 所有实验资料/提示：请将Course_files移动至英文路径/README.md",
        "3. 所有实验资料/电子教材/README.md",
        "3. 所有实验资料/课堂PPT/README.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/01-预习测试/01-题干与选项.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/01-预习测试/02-参考答案与解析.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/01-预习测试/README.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/02-总测试/01-题干与选项.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/02-总测试/02-参考答案与解析.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/02-总测试/README.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/03-同题换序对照.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/04-微程序与波形核对.md",
        "4. 实验考试（包含预习测试和总测试）题目及答案/README.md",
        "5. 实验报告模板及参考示例/README.md",
        "5. 实验报告模板及参考示例/参考示例/01-二选一选择器.md",
        "5. 实验报告模板及参考示例/参考示例/02-总线传输.md",
        "5. 实验报告模板及参考示例/参考示例/03-模型机程序1.md",
        "5. 实验报告模板及参考示例/参考示例/README.md",
        "README.md"
    ]
    for pattern in ("02-labs/[0-9][0-9]-*/README.md",
                    "02-labs/[0-9][0-9]-*/[0-9][0-9]-*/README.md",
                    "03-board/[0-9][0-9]-*/README.md"):
        for page in COURSE.glob(pattern):
            if page.parent.parent == COURSE / "02-labs" or any(page.parent.glob("*.qpf")):
                allowed.append(page.relative_to(ROOT).as_posix())
    if len(set(map(route, allowed))) != len(allowed):
        raise ValueError("Duplicate course page")
    return sorted(allowed)


def rewrite(path, link, docs, image=False):
    location = urlsplit(link)
    if location.scheme == "https" and not image:
        return link
    if location.scheme or location.netloc or location.query:
        raise ValueError("Unsupported link in " + path)
    file = (ROOT / path).parent.joinpath(unquote(location.path)).resolve()
    if not file.exists():
        raise ValueError("Broken link in " + path + " — " + link)
    target = file.relative_to(ROOT).as_posix()
    if file.is_dir():
        target += "/"
        if target + "README.md" in docs:
            target += "README.md"
    if image and file.suffix.lower() not in (".svg", ".png", ".jpeg", ".jpg"):
        raise ValueError("Unexpected image type in " + path)
    if target in docs:
        return "#" + quote(route(target), safe="/-.")
    if file == INDEX or file == COURSE / "index.html":
        return "#" + (location.fragment or "home")
    # The three report charts remain readable when only Course_files was copied.
    if image and not file.is_relative_to(COURSE):
        if file.suffix.lower() != ".svg":
            raise ValueError("Unexpected external figure")
        from base64 import b64encode
        return "data:image/svg+xml;base64," + b64encode(file.read_bytes()).decode("ascii")
    return quote(target, safe="/-.") + ("#" + location.fragment if location.fragment else "")


def walk(tokens):
    for token in tokens:
        yield token
        if token.children:
            yield from walk(token.children)


def page_data():
    from markdown_it import MarkdownIt
    md = MarkdownIt("commonmark", {"html": True}).enable("table")
    paths = documents()
    result = {}
    for path in paths:
        content = (ROOT / path).read_text(encoding="utf-8")
        env = {}
        tokens = md.parse(content, env)
        title = re.search(r"^# (.+)", content, re.MULTILINE)
        if not title:
            raise ValueError("Missing title in " + path)
        for token in walk(tokens):
            if token.type in ("html_block", "html_inline"):
                if not re.fullmatch(r"(?:\s*</?(?:details|summary)>|[^<>])+", token.content):
                    raise ValueError("Only details and summary HTML are allowed in " + path)
            if token.type == "link_open":
                url = rewrite(path, token.attrGet("href"), paths)
                token.attrSet("href", url)
                if url.startswith("https://") or ".pdf" in url.lower():
                    token.attrSet("target", "_blank")
                    token.attrSet("rel", "noopener noreferrer")
            if token.type == "image":
                token.attrSet("src", rewrite(path, token.attrGet("src"), paths, True))
        result[route(path)] = {"title": title[1].strip(), "body": md.renderer.render(tokens, md.options, env)}
    return result


def time_choices():
    """Use exactly the same experiment keys, times and limits as waves.html."""
    html = (COURSE / "04-tools" / "waves.html").read_text(encoding="utf-8")
    def data(name):
        start = '<script id="' + name + '" type="application/json">'
        if html.count(start) != 1:
            raise ValueError("Missing waveform section " + name)
        return json.loads(html.split(start)[1].split(END, 1)[0])
    tips = data("tips")
    result = {}
    for case in data("data"):
        key = case["key"]
        times = [point[0] for point in tips[key]["steps"]]
        if len(times) != 2 or not all(0 <= round(t * 1000) <= case["endPS"] for t in times):
            raise ValueError("Unexpected time choices for " + key)
        label = case["title"] if case["slug"] == "waveform" else case["label"]
        task = tips[key].get("task")
        if (case["kind"] == "必做") != bool(task):
            raise ValueError("Missing or unexpected PPT requirement for " + key)
        if task and (not task["pages"] or not (ROOT / unquote(task["pdf"])).is_file()):
            raise ValueError("Missing courseware for " + key)
        result[key] = dict(code=case["code"], name=label, times=times, endPS=case["endPS"],
                           kind=case["kind"], task=task)
    return result


def embed(html, marker, values):
    if html.count(marker) != 1 or END not in html.split(marker)[1]:
        raise ValueError("Missing or duplicate data container")
    data = json.dumps(values, ensure_ascii=False, separators=(",", ":")).replace("<", "\\u003c")
    before, rest = html.split(marker)
    return before + marker + data + END + rest.split(END, 1)[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="report stale pages without writing")
    args = parser.parse_args()
    old = INDEX.read_text(encoding="utf-8")
    pages = page_data()
    new = embed(embed(old, START, pages), TIMING, time_choices())
    portable = COURSE / "index.html"
    if new == old and portable.exists() and portable.read_bytes() == new.encode("utf-8"):
        print(f"OK  {len(pages)} documents match both readers")
    elif args.check:
        sys.exit("The embedded pages are out of date. Run update_reader.py.")
    else:
        INDEX.write_bytes(new.encode("utf-8"))
        portable.write_bytes(new.encode("utf-8"))
        print(f"Updated {len(pages)} documents in both readers")


if __name__ == "__main__":
    try:
        main()
    except ImportError:
        sys.exit("Install markdown-it-py 4.0.0 to refresh the reader.")
    except (OSError, ValueError) as exc:
        sys.exit(str(exc))
