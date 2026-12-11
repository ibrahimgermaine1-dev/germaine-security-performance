# Security checklist — 34 deduplicated checks

Source: deduplicated from the four audited videos (Cooked Dev's 20-item list, the two
near-identical 27-step "Vibe" prompts, and the security demos). Near-duplicates were
merged: Force HTTPS → Enforce HTTPS; Escape user content → Block XSS; Purge Git secrets
→ Scan Git history; Scan dependencies → Update vulnerable dependencies.

This is the **core** checklist. Every check is mandatory on every scan unless marked
`N/A` with a reason. Stack-specific extensions (`W*`, `M*`, `I*`) live in
`SCANNING_METHODOLOGY.md` and are additive, not replacements.

For each check record one of: `PASS` (with file:line evidence), `FAIL` (with evidence and
an issue ID), or `N/A (reason)`. Never leave a check blank.

---

## A. Authentication, identity & session

### S01 — Set up proper authentication
- **Scan for:** public routes without auth middleware, missing session checks, client-only "auth" flags, default/blank passwords, auth bypass via parameter tampering, missing email verification, missing MFA where promised.
- **Where:** route definitions, middleware chains, guards, controllers, API gateways, `AndroidManifest`/`Info.plist` exported activities, app entry points.
- **Pass evidence:** every protected route has a server-side guard; unauthenticated request yields 401/redirect.
- **Fail severity:** Critical.
- **Fix intent:** centralize auth enforcement server-side; deny by default; whitelist only truly public routes.
- **Maps to:** OWASP A01 Broken Access Control, CWE-306.

### S02 — Hash passwords with a strong, salted algorithm
- **Scan for:** plaintext passwords, MD5/SHA1/SHA256-only hashing, fast KDFs (bcrypt low cost, PBKDF2 low iterations), shared/static salts, passwords in logs or analytics.
- **Where:** user model, signup/login handlers, seed files, migrations, auth service.
- **Pass evidence:** password stored as a salted Argon2id/bcrypt/scrypt hash with tuned parameters; plaintext never persisted.
- **Fail severity:** Critical.
- **Fix intent:** Argon2id (or bcrypt with adequate cost), unique salt per password, rehash on login.
- **Maps to:** A02 Cryptographic Failures, CWE-916/CWE-759.

### S03 — Password reset links expire and are single-use
- **Scan for:** reset tokens without expiry, reusable tokens, tokens in URL that are not invalidated after use, no rate limit on reset requests, predictable tokens.
- **Where:** reset controllers, token model, email templates, job/queue code.
- **Pass evidence:** short TTL (e.g. 15 minutes), marked used on first redemption, cryptographically random, one per request.
- **Fail severity:** High.
- **Fix intent:** store hashed token with `expires_at` and `used_at`; invalidate all prior tokens when a new one is issued.
- **Maps to:** A07 Identification and Authentication Failures, CWE-640.

### S04 — Rate-limit login (and other auth endpoints)
- **Scan for:** no throttle on `/login`, `/signup`, `/reset`, `/verify-otp`; per-IP only (easily bypassed); no lockout/backoff; no response that leaks which field was wrong.
- **Where:** middleware, API gateway, contour/ingress, auth handlers.
- **Pass evidence:** per-account **and** per-IP limits with backoff; repeated failures produce 429.
- **Fail severity:** High.
- **Fix intent:** distributed rate limiter keyed by IP + normalized account; alert on spikes.
- **Maps to:** A07, CWE-307.

### S05 — Add bot protection
- **Scan for:** automated signup/abuse paths with no CAPTCHA/token/proof-of-work, no honeypot, no device/behaviour signal, public forms hit by scripts.
- **Where:** signup, contact, comment, checkout, reset endpoints.
- **Pass evidence:** a challenge or invisible bot score gates high-abuse endpoints; fails closed when the provider is unavailable.
- **Fail severity:** Medium (High if fraud/payment path).
- **Fix intent:** risk-based challenge; keep user experience light for known-good sessions.
- **Maps to:** A07, CWE-799.

### S06 — Log and monitor suspicious activity
- **Scan for:** no audit log for auth events, privilege changes, payments, admin actions; logs containing secrets/PII; no alerting on repeated failures; unbounded log retention.
- **Where:** logging middleware, observability config, SIEM hooks, admin controllers.
- **Pass evidence:** structured events with actor, action, resource, IP, timestamp; alerts exist for failed-login bursts and admin actions; logs scrubbed of secrets.
- **Fail severity:** Medium (High for regulated data).
- **Fix intent:** append-only audit trail, redact secrets, define alert thresholds and retention.
- **Maps to:** A09 Security Logging and Monitoring Failures, CWE-778.

### S07 — Lock down admin routes and verify roles
- **Scan for:** role inferred from client input, admin UI hidden but API open, missing object-level authorization, default admin accounts, role escalation via mass assignment.
- **Where:** admin controllers, RBAC/ABAC code, route guards, seed/admin creation scripts.
- **Pass evidence:** server checks role on every admin request; a normal user receives 403 on direct URL/API access.
- **Fail severity:** Critical.
- **Fix intent:** enforce RBAC server-side; deny by default; separate admin origin or network where practical.
- **Maps to:** A01, CWE-285/CWE-269.

### S08 — Secure session cookies
- **Scan for:** cookies without `HttpOnly`, `Secure`, `SameSite=Lax/Strict`; long-lived sessions; session ID in URL; no rotation on login; no invalidation on logout.
- **Where:** auth/session config, framework config, reverse-proxy config, mobile token storage.
- **Pass evidence:** `Set-Cookie` includes all three flags, reasonable expiry, rotation on privilege change, server-side revocation on logout.
- **Fail severity:** High.
- **Fix intent:** harden cookie attributes; rotate and revoke; prefer short-lived access tokens with refresh rotation.
- **Maps to:** A05 Security Misconfiguration, CWE-614/CWE-1275.

### S09 — Add CSRF protection
- **Scan for:** state-changing GETs, POST endpoints without anti-CSRF token/`Origin`/`Sec-Fetch-Site` checks, permissive CORS that enables cross-site writes, cookie auth on APIs without CSRF defence.
- **Where:** form handlers, mutation endpoints, middleware, CORS config.
- **Pass evidence:** synchronizer token or double-submit with `SameSite`; cross-origin mutation returns 403.
- **Fail severity:** High.
- **Fix intent:** require token on every mutating request; verify Origin for fallback; keep `SameSite=Lax+`.
- **Maps to:** A01, CWE-352.

---

## B. Secrets, keys & environment

### S10 — Hide API keys (no secret in client code)
- **Scan for:** `sk_`, `ghp_`, `AKIA`, private keys, tokens, passwords in front-end bundles, mobile binaries/resources, committed config, source maps, environment files shipped to client.
- **Where:** `src/`, built assets, mobile resources, Docker images, git history, CI logs.
- **Pass evidence:** no secret value appears in client-reachable code; secrets resolved server-side at runtime.
- **Fail severity:** Critical.
- **Fix intent:** move secret to server/env/secret manager; proxy the third-party call through your backend.
- **Maps to:** A02, CWE-798.

### S11 — Use a public/DB-safe key on the client
- **Scan for:** service-role or admin DB key used in browser/mobile; client able to call privileged endpoints directly; anon key without row policies.
- **Where:** client config, Supabase/Firebase-style clients, API clients.
- **Pass evidence:** client uses a restricted public key; all privileged operations go through server with authorization.
- **Fail severity:** Critical.
- **Fix intent:** issue scoped public keys; keep the service key server-only.
- **Maps to:** A01/A02, CWE-798.

### S12 — Check environment variables
- **Scan for:** `PUBLIC_`/`NEXT_PUBLIC_`/`VITE_`-prefixed secrets, secrets in client bundle, `.env` committed, env values logged at startup, missing validation of required env vars.
- **Where:** `.env*`, build config, CI variables, deployment manifests, `process.env`/`import.meta.env` usage.
- **Pass evidence:** only non-sensitive values are exposed to client; startup validates presence and fails closed.
- **Fail severity:** High.
- **Fix intent:** classify variables; prefix only public ones; validate at boot.
- **Maps to:** A05, CWE-526.

### S13 — Scan Git history for leaked secrets / purge Git secrets
- **Scan for:** secrets in any commit, including deleted files, branches, tags, stashes; large backup/SQL dumps ever committed; `.git/config` with credentials.
- **Where:** `git log -p`, all refs, `git grep` across history, pre-commit hooks.
- **Pass evidence:** history scan clean; or all leaked values rotated (S14) and history rewritten/purged where feasible.
- **Fail severity:** Critical if a live secret was ever committed.
- **Fix intent:** use gitleaks/trufflehog or equivalent; rotate first, then purge history; add pre-commit secret scanning.
- **Maps to:** A02, CWE-540.

### S14 — Revoke and replace compromised / leaked keys
- **Scan for:** rotated keys still accepted, old keys not revoked, no key inventory, no rotation runbook, long-lived keys with no expiry.
- **Where:** secret manager, third-party dashboards, auth config, deployment vars.
- **Pass evidence:** every exposed key is revoked and replaced; old key returns 401; rotation date recorded.
- **Fail severity:** Critical.
- **Fix intent:** revoke → issue new → deploy → verify old fails; then mark ledger item done.
- **Maps to:** A02, CWE-798.

---

## C. Database, data integrity & business logic

### S15 — Lock down the database
- **Scan for:** public/network-exposed DB ports, default credentials, wildcard DB user grants, direct client DB connections, no network policy, missing backups/encryption at rest.
- **Where:** DB config, infra manifests, connection strings, firewall rules, IaC.
- **Pass evidence:** DB reachable only from app tier; least-privilege users; encrypted at rest; backups tested.
- **Fail severity:** Critical.
- **Fix intent:** private networking, least privilege, secrets from manager, encrypted backups.
- **Maps to:** A05/A02, CWE-284.

### S16 — Enable RLS (row-level security)
- **Scan for:** tables without RLS where multi-tenant data exists; policies that allow `USING (true)`; service-role bypass from client; missing policies for UPDATE/DELETE.
- **Where:** migrations, policy SQL, Supabase/Postgres config.
- **Pass evidence:** each tenant-scoped table has RLS enabled with tested policies for SELECT/INSERT/UPDATE/DELETE.
- **Fail severity:** Critical in multi-tenant apps.
- **Fix intent:** enable RLS, write explicit policies per operation, test as two different users.
- **Maps to:** A01, CWE-284.

### S17 — Lock record access (owner-only)
- **Scan for:** object IDs from client used directly in queries without ownership check; IDOR/BOLA; guessable sequential IDs; admin-only records readable by users.
- **Where:** detail/update/delete handlers, query builders, GraphQL resolvers.
- **Pass evidence:** request for another user's record returns 404/403; tested with two accounts.
- **Fail severity:** Critical.
- **Fix intent:** scope every query by authenticated principal, not just by ID; prefer opaque IDs.
- **Maps to:** A01 (BOLA), CWE-639.

### S18 — Block field tampering (mass assignment)
- **Scan for:** request body spread directly into ORM create/update; client can set `role`, `owner_id`, `is_admin`, `balance`, `status`, `price`; PATCH accepting arbitrary fields.
- **Where:** controllers, DTOs, serializers, form bindings, ORM models with permissive fillable attributes.
- **Pass evidence:** explicit allowlist of writable fields; sending `role=admin` is ignored or rejected.
- **Fail severity:** High/Critical.
- **Fix intent:** strict DTO/schema validation with allowlists; never bind raw request objects to models.
- **Maps to:** A01/A04, CWE-915.

### S19 — Use parameterized queries
- **Scan for:** string concatenation/interpolation of user input into SQL, NoSQL operators passed from client, raw queries with template literals, unsafe ORDER BY/LIMIT from params.
- **Where:** repositories, raw SQL helpers, search endpoints, reporting queries.
- **Pass evidence:** all queries use placeholders/binding; injection probe returns no data loss.
- **Fail severity:** Critical.
- **Fix intent:** parameterized queries/ORM query builder; allowlist sortable columns.
- **Maps to:** A03 Injection, CWE-89/CWE-943.

### S20 — Verify prices and payments on the server
- **Scan for:** price/quantity/discount/currency from client trusted, webhook signature not verified, payment success determined by browser screen, negative or zero amounts accepted, no idempotency on charge.
- **Where:** checkout/cart code, webhook handlers, payment SDK usage, refund flows.
- **Pass evidence:** amount recomputed from server catalog; webhook signature verified; replay/duplicate prevented.
- **Fail severity:** Critical.
- **Fix intent:** server-side pricing, verify signatures, idempotency keys, reconcile with provider.
- **Maps to:** A04 Insecure Design, CWE-602/CWE-345.

---

## D. Transport, headers & origin

### S21 — Enforce HTTPS
- **Scan for:** `http://` URLs in code/config/redirects, mixed content, no HSTS, TLS termination allowing plaintext to app, mobile cleartext traffic allowed.
- **Where:** URL constants, reverse proxy/ingress, `AndroidManifest` (`usesCleartextTraffic`), `Info.plist` ATS, links in emails.
- **Pass evidence:** all internal/external calls use HTTPS; HSTS set; HTTP redirects to HTTPS.
- **Fail severity:** High.
- **Fix intent:** TLS everywhere, HSTS, reject mixed content, disable cleartext in mobile.
- **Maps to:** A02, CWE-319.

### S22 — Add security headers
- **Scan for:** missing `Content-Security-Policy`, `Strict-Transport-Security`, `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`, `Permissions-Policy`; permissive CSP with `unsafe-inline`/`*`; missing `frame-ancestors`.
- **Where:** server config, middleware, CDN/edge config, Next/Express/Nginx configs.
- **Pass evidence:** responses include the full header set; CSP reported by scanner with no critical bypass.
- **Fail severity:** Medium/High.
- **Fix intent:** deploy strict CSP with nonces/hashes where possible, HSTS with long max-age, deny framing, set referrer/permissions policy.
- **Maps to:** A05, CWE-693.

### S23 — Restrict CORS to approved origins
- **Scan for:** `Access-Control-Allow-Origin: *` with credentials, reflected Origin header, wildcard subdomains, all methods/headers allowed, preflight not validated, CORS on admin or internal APIs.
- **Where:** CORS middleware, API gateway, server config.
- **Pass evidence:** allowlist of exact origins; credentials only with explicit origins; unapproved origin blocked by browser and server.
- **Fail severity:** High if credentials are involved.
- **Fix intent:** explicit origin allowlist per environment, validate Origin server-side, restrict methods/headers.
- **Maps to:** A05/A01, CWE-942.

---

## E. Input, output & uploads

### S24 — Validate all input server-side
- **Scan for:** client-only validation, missing length/type/range checks, negative quantities, oversized payloads, unvalidated JSON shape, path/URL parameters reaching filesystem or redirects, schema validation absent.
- **Where:** controllers, DTOs, middleware, API schema definitions, form handlers.
- **Pass evidence:** every request validated by a strict schema on the server; invalid inputs rejected with 400.
- **Fail severity:** High.
- **Fix intent:** central schema validation (e.g. Zod/Joi/Pydantic), allowlists, size limits, reject unknown fields.
- **Maps to:** A03/A04, CWE-20.

### S25 — Block XSS / escape user content
- **Scan for:** `innerHTML`, `dangerouslySetInnerHTML`, `v-html`, template literals inserted into DOM, unescaped server rendering, `javascript:` URLs, untrusted values in attributes, markdown/HTML renderers without sanitization.
- **Where:** templates, components, rich-text renderers, email templates, admin previews.
- **Pass evidence:** payload like `<script>alert(1)</script>` renders as text; CSP present as second layer.
- **Fail severity:** High/Critical.
- **Fix intent:** contextual output encoding, sanitize allowed HTML with a vetted library, never build HTML with string concatenation.
- **Maps to:** A03, CWE-79.

### S26 — Restrict file uploads by type, size and content
- **Scan for:** extension-only checks, no MIME sniffing, no size limit, uploads to executable/webroot paths, original filenames used as paths, no malware scanning, public URL guessable, SVG uploads with scripts.
- **Where:** upload handlers, object storage config, file serving routes, mobile attachment pickers.
- **Pass evidence:** allowlisted type + size + content sniff, stored outside webroot with random name, served via controlled route with safe headers.
- **Fail severity:** High/Critical.
- **Fix intent:** validate magic bytes, cap size, randomize names, store private by default, serve with `Content-Disposition: attachment` and no execution.
- **Maps to:** A04/A03, CWE-434.

---

## F. Configuration, supply chain & exposure

### S27 — Encrypt sensitive data
- **Scan for:** PII/secrets stored plaintext in DB, local storage, mobile preferences/plist, logs, analytics, backups; weak ciphers; keys stored next to data; no field-level encryption for regulated fields.
- **Where:** models, local storage helpers, mobile storage, logging, backups.
- **Pass evidence:** sensitive fields encrypted at rest with managed keys; transport encrypted (S21); logs redacted.
- **Fail severity:** High.
- **Fix intent:** encryption at rest + field-level encryption for high-value data; key management separate from data.
- **Maps to:** A02, CWE-311/CWE-312.

### S28 — Disable production debug mode
- **Scan for:** `DEBUG=True`, development error pages with stack traces, verbose logging, dev endpoints enabled in prod, source maps shipped, dev CORS, seeded test users live.
- **Where:** env config, framework settings, deployment manifests, error handlers.
- **Pass evidence:** production returns generic error with reference ID; no stack traces or debug routes reachable.
- **Fail severity:** High.
- **Fix intent:** environment-based config, generic errors to users, detailed errors only in protected logs.
- **Maps to:** A05, CWE-489.

### S29 — Update vulnerable dependencies
- **Scan for:** known CVEs in lockfiles, outdated frameworks, unpatched transitive packages, no SCA in CI, abandoned packages.
- **Where:** `package-lock.json`, `pnpm-lock.yaml`, `yarn.lock`, `Pipfile.lock`, `requirements.txt`, `go.sum`, `Cargo.lock`, `Podfile.lock`, `gradle.lockfile`.
- **Pass evidence:** dependency audit clean or all findings triaged with documented exceptions; automated scanning in CI.
- **Fail severity:** High/Critical depending on CVE.
- **Fix intent:** patch to fixed versions, test compatibility, pin versions, enable automated alerts.
- **Maps to:** A06 Vulnerable and Outdated Components, CWE-1104.

### S30 — Remove unused packages/dependencies
- **Scan for:** declared but unimported packages, duplicate libs, legacy polyfills, unused SDKs, dead plugins, large unused icon sets — each is extra attack surface and bundle weight.
- **Where:** manifests vs import graph, bundle analyzer output, mobile build phases.
- **Pass evidence:** every declared dependency is used or removed; bundle graph has no orphan branches.
- **Fail severity:** Low/Medium (Medium if vulnerable).
- **Fix intent:** remove unused deps, verify build/tests, keep the lockfile clean.
- **Maps to:** A06, CWE-1104.

### S31 — Check for exposed public files
- **Scan for:** `/.env`, `/.git/config`, `/backup.sql`, `/db-dump.sql`, `/.env.backup`, `/.DS_Store`, source maps, admin paths, directory listing, static folder serving dotfiles.
- **Where:** static/public folder, web server config, CDN origin, build output, mobile bundled resources.
- **Pass evidence:** probe each path; all return 404/403; no directory listing.
- **Fail severity:** High/Critical.
- **Fix intent:** exclude dotfiles from build, deny rules at server/CDN, remove sensitive files from public dir.
- **Maps to:** A05, CWE-548.

### S32 — Trim API responses
- **Scan for:** full user objects returned to clients, password hashes/tokens/internal IDs/flags in responses, GraphQL over-fetching, verbose error bodies, debug fields, PII in list endpoints.
- **Where:** serializers, DTOs, resolvers, error handlers, API gateway transforms.
- **Pass evidence:** response schema contains only required fields; no secret/hash fields serialized.
- **Fail severity:** Medium/High.
- **Fix intent:** explicit response DTOs/allowlists, strip sensitive fields globally, minimal error bodies.
- **Maps to:** A01/A02, CWE-200.

---

## G. Verification & reporting

### S33 — Run a full security review
- **Scan for:** no holistic pass across auth, keys, database, headers, inputs, payments, files, network and dependencies; checklist items checked in isolation while their interactions are unsafe.
- **Where:** the whole system — cross-file and cross-service traces.
- **Pass evidence:** a review matrix covers every domain and every trust boundary; threat model updated.
- **Fail severity:** High if absent.
- **Fix intent:** produce the domain × boundary matrix, mark gaps, assign owners.
- **Maps to:** A04, CWE-1008 (defensive programming).

### S34 — Test every fix and report findings and fixes
- **Scan for:** no regression test for a security fix, no before/after evidence, no written report of open vs fixed items, fixes deployed without verification.
- **Where:** test suite, CI, audit ledger, release notes.
- **Pass evidence:** every fix has a negative test or equivalent proof, status `Fixed & verified`, and a final report listing fixed + retested vs still open.
- **Fail severity:** Medium (High if a critical fix was unverified).
- **Fix intent:** write the test, run it, record output, produce the final report.
- **Maps to:** A09, CWE-693.

---

## Coverage matrix (fill during the scan)

| Domain | Checks | Status | Evidence |
|---|---|---|---|
| Authentication & session | S01–S09 | | |
| Secrets & environment | S10–S14 | | |
| Database & business logic | S15–S20 | | |
| Transport, headers, CORS | S21–S23 | | |
| Input, output, uploads | S24–S26 | | |
| Config & supply chain | S27–S32 | | |
| Verification & reporting | S33–S34 | | |
