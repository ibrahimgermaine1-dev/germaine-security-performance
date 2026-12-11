#!/usr/bin/env python3
"""Build a static OpenCode HTTP catalog for this skill.

Usage: python scripts/publish-catalog.py
Writes catalog/index.json and catalog/germaine-security-performance/*.
Host the `catalog/` directory and add its URL to opencode.json "skills".
"""

import json
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CATALOG = ROOT / "catalog"
NAME = "germaine-security-performance"

skill_text = (ROOT / "SKILL.md").read_text(encoding="utf-8")
version_match = re.search(r'^\s*version:\s*"?([^"\s]+)"?', skill_text, re.M)
version = version_match.group(1) if version_match else "1"

files = ["SKILL.md", "README.md", "LICENSE"]
for folder in ("references", "templates"):
    files += [str(p.relative_to(ROOT)).replace("\\", "/") for p in sorted((ROOT / folder).rglob("*")) if p.is_file()]

dest = CATALOG / NAME
if dest.exists():
    shutil.rmtree(dest)
dest.mkdir(parents=True, exist_ok=True)
for rel in files:
    target = dest / rel
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(ROOT / rel, target)

(CATALOG / "index.json").write_text(
    json.dumps({"skills": [{"name": NAME, "version": version, "files": files}]}, indent=2) + "\n",
    encoding="utf-8",
)
print(f"Catalog written to {CATALOG}")
print(f"Skill: {NAME} v{version} ({len(files)} files)")
print("Host the catalog/ directory, then add its URL to opencode.json -> skills")
