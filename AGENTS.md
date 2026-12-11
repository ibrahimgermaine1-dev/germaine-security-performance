# Repository instructions for coding agents

This repository is itself an Agent Skill: `germaine-security-performance`
(human title: **Germaine Security & Performance Skill**).

- The canonical protocol is [`SKILL.md`](SKILL.md). When the user asks for a security
  scan, hardening pass, hack-proofing, performance audit or the HTML architecture
  report, read `SKILL.md` in full and follow its phases in order. Do not summarise the
  protocol from this file.
- Detailed rules live in `references/`. Load the file that `SKILL.md` tells you to
  load at each phase; do not guess their contents.
- `templates/audit-ledger.md` is copied into the audited project as the live progress ledger.
- When editing this repository: keep `SKILL.md` under 500 lines, keep file references
  one level deep, bump `metadata.version` in the frontmatter, and run
  `python scripts/validate.py` before committing.
- License: MIT. See `LICENSE`.
