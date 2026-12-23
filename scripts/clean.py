#!/usr/bin/env python3
"""Remove only the website's known generated paths."""

from pathlib import Path
import shutil


ROOT = Path(__file__).resolve().parent.parent
for name in ("_site", ".quarto"):
    target = ROOT / name
    if target.is_symlink():
        raise SystemExit(f"refusing to clean symlink: {target}")
    if target.is_dir():
        shutil.rmtree(target)
    elif target.exists():
        raise SystemExit(f"refusing to clean unexpected non-directory: {target}")
