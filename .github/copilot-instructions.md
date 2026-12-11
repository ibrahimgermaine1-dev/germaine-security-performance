# Copilot instructions

This repository is the `germaine-security-performance` Agent Skill (MIT licensed).

When a user asks to security-scan, harden, hack-proof, performance-audit an application,
or to visualise its architecture, read [`SKILL.md`](../SKILL.md) in full and follow its
phases. Load the matching file under `references/` at each phase. Do not skip the
approval gate, do not batch fixes, and never write live secrets into the ledger, report
or chat output. `AGENTS.md` is the short agent-facing entry point.

After editing this skill, run `python scripts/validate.py`.
