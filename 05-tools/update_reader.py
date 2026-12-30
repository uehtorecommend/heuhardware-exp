"""Refresh the embedded Markdown pages in index.html (optional markdown-it-py)."""
from pathlib import Path
from urllib.parse import unquote, quote, urlsplit
import argparse
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "index.html"
START = '<script id="pages" type="application/json">'
TIMING = '<script id="timing" type="application/json">'
END = '</script>'


def documents():
    result = {"README.md", "02-labs/review.md", "01-courseware/parts/README.md"}
    for folder in ("00-start", "01-courseware", "02-labs", "03-board", "04-report",
                   "05-tools", "1.下载"):
        result.add(folder + "/README.md")
    for pattern in ("02-labs/[0-9][0-9]-*/README.md",
                    "02-labs/[0-9][0-9]-*/[0-9][0-9]-*/README.md",
                    "03-board/[0-9][0-9]-*/README.md"):
        for page in ROOT.glob(pattern):
            if page.parent.parent == ROOT / "02-labs" or any(page.parent.glob("*.qpf")):
                result.add(page.relative_to(ROOT).as_posix())
    return sorted(result)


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
        return "#" + quote(target, safe="/-.")
    if target == "index.html":
        return "#" + (location.fragment or "home")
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
        result[path] = {"title": title[1].strip(), "body": md.renderer.render(tokens, md.options, env)}
    return result


def time_choices():
    """Use exactly the same experiment keys, times and limits as waves.html."""
    html = (ROOT / "05-tools" / "waves.html").read_text(encoding="utf-8")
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
        if task and (not task["pages"] or not (ROOT / task["pdf"]).is_file()):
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
    if new == old:
        print(f"OK  {len(pages)} documents match index.html")
    elif args.check:
        sys.exit("The embedded pages are out of date. Run update_reader.py.")
    else:
        INDEX.write_bytes(new.encode("utf-8"))
        print(f"Updated {len(pages)} documents in index.html")


if __name__ == "__main__":
    try:
        main()
    except ImportError:
        sys.exit("Install markdown-it-py 4.0.0 to refresh the reader.")
    except (OSError, ValueError) as exc:
        sys.exit(str(exc))
