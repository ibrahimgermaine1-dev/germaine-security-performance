# Claude instructions

This repository is the `germaine-security-performance` Agent Skill.

Read [`AGENTS.md`](AGENTS.md) first, then [`SKILL.md`](SKILL.md) when the user requests
a security/performance audit, hardening pass, or the HTML architecture report. Follow
the phase gates exactly: scan, report, approval, serial fixes, re-scan, then the HTML
offer. Load reference files on demand as directed by `SKILL.md`.

Run `python scripts/validate.py` after any change to this skill.
