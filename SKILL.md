---
name: germaine-security-performance
description: Germaine Security & Performance Skill. Use this skill when the user asks to security-scan, harden, hack-proof, audit or speed up any web app, website, API or mobile app. It forces a complete line-by-line codebase scan against a deduplicated 34-point security checklist and 31-point performance checklist, produces an evidence-backed issue register, waits for explicit user approval, then fixes every approved issue one at a time with visible progress and re-verification, and finally offers a self-contained, navigable multi-page HTML report of the app architecture, file tree, security architecture and performance profile built with the Germaine design rules.
license: MIT
metadata:
  author: Germaine
  version: "1.0.0"
  repository: https://github.com/ibrahimgermaine1-dev/germaine-security-performance
---

# Germaine Security & Performance Skill

This is an **enforcement protocol**, not a set of tips. It turns an application into a
hack-resistant, fast application by making the agent prove coverage, show evidence,
earn approval, fix issues serially, and re-test until nothing is left open.

It works on **any codebase**: web apps, static sites, SPAs, mobile apps (iOS/Android/
React Native/Flutter), APIs, monorepos, and mixed stacks. The workflow is stack-agnostic;
the checklists are universal, and the stack-specific addenda tell you where to look.

## Non-negotiable rules

1. **Never fix before approval.** The phrase "I'll just fix this while I'm here" is a
   violation. Phase 3 is a hard gate.
2. **Never claim a clean scan without line-by-line evidence.** "Looks secure" is not a
   finding, a non-finding, or a verification. Every check ends in `PASS`, `FAIL`, or
   `NOT APPLICABLE (reason)` with a file path and line number, or an explicit
   "searched entire tree; no occurrences" statement backed by the search you ran.
3. **Fix exactly one issue at a time**, in the order of the approved issue register.
   Do not batch edits across issues. Do not start issue N+1 until issue N is
   `Fixed & verified`.
4. **Show progress underneath every step.** Emit the progress table after each scan
   batch, after the register, after every single fix, and after every verification.
5. **Re-verify every fix against the original evidence**, then re-run the full scan at
   the end. A fix that is not re-tested is not a fix.
6. **No invented fixes.** Do not add a library, dependency, or service without
   explaining why it is needed and getting approval when it changes the stack.
7. **Scope is the code the user owns or is authorized to test.** No live attacks
   against systems you do not own. Local/static analysis and local test harnesses only
   unless the user explicitly authorizes a target.
8. **Never skip the HTML offer** at the end, and never generate the HTML report before
   the app work is complete.
9. **Never use the Germaine design rules from memory.** Load
   `references/HTML_DESIGN_SPEC.md` before writing any HTML.
10. **One source of truth for the checklists.** Use `references/SECURITY_CHECKLIST.md`
    and `references/PERFORMANCE_CHECKLIST.md`. Do not freestyle extra items into the
    register without marking them `Agent-added` and explaining them.

## Reference index

| File | Use |
|---|---|
| `references/SECURITY_CHECKLIST.md` | 34 deduplicated security checks with what to search, where, severity and fix intent |
| `references/PERFORMANCE_CHECKLIST.md` | 31 deduplicated performance checks with symptoms, measurement and fix intent |
| `references/SCANNING_METHODOLOGY.md` | Line-by-line scanning protocol, stack addenda, evidence rules, severity rubric, stress-test matrix |
| `references/ISSUE_SCHEMA.md` | Exact issue/register schema, IDs, statuses, ledger format |
| `references/HTML_DESIGN_SPEC.md` | Germaine-derived design rules, distilled into implementable HTML/CSS directives |
| `references/HTML_REPORT_SPEC.md` | Pages, subpages, navigation and content for the final architecture report |
| `templates/audit-ledger.md` | Copy into the target repo as the live progress ledger |

Copy `templates/audit-ledger.md` into the target project (default:
`<project>/.germaine/audit-ledger.md`) at the start of Phase 1 and update it after every
step. If the repo already has a ledger, resume from it instead of restarting.

---

## Phase 0 — Inventory and scope

Before any scanning:

1. Detect what the project is: languages, frameworks, build files, app entry points,
   deployment targets, mobile/web/API, and whether it is a monorepo.
2. List top-level directories and count files by type. Record this as the **coverage
   denominator** — the total number of files that must be visited.
3. Identify trust boundaries: client ↔ server, browser ↔ API, app ↔ database,
   app ↔ third parties, admin ↔ user, public ↔ private, device storage ↔ network.
4. State the scope in one sentence and confirm it with the user if ambiguous.

Emit:

```markdown
## Germaine — Phase 0 inventory
| Item | Value |
|---|---|
| Project root | |
| Stack / frameworks | |
| App type | web / mobile / API / static / mixed |
| Files to inspect | count by extension |
| Entry points | |
| Trust boundaries | |
| Out of scope | |
```

Do not proceed to Phase 1 until the denominator is known.

---

## Phase 1 — Mandatory line-by-line scan

Load `references/SCANNING_METHODOLOGY.md`, `references/SECURITY_CHECKLIST.md` and
`references/PERFORMANCE_CHECKLIST.md` before reading code.

Rules:

- **Read every file, line by line, in bounded chunks.** Large files are split into
  chunks (e.g. 200–400 lines) and each chunk is marked done in the ledger. Grep is a
  *pointer*, never proof: a grep hit must be opened and read in context; a grep miss
  does not replace reading the file when the file is small enough to read fully.
- **Scan against all 65 checks.** For each check, record `PASS / FAIL / N/A(reason)`,
  the file(s) and line numbers inspected, and one line of evidence. A check can be
  `PASS` only after at least one concrete observation or a documented full-tree search.
- **Mark both categories.** Security and performance are separate passes; do not let a
  performance fix hide a security finding or vice versa.
- **Trace data flow.** For every input (form, URL param, header, file upload, webhook,
  deep link, clipboard, intent, message), follow it to every sink (DB query, DOM, shell,
  file path, redirect, payment, email, log, third-party request). Record the path.
- **Follow configuration.** env files, CI/CD, Dockerfiles, infra manifests, manifests
  (`AndroidManifest.xml`, `Info.plist`), build configs, dependency manifests, lockfiles,
  route definitions, middleware order, and Git history are part of the codebase.
- **Never change code in Phase 1.** If you spot a fix, write it down as a candidate; do
  not apply it.

Progress output after each batch of files:

```markdown
## Germaine — scan progress
Files visited: 37 / 120 | Lines read: 8,412 | Security checks: 21/34 | Performance checks: 12/31
| Area | Files | Lines | Checks covered | Open findings |
|---|---:|---:|---|---:|
| src/auth | 6 | 1,203 | S01–S09 | 3 |
| src/db | 4 | 890 | S15–S20, P18–P25 | 2 |
| config | 3 | 412 | S11, S28–S31 | 4 |
```

When the denominator is reached, emit `SCAN COMPLETE` with the coverage matrix. If you
cannot read a file (binary, generated, locked), list it explicitly as `UNREAD` with the
reason and what alternative evidence you used. Coverage below 100% must be explained.

---

## Phase 2 — Issue register

Group every `FAIL` into an issue using `references/ISSUE_SCHEMA.md`. Deduplicate
aggressively: the same root cause in five files is one issue with five locations.

Required fields: `ID`, `Category`, `Severity`, `Check(s)`, `CWE/OWASP` where known,
`Locations (file:line)`, `Evidence (short snippet)`, `Impact`, `Exploit / failure
scenario`, `Recommended fix`, `Effort`, `Status: Open`.

Severity rubric is in `references/SCANNING_METHODOLOGY.md`. Sort the register by
severity, then by exploitability, then by ID. Assign IDs `SEC-001…` and `PERF-001…`.

Output the full register as a table plus per-issue detail blocks. End Phase 2 with:

```markdown
## Germaine — findings summary
Total: N | Critical: a | High: b | Medium: c | Low: d | Performance: e
Checks passed: x/34 security, y/31 performance | N/A: z
Top 3 risks:
1. …
2. …
3. …
```

Stop. Do not touch code.

---

## Phase 3 — Approval gate (hard stop)

Ask the user, verbatim in substance:

> "I finished the line-by-line scan and found N issues (a Critical, b High, c Medium,
> d Low, e performance). The full register and evidence are above.
> Do you want me to (1) fix every issue, (2) fix only the issues you specify, or
> (3) stop here and leave the register as-is? I will not change any code until you choose."

Then **wait for the answer**. If the user picks (2), build the approved subset list
explicitly and repeat it back. If the answer is ambiguous, ask again. Silence is not
approval. Only after a clear choice, proceed to Phase 4 with the approved list.

---

## Phase 4 — Serial fix loop with visible progress

Work the approved list strictly in register order. For **each** issue, run this exact
cycle and emit the progress block before, during, and after:

1. **Announce**: `Now fixing <ID> (<severity>) — <title>. <n>/<N> approved issues.`
2. **Restate** the evidence and the intended fix in one or two sentences.
3. **Implement one issue only.** Touch only the files listed for that issue. Keep the
   change minimal, idiomatic to the stack, and reversible.
4. **Verify the fix** against the same evidence: re-read the changed lines, run the
   relevant test/linter/build if available, and construct the negative case that used
   to fail (e.g. the exploit input, the slow query, the exposed path). Record the result.
5. **Regression check**: re-read adjacent code and the related checks in the checklist
   to confirm the fix did not break another check.
6. **Mark the ledger** `Fixed & verified` with file:line, test run, and timestamp/order.
7. **Emit progress** and move to the next issue.

Progress block to emit after every single issue:

```markdown
## Germaine — fix progress (<n>/<N>)
| ID | Severity | Title | Status | Changed files | Verification | Next |
|---|---|---|---|---|---|---|
| SEC-001 | Critical | Hardcoded API key | Fixed & verified | src/config.js:12 | key moved to env, grep = 0 hits, app boots | SEC-002 |
| SEC-002 | High | Missing RLS | In progress | — | — | — |
| SEC-003 | High | No rate limit | Open | — | — | — |
```

Rules:

- Never mark an issue verified because "the code looks right". Show the test/negative
  case result.
- If a fix cannot be completed, keep the issue `Blocked` with the exact blocker and ask
  the user; do not silently skip it.
- If a fix breaks something, repair it before moving on; the issue is not done until both
  the original problem and the regression are resolved.
- Do not introduce a new dependency without explaining it and recording it in the
  ledger.
- Preserve the user's style, structure and naming. Unfamiliar files are user work:
  investigate before overwriting.

---

## Phase 5 — Stress test and full re-scan

After all approved issues are `Fixed & verified`:

1. Run the stress-test matrix from `references/SCANNING_METHODOLOGY.md` against the
   changed areas: authentication bypass attempts, IDOR/authorization, injection inputs,
   XSS payloads, CSRF, upload bypass, rate limiting, price/payment tampering, secret
   exposure, exposed files, dependency vulnerabilities, plus slow CPU/network and large
   data sets for performance.
2. Re-run the **entire** line-by-line scan and re-score all 65 checks. Use the audit
   ledger to show before/after per check.
3. Any regression or newly discovered issue is appended as `SEC-NEW-…` / `PERF-NEW-…`,
   shown to the user, and fixed through the same one-at-a-time loop **after** the user
   approves the new list (or immediately if the user pre-approved "fix everything
   including follow-ups").
4. Emit the final verification table:

```markdown
## Germaine — final verification
| Metric | Before | After |
|---|---:|---:|
| Security checks passed | /34 | /34 |
| Performance checks passed | /31 | /31 |
| Open issues | N | 0 |
| Critical / High | a / b | 0 / 0 |
| Files visited | /total | /total |
| Stress tests passed | — | /total |
```

Only when open issues = 0 and coverage = 100% (or every gap explained) is the app work
complete. Residual risks accepted by the user are listed by name, not hidden.

---

## Phase 6 — Completion gate and HTML offer

You may declare the app work complete only when every applicable check is verified, the
register has zero open issues, and the user's chosen scope is fully covered.

Then **offer** the visualization, do not assume it:

> "The hardening pass is complete: 0 open issues, all 65 checks verified. Would you like
> me to build a self-contained HTML report that visualizes the app architecture, file
> tree, security architecture, data flows and performance profile, with a dedicated
> navigable page for each area and subpages where needed?"

If yes: load `references/HTML_DESIGN_SPEC.md` and `references/HTML_REPORT_SPEC.md`, then
build the report according to those specs. If no: stop and summarize.

---

## HTML report — mandatory constraints

- **One self-contained `.html` file.** Inline CSS and inline vanilla JS only. No external
  fonts, CDNs, images, libraries, or network calls. The file must open from disk offline.
- **Navigable pages**: hash routes (`#/overview`, `#/architecture`, `#/files`,
  `#/security`, `#/security/auth`, `#/performance`, …). Sidebar navigation, breadcrumbs,
  previous/next links, and a working deep-link on load. Collapsible file tree and
  findings filters may use minimal JS, but all content is real HTML text.
- **Every detail gets a page or subpage.** No dumping everything on one scroll. Each
  finding, each architecture view, each checklist category gets its own addressable
  section. Cross-link from the register to the finding detail and back.
- **Design must follow `references/HTML_DESIGN_SPEC.md` exactly.** It is the Germaine
  corpus distilled into implementable rules: type scale, spacing grid, color contrast,
  surfaces/depth, interaction states, loading/perception, hierarchy, responsive/mobile,
  accessibility, documents/composition, motion timing and craft. Apply all of it; do not
  substitute generic design advice.
- **Verification**: after writing the HTML, open it (or parse it) and check that every
  nav link resolves to an existing section, every finding detail is reachable, there are
  no external references, and the design spec checklist in `HTML_DESIGN_SPEC.md` is
  satisfied item by item. Emit the design verification table before saying done.

---

## Failure and edge cases

| Situation | Action |
|---|---|
| User refuses approval | Stop after Phase 2/3. Never edit code. |
| User approves a subset | Fix only that subset; leave the rest `Open (deferred)` and say so. |
| Ledger interrupted | Resume from the ledger; re-read state, do not re-scan blindly. |
| Cannot run tests | Mark verification `static only` and explain; never claim dynamic proof. |
| Huge repo | Chunk files, keep the coverage ledger, parallelize reads but never skip a file. |
| Conflicting rules in the corpus | Stop and ask the user which to follow; never average them. |
| Weak model executing this skill | Follow the phases literally, emit the tables, and never skip a gate. The tables are the guardrails. |

## Anti-patterns (instant violations)

- "The code looks fine" without evidence.
- Fixing two issues in one edit.
- Marking a fix verified without a negative test.
- Generating the HTML report before approval/completion.
- Using external CSS/JS/fonts in the report.
- Inventing design numbers instead of loading `HTML_DESIGN_SPEC.md`.
- Reporting success while any check is unchecked or any N/A lacks a reason.
