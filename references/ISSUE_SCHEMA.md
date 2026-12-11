# Issue schema, register & ledger

## Issue format — use exactly this for every finding

```markdown
### SEC-001 — Hardcoded Stripe secret in client bundle
- **Category:** Secrets & environment
- **Severity:** Critical
- **Checks:** S10, S12
- **CWE / OWASP:** CWE-798 / A02 Cryptographic Failures
- **Locations:** `src/config/api.js:12`, `src/components/Checkout.jsx:41`
- **Evidence:**
  `const stripeKey = "sk_live_…"  // <redacted in report>`
  (The real value was read during the scan but is never reproduced in the register,
  ledger, HTML report, or chat output.)
- **Impact:** Anyone can read the secret from the published bundle and use it to charge
  or refund against the merchant account.
- **Exploit / failure scenario:** Open the site, view source/bundle, extract the key,
  call the provider API directly.
- **Recommended fix:** Remove the key from client code, expose a server proxy endpoint,
  read the secret from the server environment/secret manager, then revoke the old key.
- **Effort:** M (client + server + rotation)
- **Status:** Open
- **Fix record:** (filled in Phase 4 — changed files, test output, regression check, order)
```

Rules:

- ID prefix `SEC-` for security, `PERF-` for performance, `SEC-NEW-` / `PERF-NEW-` for
  findings discovered during Phase 5.
- **Never write a live secret, token, password, private key or PII into evidence.** Show
  the pattern and mark it `<redacted in report>`. The file:line is enough to locate it.
- One issue = one root cause. Multiple locations are listed under one issue.
- If a single change fixes two checks (e.g. S30/P11), keep one issue and list both
  checks, with before/after measurements for each impact.
- `Effort`: S (< 1 file / trivial), M (a few files or config + code), L (architecture,
  migration, or third-party coordination).

## Status lifecycle

`Open` → `Approved` → `In progress` → `Fixed & verified` (terminal)
or `Blocked` (needs user input) or `Deferred` (user excluded it from the approved list).

`Fixed & verified` requires: changed files listed, the original failing probe re-run
with output, and a regression check recorded. Anything less stays `In progress`.

## Register summary table (emit at end of Phase 2)

```markdown
| ID | Severity | Title | Checks | Locations | Effort | Status |
|---|---|---|---|---|---|---|
| SEC-001 | Critical | Hardcoded Stripe secret | S10,S12 | src/config/api.js:12 | M | Open |
| PERF-001 | High | 10k rows in DOM | P23 | src/components/List.tsx:88 | M | Open |
```

## Coverage matrix (emit at end of Phase 1 and Phase 5)

```markdown
| Check group | Total | PASS | FAIL | N/A | Evidence status |
|---|---:|---:|---:|---:|---|
| Security S01–S09 | 9 | | | | |
| Security S10–S14 | 5 | | | | |
| Security S15–S20 | 6 | | | | |
| Security S21–S23 | 3 | | | | |
| Security S24–S26 | 3 | | | | |
| Security S27–S32 | 6 | | | | |
| Security S33–S34 | 2 | | | | |
| Performance P01–P15 | 15 | | | | |
| Performance P16–P29 | 14 | | | | |
| Performance P30–P31 | 2 | | | | |
| Extensions W/M/I/PX | | | | | |
```

## Ledger

Copy `templates/audit-ledger.md` into `<project>/.germaine/audit-ledger.md` at Phase 0
and update it after **every** scan batch, register change, approval decision, fix, and
verification. The ledger is the user's window into what is happening underneath and the
recovery point if the session is interrupted.

Ledger rules:

- Append-only for the fix log; never rewrite history to make a failure disappear.
- Each fix-log row: order, ID, status, files changed, probe run, result, regression check.
- Record approval verbatim (who approved what, and when in the session sequence).
- On resume: read the ledger first, verify the current files match the recorded state,
  then continue from the first non-verified issue.
