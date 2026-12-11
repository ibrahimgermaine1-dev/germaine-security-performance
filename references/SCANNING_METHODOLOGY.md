# Scanning methodology

This file defines **how** to scan. The two checklists define **what** to scan. Follow
both. There is no shortcut that replaces reading the code.

## 1. Coverage discipline (non-negotiable)

1. **Build a manifest first.** Enumerate every file in scope (excluding only generated
   directories with a stated reason, e.g. `node_modules`, `dist`, build caches — but
   still inspect their config and at least sample their output for secrets). Record:
   path, size, type, and assigned scan batch.
2. **Read line by line.** For source files, read the whole file in bounded chunks
   (200–400 lines). For each chunk record: file, line range, checks considered, notes.
   Do not skim. Do not rely on filenames to infer content.
3. **Grep is a pointer, not proof.** Use search to locate candidate hits, then open the
   file and read the surrounding function. A search miss does not authorize skipping a
   file that fits in a single read. For large minified/generated files, document the
   search you ran and the sampling you did.
4. **Coverage denominator.** Track `files visited / files total` and
   `lines read / lines total`. The scan is complete only at 100%, or with every gap
   explicitly listed as `UNREAD` with reason and alternative evidence.
5. **Parallelize reads, not judgement.** You may read many files in parallel, but each
   check's verdict must be reasoned from the actual lines.
6. **No edits during the scan.** Candidate fixes go into the notes, not the files.
7. **Include non-obvious code**: configs, CI workflows, Dockerfiles, IaC, migrations,
   seed data, test fixtures (they often contain real secrets), webhooks, scripts,
   `.env.example`, manifests, build configs, and local storage helpers.

### Recommended scan order

1. Entry points and routing (what is public, what is protected) → S01, S07, S21, S23, P20.
2. Auth/session/identity files → S01–S09, S34.
3. Data layer and queries → S15–S20, S27, P05, P08, P10, P17, P24, P25.
4. Request handling and validation → S18, S24, S25, S26, P04, P12.
5. Client/UI rendering → S25, P01, P02, P03, P13, P14, P15, P16, P22, P23, P26.
6. Config, secrets, infra, CI → S10–S14, S21–S23, S28–S31, P06, P09, P19, P27, P28, P29.
7. Dependency manifests and lockfiles → S29, S30, P11.
8. Observability and tests → S06, S33, S34, P18, P30, P31.
9. Git history → S13.
10. Full re-read of any file that changed while reasoning (never trust memory).

## 2. Data-flow tracing method

For each **source**, list every **sink** it reaches and record the path with file:line:

| Sources | Sinks |
|---|---|
| Form fields, query params, route params, headers, cookies | DB query, DOM/HTML, shell/exec, file path, redirect, email, payment, webhook, third-party API, log |
| File uploads | filesystem, object storage, public URL, image processor |
| Webhooks / callbacks | payment state, order state, user state |
| Deep links / intents (mobile) | navigation, WebView, internal API |
| Clipboard / QR / NFC / push payload | navigation, state mutation, WebView |
| Local storage / preferences / SQLite (mobile) | auth state, request headers, rendered UI |

A flow is unsafe if any untrusted source reaches a sink without a validation,
authorization, encoding, or parameterization step in between. Record that missing step
as the issue; the sink is the location.

## 3. Severity rubric

| Severity | Definition | Examples |
|---|---|---|
| Critical | Direct compromise of data/account/system, or trivially exploitable by an unauthenticated attacker | exposed secret, SQL injection, missing auth on admin, IDOR on records, RLS off, price tampering |
| High | Serious weakening, exploitable with some conditions or privileges | CSRF, XSS, weak session cookie, rate limit missing on login, vulnerable dependency with known RCE, exposed files |
| Medium | Meaningful risk or large performance/user impact | missing security headers, verbose errors, unnecessary data exposure, N+1, no CDN, large bundle |
| Low | Hardening/hygiene or small efficiency gain | unused dependency, minor response trimming, missing telemetry field |
| Performance | Any P-check failure; severity = user/business impact (Critical if it blocks core flow at scale) | no pagination, 10k DOM rows, sequential waterfall, no compression |

When a finding fits two severities, take the higher and explain why in the issue.

## 4. Trust-boundary map (fill during Phase 0)

```markdown
| Boundary | Crossing | Controls expected | Checks |
|---|---|---|---|
| Browser/mobile → API | HTTP(S) request | auth, CSRF, validation, rate limit, TLS | S01,S04,S09,S21,S23,S24 |
| API → DB | query | parameterized, RLS, owner scope, least privilege | S15–S20 |
| API → third party | outbound call | timeout, secret server-side, signature verify | S10,S12,S20,P12 |
| Admin → user data | privileged action | RBAC + audit log | S06,S07 |
| Public → static assets | file serving | no dotfiles, no source maps, cache headers | S31,P06,P27 |
| Device → app storage | local data | encryption, no secrets, no PII in logs | S27,M01–M16 |
```

## 5. Stack-specific extension checks

These are **additive** to the 65 core checks. Apply the block matching the app type;
record results as `W##`, `M##`, `I##`, `PX##` in the ledger and register. Mark `N/A`
only when the stack truly lacks the surface (e.g. no WebView → M05 N/A).

### 5.1 Web / browser (W01–W18)

- **W01** CSP uses nonces/hashes, no `unsafe-inline`/`unsafe-eval` unless justified; `frame-ancestors 'none'` or allowlist.
- **W02** Subresource Integrity on third-party scripts/styles.
- **W03** Cookies scoped with `Domain`, `Path`, `Secure`, `HttpOnly`, `SameSite`; no wildcard domain sharing.
- **W04** Open redirect: no user-controlled `returnUrl`/`next` without allowlist.
- **W05** SSRF: no user-controlled URL fetched server-side without scheme/host allowlist and metadata-IP blocking.
- **W06** Prototype pollution: no unsafe deep-merge/`__proto__`/`constructor` from parsed input.
- **W07** Path traversal: no user input in filesystem path without canonicalization + allowlist.
- **W08** Command/template injection: no user input in shell, template engines, or deserializers.
- **W09** Mass assignment in GraphQL/mutation inputs and REST PATCH (reinforces S18).
- **W10** GraphQL introspection and playground disabled in production; depth/query-cost limits.
- **W11** JWT: algorithm allowlisted (no `alg:none`), strong secret/asymmetric keys, expiry, issuer/audience checked, `jti`/revocation where needed.
- **W12** OAuth/OIDC: `state` validated, PKCE used, redirect URI exact-match, tokens not in URL.
- **W13** Webhook signatures verified with constant-time comparison; replay window enforced.
- **W14** Source maps not publicly served in production.
- **W15** Secrets/PII not written to console or third-party analytics/loggers.
- **W16** `rel="noopener noreferrer"` on `target="_blank"` links; no reverse tabnabbing.
- **W17** Clickjacking defence (X-Frame-Options/CSP frame-ancestors) on authenticated pages.
- **W18** Dependency integrity in CI (lockfile frozen, no untrusted postinstall scripts).

### 5.2 Mobile (M01–M18)

- **M01** Secrets/tokens stored in Keychain (iOS) / Android Keystore, not plaintext preferences, plist, SQLite, or assets.
- **M02** No API keys, endpoints, or credentials hardcoded in binary/resources (strings scan).
- **M03** Certificate pinning or equivalent for sensitive traffic; no trust of user CAs in production.
- **M04** Network security config: cleartext disabled; ATS exceptions justified; no broad `NetworkSecurityConfig` permissiveness.
- **M05** WebView: JavaScript disabled unless required; no `@JavascriptInterface` exposed to untrusted content; URL allowlist; no `file://` access.
- **M06** Deep links / app links: host and path allowlisted; no arbitrary activity or URL launch from intent extras.
- **M07** Permissions minimized; dangerous permissions justified; runtime permission prompts explained.
- **M08** `android:allowBackup="false"` for sensitive data; no unencrypted backups; iCloud/Keychain sync rules reviewed.
- **M09** `android:debuggable="false"` in release; no debug providers/activities exported.
- **M10** Exported components protected with permissions; implicit intents restricted.
- **M11** Local DB/Realm/SharedPreferences encrypted; no PII in logs/crash reports.
- **M12** Screenshot/preview protection for sensitive screens (FLAG_SECURE / privacy snapshot).
- **M13** Clipboard not used to carry secrets; no sensitive data copied silently.
- **M14** Biometric fallback does not weaken to device PIN only for high-value actions; re-auth for sensitive actions.
- **M15** Token refresh rotation, secure logout (revoke refresh token), no long-lived access tokens in storage.
- **M16** Root/jailbreak detection and anti-tamper where the threat model requires it (financial/enterprise apps).
- **M17** Push notification payloads treated as untrusted: no navigation/state mutation from arbitrary payload fields.
- **M18** App updates/TLS: no HTTP download of OTA bundles; code integrity verification for any dynamic update.

### 5.3 API / backend / infrastructure (I01–I14)

- **I01** Auth on every endpoint except an explicit public allowlist; deny by default.
- **I02** Object-level authorization on every ID-based route (BOLA/IDOR) — reinforces S17.
- **I03** Rate limits and payload size limits on all mutation and auth endpoints.
- **I04** Timeouts, retries with backoff, and circuit breakers on all outbound calls.
- **I05** CORS allowlist per environment; no credentials with wildcard origin.
- **I06** TLS enforced in transit, HSTS set, internal service mesh mTLS where applicable.
- **I07** Secrets from a secret manager; none in images, env files in repo, IaC, or CI logs.
- **I08** Audit logs for auth, admin, payment, and data mutation; immutable/append-only where possible.
- **I09** CI/CD: pinned action versions, protected branches, signed builds, no secrets in PR checks from forks.
- **I10** Containers: non-root user, read-only root filesystem, no privileged mode, minimal base image.
- **I11** IaC: no public S3 buckets/DB ports, least-privilege IAM, encryption at rest enabled.
- **I12** Error handling: generic client errors, detailed logs server-side, no stack traces or SQL in responses.
- **I13** Backup encryption and restore test; retention policy defined.
- **I14** Dependency and container image scanning in CI with a triage policy.

### 5.4 Performance engineering extensions (PX01–PX12)

- **PX01** Core Web Vitals targets measured: LCP, INP, CLS; budget per route.
- **PX02** Bundle budget enforced in CI (initial JS/CSS bytes), with delta reporting.
- **PX03** Image dimensions reserved (width/height or aspect-ratio) to prevent CLS.
- **PX04** `font-display: swap`, preload of primary font, WOFF2 only.
- **PX05** HTTP/2 or HTTP/3 enabled; connection reuse.
- **PX06** Cache header audit: hashed assets immutable; HTML revalidated; API private/no-store where appropriate.
- **PX07** Query plan review for top 10 queries; index coverage; no full scans on hot paths.
- **PX08** Connection pool sized against DB max connections and instance count.
- **PX09** Queue backpressure and retry/dead-letter strategy for background jobs.
- **PX10** SSR/SSG/ISR chosen per route type; hydration cost measured.
- **PX11** Memoization/selectors used for expensive derived state; render profiler evidence.
- **PX12** Reduced-motion respected; animations do not block interaction.

## 6. Stress-test matrix (Phase 5)

Run each probe against the changed areas in a local/test environment you own. Record
expected vs actual. A test passes only if the app behaves safely *and* the event is
logged (where applicable).

| Area | Probe | Pass condition |
|---|---|---|
| Auth | no token, expired token, token from another user, `alg:none` JWT | 401/403; no data returned |
| Authorization | request another user's/tenant's object ID; change `role`/`owner_id` in body | 403/404; server ignores client role |
| Injection | `' OR 1=1--`, `"; DROP TABLE--`, template expression, NoSQL operator in params | parameterized/quoted; no data change, no SQL error |
| XSS | `<script>alert(1)</script>`, `"><img src=x onerror=...>`, `javascript:` URL | rendered as text/sanitized; no execution |
| CSRF | cross-origin POST with cookie, missing token, forged Origin | 403 |
| Uploads | `.php` renamed `.png`, double extension, oversized file, SVG with `<script>`, polyglot | rejected by type+size+content; stored outside webroot |
| Rate limit | 20 rapid logins / OTP requests | 429 after threshold; backoff |
| Payments | alter price/quantity in request; replay webhook; unverified signature | server price used; replay rejected |
| Secrets | grep built bundle and binary for secret patterns; fetch `/.env`, `/.git/config`, `/backup.sql` | no hits; 404/403 |
| Headers/CORS | inspect response headers; request from unapproved Origin | full header set; Origin blocked |
| Dependencies | run lockfile audit | no untriaged critical/high CVEs |
| Performance | Slow 3G + 4× CPU slowdown; 10k-row list; slow third-party stub; 100 concurrent requests | usable; no layout shift; no waterfall; no connection exhaustion |
| Performance | DB `EXPLAIN` for top queries | index used; constant query count for lists |

## 7. Verification rules

- A check is `PASS` only with evidence: file:line snippet, measured output, or a
  documented full-tree search with the exact query used.
- A check is `FAIL` only with a register issue ID and a short evidence snippet.
- `N/A` requires a reason that another human could verify (e.g. "no file uploads exist;
  searched for multipart/form-data and upload handlers across all 120 files").
- After a fix, re-run the exact probe that failed and record before/after output.
- At the end, re-run the complete scan. Never reuse earlier PASSes from before the fixes
  if the fix touched related code.
- If a test cannot be run, say `static only` and do not claim dynamic proof.
