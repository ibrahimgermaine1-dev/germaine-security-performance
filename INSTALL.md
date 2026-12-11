# Install & distribution guide

The skill follows the open [Agent Skills](https://agentskills.io/specification) format:
a folder named `germaine-security-performance` containing `SKILL.md` plus `references/`
and `templates/`. The same folder works in every agent that supports that standard.
Agents without skill support can use the included `AGENTS.md` entry point.

> Machine name: `germaine-security-performance`
> Human title: **Germaine Security & Performance Skill**
> The name must be lowercase kebab-case and match the folder name for portability.

---

## 1. Quick install (scripted)

From the repository root:

```bash
# Bash / macOS / Linux / Git Bash
./scripts/install.sh --scope project      # install into the current project
./scripts/install.sh --scope global       # install into your home directory
./scripts/install.sh --agent claude --scope global
```

```powershell
# Windows PowerShell
.\scripts\install.ps1 -Scope Project
.\scripts\install.ps1 -Scope Global
.\scripts\install.ps1 -Agent claude -Scope Global
```

Default: install to every supported location in the **project** scope. The scripts copy
only the runtime files (`SKILL.md`, `references/`, `templates/`, `README.md`, `LICENSE`).

---

## 2. Manual install by agent

| Agent | Project-level skill path | User/global path | Invoke |
|---|---|---|---|
| **OpenCode** | `.opencode/skills/germaine-security-performance/` | `~/.config/opencode/skills/germaine-security-performance/` | `@germaine-security-performance` or the `skill` tool |
| **Claude Code** | `.claude/skills/germaine-security-performance/` | `~/.claude/skills/germaine-security-performance/` | `/germaine-security-performance` |
| **Cursor / Grok Build** | `.agents/skills/germaine-security-performance/` or `.cursor/skills/…` | `~/.agents/skills/…` or `~/.cursor/skills/…` | `/germaine-security-performance` |
| **OpenAI Codex** | `.agents/skills/…` | `~/.codex/skills/…` | mention the skill name; `AGENTS.md` also works |
| **GitHub Copilot** | skill folder + `AGENTS.md`; also `.github/copilot-instructions.md` | user instructions | Copilot reads agent skills and `AGENTS.md` |
| **Aider** | copy `AGENTS.md` to project root, add `read: AGENTS.md` to `.aider.conf.yml` | — | ask in chat |
| **Gemini CLI** | copy `AGENTS.md`; set `context.fileName` in `.gemini/settings.json` | — | ask in chat |
| **Windsurf, Zed, Warp, Devin, VS Code, Roo, Kilo** | copy `AGENTS.md` to the project root and keep the skill folder readable | — | ask in chat |

Copy the whole folder, not just `SKILL.md`: the protocol directs the agent to read files
under `references/` and `templates/`.

OpenCode also discovers `.claude/skills` and `.agents/skills`, so installing to
`.agents/skills/` gives you coverage in OpenCode, Claude Code and Cursor with one copy.

### Agents without skill support

Copy `AGENTS.md` into the target project root and point it at the installed skill:

```markdown
# Project instructions

Security/performance work: read <path-to>/germaine-security-performance/SKILL.md in full
and follow its phases before changing code.
```

`AGENTS.md` is a plain-Markdown convention supported by Codex, Aider, Gemini CLI,
Windsurf, VS Code, Zed, Warp, Devin, Cursor, Roo Code, Kilo Code, OpenCode and Copilot.

---

## 3. Host it as an OpenCode HTTP catalog

OpenCode can load a skill from a URL. Generate the catalog files:

```bash
python scripts/publish-catalog.py
```

This writes:

```text
catalog/
├── index.json
└── germaine-security-performance/
    ├── SKILL.md
    ├── references/...
    └── templates/...
```

Host the `catalog/` directory on any static host (GitHub Pages works). Then add the
catalog URL to `opencode.json`:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["https://<user>.github.io/<repo>/"]
}
```

Bump `metadata.version` in `SKILL.md` and re-run `publish-catalog.py` whenever files
change so clients refresh their cache.

---

## 4. Distribute through agent marketplaces

- **Claude Code plugin**: add `.claude-plugin/plugin.json` to the repository, then
  publish it through a plugin marketplace (`.claude-plugin/marketplace.json`).
  See <https://code.claude.com/docs/en/plugins>.
- **Cursor / Grok Build plugin**: add `.cursor-plugin/marketplace.json` and publish the
  repository as a marketplace so teammates can install it from Customize.
  See <https://docs.grok.com/build/agents-window/plugins>.
- **Community indexes**: submit the repo to community Agent Skills catalogs that accept
  standard `SKILL.md` packages.
- **npm/PyPI wrapper (optional)**: publish a tiny package whose postinstall copies the
  folder into the chosen skills directory.

---

## 5. Push it to GitHub

```bash
git init
git add .
git commit -m "feat: Germaine Security & Performance Skill v1.0.0"
git remote add origin https://github.com/<you>/germaine-security-performance.git
git branch -M main
git push -u origin main
git tag -a v1.0.0 -m "v1.0.0"
git push --tags
```

Recommended repository settings:

- Public visibility, MIT license, description from `SKILL.md`.
- Topics: `agent-skills`, `security`, `performance`, `appsec`, `vibecoding`,
  `opencode`, `claude-code`, `cursor`, `coding-agent`, `html-report`.
- A `CHANGELOG.md` and releases for every version bump.
- Enable GitHub Pages on the `catalog/` folder if you use the HTTP catalog.

---

## 6. Verify before release

```bash
python scripts/validate.py
```

The validator checks frontmatter, the required lowercase kebab-case name, folder/name
match, description length, relative file references, absence of absolute paths, and the
presence of all 34 security and 31 performance check IDs. Fix every failure before
tagging a release.

Manual smoke test in at least two agents:

1. Install into a small demo project.
2. Ask: *"Use the Germaine Security & Performance Skill on this project."*
3. Confirm the agent completes Phase 1 and stops at the Phase 3 approval gate without editing code.
4. Approve one issue and confirm it fixes only that issue and shows a progress table.
