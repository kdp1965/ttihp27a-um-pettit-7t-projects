#!/usr/bin/env python3
# SPDX-FileCopyrightText: © 2026 Ken Pettit
# SPDX-License-Identifier: Apache-2.0
"""build_datasheet.py - write docs/info.md from docs/tile.md and the datasheets of the three projects.

    python3 tools/build_datasheet.py            write docs/info.md and copy the pictures it uses
    python3 tools/build_datasheet.py --check    only tell whether they are up to date (exit 1: not)

The text about the tile itself is docs/tile.md.  Each project's section is the whole docs/info.md of
its repository, which is expected beside this one, with its headings one level down.  Edit those
files and run this again; do not edit docs/info.md.
"""
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
DOCS = os.path.join(ROOT, "docs")
# title, repository, prefix of its pictures here
PROJECTS = [
    ("TTLC", "ttihp27a-um-pettit-ttlc-7t", "ttlc_"),
    ("MicroCPU", "ttihp27a-um-pettit-microcpu-7t", "microcpu_"),
    ("Micro Maze", "ttihp27a-um-pettit-micro-maze-7t", "maze_"),
]
GITHUB = "https://github.com/kdp1965/"
HEADER = """<!---
Written by tools/build_datasheet.py: do not edit. The sources are docs/tile.md and the docs/info.md
of each project's repository.
-->

"""


def section(title, repo, prefix, pictures):
    """A project's datasheet as a section of this one.  pictures: {name here: path} is added to."""
    docs = os.path.join(ROOT, "..", repo, "docs")
    with open(os.path.join(docs, "info.md"), encoding="utf-8") as f:
        text = re.sub(r"<!--.*?-->", "", f.read(), flags=re.S).strip()
    # this tile does not need a link to itself
    text = re.sub(r"\[([^\]]*)\]\(" + re.escape(GITHUB) + r"ttihp27a-um-pettit-7t-projects/?\)", r"\1", text)

    def picture(m):
        name = prefix + m.group(2)
        pictures[name] = os.path.join(docs, m.group(2))
        return "![%s](%s)" % (m.group(1), name)

    out = []
    fence = False
    for line in text.split("\n"):
        if line.lstrip().startswith("```"):
            fence = not fence
        elif not fence and re.match(r"#+ ", line):
            line = "#" + line
        elif not fence:
            line = re.sub(r"!\[([^\]]*)\]\(([^):]+)\)", picture, line)
        out.append(line)
    return "## %s\n\nRepository: [%s](%s%s)\n\n%s\n" % (title, repo, GITHUB, repo, "\n".join(out))


def main():
    pictures = {}
    with open(os.path.join(DOCS, "tile.md"), encoding="utf-8") as f:
        parts = [f.read().strip() + "\n"]
    parts += [section(*p, pictures) for p in PROJECTS]
    files = {"info.md": (HEADER + "\n".join(parts)).encode()}
    for name, path in pictures.items():
        with open(path, "rb") as f:
            files[name] = f.read()
    stale = []
    for name, data in files.items():
        path = os.path.join(DOCS, name)
        if not os.path.exists(path) or open(path, "rb").read() != data:
            stale.append(name)
            if "--check" not in sys.argv:
                with open(path, "wb") as f:
                    f.write(data)
    if "--check" in sys.argv:
        print("out of date: " + ", ".join(stale) if stale else "docs/info.md is up to date")
        sys.exit(1 if stale else 0)
    print("written: " + ", ".join(stale) if stale else "nothing changed")


if __name__ == "__main__":
    main()
