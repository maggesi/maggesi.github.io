#!/usr/bin/env python3
"""Inspect the complete rendered artifact for structural and privacy mistakes."""

from pathlib import Path
import re
import sys


DENIED_NAMES = {
    ".env",
    ".git",
    ".public-export-target",
    "AGENTS.md",
    "PROJECT_SPEC.md",
    "QUESTIONS.md",
    "TASKS.md",
}
TEXT_SUFFIXES = {".bib", ".css", ".html", ".js", ".json", ".map", ".txt", ".xml", ".yml", ".yaml"}
LOCAL_PATH_PATTERNS = (
    re.compile(rb"/Users/[A-Za-z0-9._-]+/"),
    re.compile(rb"/home/[A-Za-z0-9._-]+/"),
    re.compile(rb"[A-Za-z]:\\\\Users\\\\[^\\\\]+\\\\"),
)


def fail(message: str) -> None:
    print(f"site check error: {message}", file=sys.stderr)
    raise SystemExit(2)


def main() -> None:
    output = Path(sys.argv[1] if len(sys.argv) > 1 else "_site")
    if output.is_symlink() or not output.is_dir():
        fail(f"output is not a real directory: {output}")
    index = output / "index.html"
    if not index.is_file():
        fail(f"missing entry page: {index}")

    files = 0
    for path in output.rglob("*"):
        relative = path.relative_to(output)
        if path.is_symlink():
            fail(f"symlink in publication artifact: {relative}")
        if any(part in DENIED_NAMES for part in relative.parts):
            fail(f"denied file in publication artifact: {relative}")
        if not path.is_file():
            continue
        files += 1
        if path.suffix.lower() in TEXT_SUFFIXES:
            try:
                content = path.read_bytes()
            except OSError as exc:
                fail(f"cannot read {relative}: {exc}")
            if any(pattern.search(content) for pattern in LOCAL_PATH_PATTERNS):
                fail(f"local absolute path found in: {relative}")
    print(f"Site artifact OK: {files} file(s), entry page present, no denied paths or symlinks.")


if __name__ == "__main__":
    main()
