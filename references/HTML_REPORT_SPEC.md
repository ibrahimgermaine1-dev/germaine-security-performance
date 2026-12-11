# HTML report specification

Produce **one self-contained HTML file** at `<project>/.ibrahimgermaine1-dev/germaine-report.html`.
It is the navigable visualization of the app after the hardening pass.

Never write this report before Phase 6 of `SKILL.md` is complete.

## Hard constraints

- One `.html` file. All CSS in `<style>`, all behaviour in a small `<script>` at the end
  of `<body>`. No external CSS, JS, fonts, images, icons, CDNs, iframes or network calls.
  It must open offline from disk.
- **Hash routing**: every page and subpage is a `<section class="page" id="page-...">`;
  links use `#/overview`, `#/architecture/context`, `#/findings/SEC-001`, etc. A tiny
  router shows one page at a time and updates the URL hash.
- **Each detail has its own page or subpage.** No single scrolling dump. Cross-link
  freely between pages; every cross-link must resolve.
- The `id` of a section must be the URL-friendly version of the route with `/` replaced
  by `-` (e.g. route `#/architecture/data-flow` → `id="architecture-data-flow"`).
- Every page has a heading, a one-line purpose, a breadcrumb trail, and previous/next
  links. The sidebar mirrors the full route tree and marks the active page.
- Redact secrets, tokens, passwords and PII everywhere, including code snippets. Use
  `<redacted>` placeholders. The file may be shared with other people.

## Canonical shell (adapt, do not re-invent)

```html
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Germaine Report — <app name></title>
<style>/* all design rules from HTML_DESIGN_SPEC.md go here */</style>
</head>
<body>
<a class="skip-link" href="#main">Skip to content</a>
<header class="topbar">…app name, overall status badge, generated date…</header>
<div class="shell">
  <nav id="sidebar" aria-label="Report sections">
    <ul> <!-- groups: Overview / Architecture / Files / Security / Findings /
             Performance / Dependencies / API & Data / Remediation / Verification /
             Appendix; each group expands to its subpages --> </ul>
  </nav>
  <main id="main">
    <nav class="breadcrumbs" aria-label="Breadcrumb">…</nav>
    <section class="page" id="overview">…</section>
    <section class="page" id="architecture" hidden>…</section>
    <section class="page" id="architecture-context" hidden>…</section>
    … one section per route …
    <nav class="pager" aria-label="Page navigation">…previous / next…</nav>
  </main>
</div>
<footer>…</footer>
<script>
  const routes = [...document.querySelectorAll('section.page')].map(s => s.id);
  function routeFromHash() {
    const r = location.hash.replace(/^#\/?/, '').replace(/\//g, '-');
    return routes.includes(r) ? r : 'overview';
  }
  function show() {
    const r = routeFromHash();
    document.querySelectorAll('section.page').forEach(s => s.hidden = s.id !== r);
    document.querySelectorAll('#sidebar a').forEach(a =>
      a.setAttribute('aria-current', a.getAttribute('href') === '#/' + r.replace(/-/g, '/') ? 'page' : 'false'));
    // breadcrumbs + pager derived from the routes array
    window.scrollTo(0, 0);
  }
  addEventListener('hashchange', show); show();
</script>
</body>
</html>
```

Adapt route slugs consistently: a subpage slug with hyphens maps back to a hash with
slashes only when the hierarchy is unambiguous. Simpler alternative: keep hash slugs
hyphenated (`#/architecture-context`) and show the hierarchy in the breadcrumbs and
sidebar. Either is valid; choose one and use it everywhere.

## Route map — build every page listed here that applies

| Route | Content |
|---|---|
| `#/overview` | Executive summary: app name, final status (0 open issues), scope, counts, top risks before, top wins after, how to navigate the report. |
| `#/scope` | Scope statement, authorization, app type, stack, what was excluded and why. |
| `#/stack` | Languages, frameworks, runtimes, build tools, deployment targets, mobile platforms, key libraries with versions. |
| `#/architecture` | Hub page: diagram index and links to every architecture subpage. |
| `#/architecture/context` | System context: actors, external systems, trust boundaries, data classes. |
| `#/architecture/containers` | Containers: web/mobile clients, API, DB, cache, queue, workers, CDN, third parties. |
| `#/architecture/components` | Component view inside each container: modules and their responsibilities. |
| `#/architecture/trust-boundaries` | Every boundary, what crosses it, expected controls, mapped checks. |
| `#/architecture/data-flow` | Source → transform → store → sink paths, with the security control on each hop. |
| `#/architecture/deployment` | Environments, regions, network topology, CI/CD path, infrastructure controls. |
| `#/files` | File-tree hub: collapsible tree, counts, and links to directory pages. |
| `#/files/<dir>` | One page per top-level directory: purpose, files, risk level, findings in that directory. Subpages `#/files/<dir>/<file>` for high-risk files: purpose, lines, checks applied, findings, related controls. |
| `#/security` | Security hub: posture summary, domain status, links to subpages. |
| `#/security/architecture` | Security architecture: authN/authZ model, secrets model, data protection, transport, headers/CORS, monitoring, session model. |
| `#/security/auth` | Authentication/session controls with check IDs and evidence links. |
| `#/security/secrets` | Secret inventory (names and locations only, values redacted), rotation status, Git-history result. |
| `#/security/database` | DB topology, RLS/policies, owner-scope rules, parameterized query coverage, business-rule enforcement. |
| `#/security/transport` | TLS/HSTS, headers set, CORS allowlist, mobile cleartext/ATS status. |
| `#/security/input` | Validation schema, output encoding, upload controls, CSRF defence. |
| `#/security/config` | Debug mode, exposed files, dependency posture, CI/CD, infra hardening. |
| `#/security/controls` | The full 34-check matrix with status, evidence and links to findings. |
| `#/findings` | Register summary: table of all issues, severity filters, before/after counts. |
| `#/findings/<ID>` | One page per issue: full schema from `ISSUE_SCHEMA.md`, before/after evidence, fix record, verification output, related check links. |
| `#/performance` | Performance hub: before/after summary, route-level scores. |
| `#/performance/metrics` | LCP/INP/CLS, load times, query counts, bundle sizes, cache hit ratios, measured on real/staged runs. |
| `#/performance/checks` | The full 31-check matrix with status and evidence. |
| `#/performance/bottlenecks` | Top bottlenecks found, root causes, and what changed. |
| `#/dependencies` | Dependency hub: counts, policy, scanning setup. |
| `#/dependencies/vulnerabilities` | CVE findings, versions before/after, exceptions. |
| `#/dependencies/unused` | Removed packages and bundle delta. |
| `#/api` | Endpoint/route map: method, path, auth requirement, validation, rate limit, response fields. |
| `#/data` | Data model: entities, sensitive fields, encryption, RLS/owner rules, retention. |
| `#/remediation` | Serial fix log: one row per approved issue in order, with status, files, probe result. This is the visible "what happened underneath" page. |
| `#/verification` | Final check matrix, stress-test matrix, coverage, regression results. |
| `#/residual-risks` | Accepted risks, why accepted, who accepted them, recommended next steps. |
| `#/appendix/methodology` | The scan method, evidence rules, severity rubric. |
| `#/appendix/checklist-coverage` | All 65 checks + extensions, one row each, with verdict. |
| `#/appendix/glossary` | Short plain-language glossary of terms used in the report. |

If a route has no content for this app, still create the page with a short "Not
applicable — reason" section rather than a dead link.

## Component library — build with these, all in plain HTML/CSS

- **Status badge**: small pill with a text label, never colour alone; labels `Critical`,
  `High`, `Medium`, `Low`, `PASS`, `FAIL`, `N/A`, `Fixed & verified`, `Blocked`.
- **Summary cards**: one entity, one title, one value, one destination; consistent
  aspect/height; used on hub pages.
- **Data tables**: `<table>` with `<caption>`, `<thead>`, `<th scope="col">`, tabular
  numbers for numeric columns (`font-variant-numeric: tabular-nums`), left-align text,
  right-align numbers, one hairline between rows, no zebra stripes, pinned header on
  vertical scroll, first column pinned on wide tables.
- **Code blocks**: `<pre><code>` with monospace only for copied strings; preserve
  whitespace; redact secrets; no syntax-highlight library.
- **File tree**: `<ul>` with nested lists, toggle buttons for directories, lazy
  expansion, arrow-key navigation, each high-risk file linking to its detail page.
- **Architecture diagrams**: CSS boxes + connectors (borders, grid, labels), one
  aspect ratio across diagrams, direct labels on nodes (no legend), a short note naming
  the slowest/hottest path. No canvas, SVG library, or Mermaid CDN.
- **Progress bar / timeline**: for remediation and verification; label text beside the
  bar; deterministic widths; respect reduced motion.
- **Callouts**: purpose-labelled blocks (`Why this matters`, `Evidence`, `Residual risk`,
  `Before`, `After`); one accent colour used consistently for the same meaning.

## Navigation rules

- Sidebar groups are navigable with arrow keys; Enter selects; current page marked with
  `aria-current="page"` and a visible non-colour indicator.
- Breadcrumbs: `Home / Section / Subpage`. Jump links need `scroll-margin-top` so
  headings never hide under the top bar.
- Previous/next links at the bottom of every page; first/last pages wrap or stop cleanly.
- A simple text filter in the sidebar can hide non-matching route labels; it must not
  break keyboard navigation.
- On load with no hash, redirect to `#/overview`. On an unknown hash, render overview
  and keep the URL clean.
- Print stylesheet: show all pages in reading order, expand the tree, hide sidebar and
  pager, preserve tables and code, page-break-inside avoid on cards/rows.

## Safety & verification before declaring done

1. Parse/read the generated HTML and confirm every `href="#/..."` has a matching
   `section.page` id. List any broken link.
2. Confirm zero external references: no `http(s)://` in `src`/`href`, no `@import`, no
   CDN, no remote font.
3. Confirm every issue ID in the register has a `#/findings/<ID>` page and every
   findings page is linked from `#/findings`.
4. Confirm no secret/PII value appears in the file (search for the secret patterns found
   during the scan — values must be redacted).
5. Confirm the design verification table from `HTML_DESIGN_SPEC.md` is filled: every
   applicable design category marked verified with evidence from the file.
6. Confirm keyboard reachability of nav and tree, `aria-current`, captions on tables,
   text labels on badges, and reduced-motion handling.
7. Open the file (or render it) and check one page from each group visually before
   reporting completion.
