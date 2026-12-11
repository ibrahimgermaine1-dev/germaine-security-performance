# Performance checklist — 31 deduplicated checks

Source: the 31-point app-performance prompt from the audited video. Each check is
mandatory unless `N/A (reason)` is recorded with evidence.

Cross-reference: P11 (remove unused dependencies) is the same root change as S30. Scan
once, but record the security impact in the security checklist and the bundle/startup
impact here. Do not count it as two separate fixes in the register — one issue, two
checks, two before/after measurements.

For each check record `PASS` (file:line or measured proof), `FAIL` (issue ID), or
`N/A (reason)`. Never leave a check blank.

---

## A. Loading & perceived speed

### P01 — Add skeleton loading screens
- **Symptom:** blank screen or spinner on first load/route change; layout jumps when data arrives.
- **Scan for:** loading branches that render `null`/empty container, generic full-page spinners, skeletons whose shape differs from the final content.
- **Where:** route loaders, data-fetch hooks/components, splash screens, mobile shimmer views.
- **Pass evidence:** skeleton matches the final layout's box geometry; no layout shift when data lands.
- **Fix intent:** render a structural placeholder with the same dimensions as the real content; shimmer left-to-right (reading direction).
- **Measures:** CLS, first-contentful paint.

### P02 — Serve images in WebP or AVIF
- **Symptom:** large PNG/JPEG payloads, slow LCP, images larger than displayed size.
- **Scan for:** `<img src=".png/.jpg">` without modern-format alternatives, no `picture`/`srcset`, no resizing, no compression pipeline.
- **Where:** components, templates, asset pipeline, CDN image transforms, mobile asset catalogs.
- **Pass evidence:** modern format served with fallback; responsive sizes; same visual with smaller file.
- **Fix intent:** generate WebP/AVIF derivatives, use `<picture>` or content negotiation, compress and size correctly.
- **Measures:** image transfer bytes, LCP.

### P03 — Prevent duplicate API calls
- **Symptom:** same `GET /user` fired by header, profile and sidebar; duplicate network entries in devtools.
- **Scan for:** each component fetching shared data independently, no request cache/dedupe layer, effects fired by multiple dependencies.
- **Where:** data-fetch hooks, stores, query clients, service layer.
- **Pass evidence:** one in-flight request shared by all consumers (request coalescing/cache).
- **Fix intent:** central query cache/dedupe keyed by endpoint+params; abort on unmount.
- **Measures:** request count per route.

### P04 — Debounce search and autocomplete inputs
- **Symptom:** one request per keystroke; typing feels laggy; rate limits hit.
- **Scan for:** `onChange`/`onInput` handlers that fetch directly, no debounce/throttle, no cancellation of stale requests.
- **Where:** search boxes, filters, autocomplete, typeahead.
- **Pass evidence:** request fires only after a short quiet period; stale responses discarded.
- **Fix intent:** debounce input, cancel previous request, keep last successful result visible.
- **Measures:** requests per typed character.

### P05 — Paginate API results
- **Symptom:** endpoints returning thousands of rows, long JSON parse, memory spikes.
- **Scan for:** list endpoints without `limit`/`offset` or cursor, full-table fetch on client, unbounded exports.
- **Where:** list controllers, query builders, client list views.
- **Pass evidence:** cursor/offset pagination with capped page size and stable ordering.
- **Fix intent:** paginate server-side, cap max page size, return total count separately.
- **Measures:** response size, time to first row.

### P06 — Serve static files through a CDN
- **Symptom:** assets served from origin with high latency, no edge caching, same origin for all users.
- **Scan for:** asset URLs pointing at app origin, no cache headers, no CDN/edge config, self-hosted large media.
- **Where:** asset URL config, build output, infra/CDN config.
- **Pass evidence:** static assets resolved from edge hostname with long immutable caching.
- **Fix intent:** CDN for static/media, hashed filenames, cache-control immutable.
- **Measures:** TTFB per asset, cache hit ratio.

### P07 — Move slow tasks to a background job queue
- **Symptom:** request hangs while sending email, resizing images, generating PDFs, calling slow APIs.
- **Scan for:** long synchronous work inside request handlers/web requests, no queue, no retry, no idempotency.
- **Where:** controllers, serverless handlers, email/report/image code.
- **Pass evidence:** request returns immediately with `202`/job ID; worker performs work with retries.
- **Fix intent:** enqueue job, return immediately, expose status, handle retries/dead-letter.
- **Measures:** request p95 latency.

### P08 — Fix N+1 queries
- **Symptom:** one query per row (e.g. 100 posts → 101 queries).
- **Scan for:** ORM calls inside loops/map over results, lazy-loaded relations in list serializers.
- **Where:** repositories, serializers, GraphQL resolvers, reporting code.
- **Pass evidence:** batched query (`WHERE id IN (...)`) or join; query count constant with row count.
- **Fix intent:** eager load/batch, dataloader for GraphQL, assert query count in tests.
- **Measures:** query count per request, DB time.

### P09 — Enable Brotli or Gzip compression
- **Symptom:** large text payloads uncompressed over the wire.
- **Scan for:** no compression middleware/config, compression only on some content types, compression disabled at edge.
- **Where:** server config, reverse proxy, CDN, framework middleware.
- **Pass evidence:** `Content-Encoding: br` (or gzip) on HTML/CSS/JS/JSON.
- **Fix intent:** enable Brotli with gzip fallback; never compress already-compressed images/fonts.
- **Measures:** transferred bytes.

### P10 — Cache frequently accessed data with Redis
- **Symptom:** repeated identical DB/API calls for hot data; DB load high for read-heavy endpoints.
- **Scan for:** no cache layer, cache without TTL/invalidation, caching per-user data without key namespacing.
- **Where:** data access layer, cache config, session/config stores.
- **Pass evidence:** hot reads served from cache with correct TTL and invalidation; key namespaced by tenant/user.
- **Fix intent:** cache read-heavy immutable/slow-changing data; define TTL + invalidation on writes.
- **Measures:** cache hit ratio, DB query rate.

### P11 — Remove unused dependencies
- **Symptom:** large bundle/startup time from unused libraries; duplicate or legacy packages.
- **Scan for:** same analysis as S30 — declared but unimported packages, legacy polyfills, unused icon sets/SDKs.
- **Where:** manifests, import graph, bundle analyzer output.
- **Pass evidence:** bundle shrinks or stays clean; build/tests pass after removal.
- **Fix intent:** delete unused deps, verify with analyzer and tests. Record once as a shared issue with S30.
- **Measures:** bundle bytes, install/startup time.

### P12 — Set timeouts for external API calls
- **Symptom:** request hangs forever when a third party is slow; threads/workers exhausted.
- **Scan for:** fetch/HTTP client calls without timeout, no retry budget, no circuit breaker.
- **Where:** service clients, webhook callers, payment/shipping integrations.
- **Pass evidence:** every outbound call has connect+read timeout and bounded retry; failure is graceful.
- **Fix intent:** enforce timeouts, exponential backoff with jitter, circuit breaker, fallback response.
- **Measures:** p99 latency under third-party failure.

### P13 — Stream AI responses token by token
- **Symptom:** user waits for the entire generated answer before anything appears.
- **Scan for:** buffering full LLM output before sending to client, no SSE/streaming route.
- **Where:** AI handlers, proxy routes, client readers.
- **Pass evidence:** first token rendered quickly; progressive text updates.
- **Fix intent:** use server-sent events / streaming client; render tokens as they arrive.
- **Measures:** time to first token.

### P14 — Update the UI before the server responds
- **Symptom:** button click feels dead until the network round trip finishes.
- **Scan for:** no optimistic state, disabled controls while waiting with no feedback, no rollback path.
- **Where:** mutation handlers, state stores, forms.
- **Pass evidence:** local state updates instantly, shows pending affordance, rolls back on failure.
- **Fix intent:** optimistic update with `60%` opacity pending state, rollback on error, success confirmed by server.
- **Measures:** perceived latency, interaction latency (INP).

### P15 — Lazy-load images below the screen
- **Symptom:** all images load at startup, including far below the fold.
- **Scan for:** `<img>` without `loading="lazy"`, no intersection observer, eager loading of long galleries.
- **Where:** templates, components, mobile list adapters.
- **Pass evidence:** offscreen images load only when near viewport; dimensions reserved to avoid shift.
- **Fix intent:** native lazy loading with explicit width/height; prefetch only the next screen.
- **Measures:** initial image bytes, LCP.

---

## B. Network, rendering & delivery

### P16 — Run independent requests in parallel
- **Symptom:** sequential waterfall of calls that do not depend on each other.
- **Scan for:** `await` in a loop for independent fetches, chained calls with no data dependency.
- **Where:** data loaders, route resolvers, aggregators.
- **Pass evidence:** independent requests start together (`Promise.all`/parallel fan-out).
- **Fix intent:** parallelize independent calls; keep dependent ones sequential.
- **Measures:** total load time, waterfall depth.

### P17 — Add database indexes for common queries
- **Symptom:** full table scans on filters/sorts; slow list pages.
- **Scan for:** filters on unindexed columns, no composite index for common filter+sort pairs, `EXPLAIN` showing `SEQ SCAN`.
- **Where:** migrations, schema, query patterns.
- **Pass evidence:** `EXPLAIN` uses index for top queries; direct lookup instead of scanning every row.
- **Fix intent:** add indexes for common where/order columns, avoid over-indexing writes, verify with EXPLAIN.
- **Measures:** query p95, rows scanned.

### P18 — Trace slow backend requests with OpenTelemetry
- **Symptom:** no visibility into which span is slow; guessing during optimization.
- **Scan for:** no tracing instrumentation, no span around DB/API/render, no correlation ID.
- **Where:** server bootstrap, middleware, service clients.
- **Pass evidence:** traces show spans (auth, DB query, third-party API, render) with durations; slowest span identified.
- **Fix intent:** instrument requests and downstream calls; sample and export to a collector; use trace IDs in logs.
- **Measures:** p50/p95/p99 per span.

### P19 — Place servers close to the database
- **Symptom:** cross-region DB calls dominate latency.
- **Scan for:** app and DB in different regions, multi-hop DB access, no read replica locality.
- **Where:** infra/IaC, DB config, deployment regions.
- **Pass evidence:** app tier and primary DB co-located; read replicas near heavy readers.
- **Fix intent:** co-locate or add regional replicas; measure round-trip.
- **Measures:** DB round-trip time.

### P20 — Render pages on the server or at build time
- **Symptom:** blank HTML until JS hydrates; slow first contentful paint; poor SEO.
- **Scan for:** client-only rendering for content pages, no SSR/SSG, large hydration bundle.
- **Where:** routing/rendering strategy, build config, framework mode.
- **Pass evidence:** content present in initial HTML (SSR or static), interactive hydration afterwards.
- **Fix intent:** SSR/SSG for content routes, island/partial hydration where possible.
- **Measures:** FCP, TTFB, LCP.

### P21 — Load third-party scripts after the page
- **Symptom:** chat widget/analytics/ads block rendering.
- **Scan for:** synchronous `<script>` in `<head>`, no `async`/`defer`, no consent-gating, third-party in critical path.
- **Where:** HTML shell, layout templates, tag manager.
- **Pass evidence:** third-party scripts load after page-ready with `async`/`defer`; page renders without them.
- **Fix intent:** defer/async, lazy-load on interaction/idle, sandbox where possible.
- **Measures:** blocking time, LCP.

### P22 — Split JavaScript by page
- **Symptom:** one giant bundle downloaded on every route.
- **Scan for:** no route-level code splitting, all pages in one chunk, dynamic imports absent.
- **Where:** bundler config, router, build output.
- **Pass evidence:** per-route chunks; initial bundle contains only shared shell.
- **Fix intent:** route-based code splitting, tree-shaking, prefetch next likely route.
- **Measures:** initial JS bytes.

### P23 — Virtualize long lists
- **Symptom:** thousands of DOM rows rendered; scroll jank; memory growth.
- **Scan for:** `.map()` over entire dataset into DOM, no windowing, mobile adapters rendering all items.
- **Where:** list/table components, mobile RecyclerView/FlatList equivalents.
- **Pass evidence:** only visible rows (+ small overscan) in DOM.
- **Fix intent:** windowing/virtualized list with fixed or measured row height; preserve scroll position.
- **Measures:** DOM node count, scroll frame rate.

### P24 — Select only the columns you need
- **Symptom:** `SELECT *` transferring large blobs/JSON; slow serialization.
- **Scan for:** `SELECT *`, ORM returning full entities, GraphQL over-fetching, large columns in list views.
- **Where:** queries, DTOs, resolvers.
- **Pass evidence:** explicit column lists; list endpoints return summary projections.
- **Fix intent:** select specific columns; separate detail from list projections.
- **Measures:** row bytes, query time.

### P25 — Use database connection pooling
- **Symptom:** new connection per request; connection storms; DB max-connections errors.
- **Scan for:** connect per request/handler, no pool config, pool size unbounded, no idle timeout.
- **Where:** DB client setup, serverless adapters, mobile local DB helpers.
- **Pass evidence:** bounded pool (e.g. 4–20 connections) reused; health checks configured.
- **Fix intent:** configure pool size vs DB limit, reuse connections, add idle/timeout settings.
- **Measures:** connection count, connection-acquire latency.

### P26 — Prevent unnecessary re-renders
- **Symptom:** entire tree re-renders for a single badge/state change.
- **Scan for:** unstable object/function props, global state causing all consumers to update, no memoization, inline callbacks in large lists.
- **Where:** component tree, state stores, hooks.
- **Pass evidence:** only affected component updates on state change (profiler shows isolated commit).
- **Fix intent:** memoize components/selectors, stable keys, narrow subscriptions, avoid new object identities in render.
- **Measures:** render count, INP.

### P27 — Enable browser caching for static files
- **Symptom:** unchanged CSS/JS/logo re-downloaded on every visit.
- **Scan for:** no `Cache-Control`, no ETag/Last-Modified, hashed filenames absent, cache applied to HTML/API.
- **Where:** server/CDN config, build output.
- **Pass evidence:** hashed immutable assets cached long; HTML revalidated; API not cached publicly.
- **Fix intent:** `Cache-Control: public, max-age=31536000, immutable` for hashed assets; short/no cache for HTML.
- **Measures:** repeat-visit bytes, cache hit ratio.

### P28 — Load-balance traffic across multiple app instances
- **Symptom:** single instance overload; downtime on deploy; no health checks.
- **Scan for:** one instance behind no balancer, sticky sessions required, no health endpoint, no autoscaling.
- **Where:** infra/IaC, deployment config, session store.
- **Pass evidence:** balancer distributes to healthy instances only; sessions externalized; zero-downtime deploy.
- **Fix intent:** add load balancer with health checks, externalize sessions/state, enable rolling deploys.
- **Measures:** p95 under load, error rate during deploy.

### P29 — Self-host fonts and limit font weights
- **Symptom:** third-party font request blocks text, many weights downloaded, FOUT/FOIT.
- **Scan for:** external font CDN link, all weights loaded, no `font-display`, unused subsets.
- **Where:** HTML head, CSS, mobile font assets.
- **Pass evidence:** fonts served from own origin/edge, `font-display: swap`, only used weights/subsets, WOFF2.
- **Fix intent:** self-host WOFF2 subsets, cap weights (e.g. 400/600), preload primary font.
- **Measures:** font bytes, FCP.

---

## C. Measurement & testing

### P30 — Track real user speed with a performance monitoring tool
- **Symptom:** no data on real devices/networks; optimization based on guesses.
- **Scan for:** no RUM/analytics, no Core Web Vitals collection, no performance budget in CI.
- **Where:** telemetry config, frontend bootstrap, CI config.
- **Pass evidence:** RUM captures LCP/INP/CLS by route/device/region; budgets alert on regression.
- **Fix intent:** instrument real-user metrics, dashboard by route, set budgets.
- **Measures:** LCP, INP, CLS distributions.

### P31 — Test on slow phones and networks
- **Symptom:** app works on developer hardware but not on real devices.
- **Scan for:** no CPU throttling tests, no network throttling (Slow 3G), no low-end device matrix, no offline state.
- **Where:** test setup, CI device matrix, QA plan.
- **Pass evidence:** explicit test run with CPU slowdown + Slow 3G; graceful loading/error states verified.
- **Fix intent:** add throttled test profile and low-end device to the matrix; fix what breaks there.
- **Measures:** time to interactive under Slow 3G + 4× CPU slowdown.

---

## Coverage matrix (fill during the scan)

| Domain | Checks | Status | Evidence |
|---|---|---|---|
| Loading & perceived speed | P01–P15 | | |
| Network, rendering & delivery | P16–P29 | | |
| Measurement & testing | P30–P31 | | |
