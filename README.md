# Germaine Security & Performance Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-standard-blue.svg)](https://agentskills.io/specification)

An open-source, agent-agnostic skill that turns any web app, website, API or mobile app
into a hardened, fast product. It is an **enforcement protocol**, not a list of tips: the
agent must prove line-by-line coverage, show evidence, get explicit approval, fix issues
**one at a time with visible progress**, re-test, and only then offer a navigable HTML
report of the system.

Works in OpenCode, Claude Code, Cursor/Grok Build and other agents that support the
open Agent Skills format; agents without skill support can use the included `AGENTS.md`.

## What it does

1. **Inventory** the project and set a coverage denominator.
2. **Scan every file line by line** against 34 security + 31 performance checks, plus web/mobile/API/perf stack extensions. Grep is a pointer, never proof.
3. **Issue register** with file:line evidence, severity, exploit/failure scenario, fix intent and CWE/OWASP mapping. Secrets are always redacted.
4. **Hard approval gate** — no code changes until the user chooses all, a subset, or stop.
5. **Serial fix loop** — one issue at a time, negative test, regression check, progress table after every fix.
6. **Stress test + full re-scan** against a 13-area matrix until zero open issues remain.
7. **HTML offer** — build a single self-contained, offline, hash-routed HTML report with a dedicated page/subpage for architecture, file trees, security architecture, data flows, findings, performance and remediation.

## Contents

```text
germaine-security-performance/
├── SKILL.md                         # canonical protocol (kept under 500 lines)
├── README.md
├── INSTALL.md                       # per-agent install + publishing guide
├── CHANGELOG.md
├── LICENSE                          # MIT
├── AGENTS.md / CLAUDE.md             # entry points for agents without skill support
├── .github/copilot-instructions.md
├── references/
│   ├── SECURITY_CHECKLIST.md        # 34 deduplicated checks
│   ├── PERFORMANCE_CHECKLIST.md     # 31 deduplicated checks
│   ├── SCANNING_METHODOLOGY.md      # coverage, data flow, severity, stack addenda, stress matrix
│   ├── ISSUE_SCHEMA.md              # issue/register/ledger format
│   ├── HTML_DESIGN_SPEC.md          # Germaine design rules distilled into HTML/CSS directives
│   └── HTML_REPORT_SPEC.md          # pages, subpages, navigation, components
├── templates/
│   └── audit-ledger.md              # copy into the audited project
├── scripts/
│   ├── install.sh / install.ps1     # install into supported agent directories
│   ├── validate.py                  # pre-release validation
│   └── publish-catalog.py           # build an OpenCode HTTP catalog
└── catalog/index.json.example
```

The 34 security checks are the deduplicated union of four audited real-world videos;
the 31 performance checks come from an app-performance prompt. The HTML design rules are
a complete own-words distillation of the Germaine UI/UX design corpus (all 14
categories, every numeric value, flagged ambiguities included).

## Install

See [INSTALL.md](INSTALL.md). Quick start:

```bash
./scripts/install.sh --scope project
```

Or copy the folder into one of:

- `.agents/skills/germaine-security-performance/` — neutral Agent Skills path (OpenCode, Claude, Cursor)
- `.opencode/skills/germaine-security-performance/` — OpenCode project scope
- `.claude/skills/germaine-security-performance/` — Claude Code project scope

Then ask your agent:

> Use the Germaine Security & Performance Skill on this project.

## Design guarantees for the HTML report

One offline file, inline CSS and minimal vanilla JS only; hash-routed pages and
subpages; every finding and architecture view addressable; no CDN, external fonts or
libraries. The design spec encodes type scale, 8px spacing grid, contrast ratios,
surfaces/depth, states, loading perception, hierarchy, responsive/touch, accessibility,
motion timing and print composition, with exact numbers so weak models still produce a
clean, coherent report.

## Safety & scope

Use only on code you own or are authorised to test. Scanning is local/static unless you
explicitly authorise a target. The skill never writes live secrets into reports or chat,
never edits before approval, and never adds a dependency without explaining it.

## Contributing

Run `python scripts/validate.py`, keep changes focused, bump `metadata.version` in
`SKILL.md`, and document behaviour changes in `README.md`/`INSTALL.md`.

## License

MIT — see [LICENSE](LICENSE).
