# Verification of refreshed runtime composition

Sources and exact base/head inventories: refreshed-heads.json. Runtime
053c0ad2aeba92e94643c4e72de00096d21b8c41 preserves the supported deployed Codex
0.163.0 runtime. Consumer heads: configuration 4551621af6d41b6e9338d823c1e5b2f6a1b4e6ff,
workspace 6de013ab3527d60ce9e92c1cd7645d48c16bdcf7.

Independent supplementary review passed with no findings in all four lanes.
Reviewer native thread 01a14580-69d7-74e3-8a8a-a2bc63d6f7d4, gpt-6-astra/xhigh,
read-only. Both portal patches remain equivalent to the original reviewed fixes.
The reviewer inspected complete target-relative history, the supported upstream
baseline, single final own pin per consumer, lock identity and no migrations.
See refreshed-review.md and runtime-refresh-range-diff.txt.

Focused Go request-preference/rejection/template checks passed on the refreshed
runtime under its Nix environment with the documented absent provider catalog.
See refreshed-quick-checks-isolated.log/status. The initial invocation omitted
that environment and failed provider fixture setup; its evidence is preserved.
The matching workspace/configuration deployment contract passed at 053c0ad2.

GitHub Actions run 38930353396 passed at the exact refreshed runtime head:
https://github.com/aither64/dev-workspace/actions/runs/38930353396

Refreshed local package, exact-host and focused recovery-browser checks passed.
The composed package build passed under native watcher
01a14587-7ec4-7251-91b5-3d7803891b4d; the exact host build completed under the next
fresh watcher with confctl's standard GC-root output directory available.
Browser-only acceptance passed under its fresh Luna/low watcher in 25 seconds.
See refreshed-package-build.log/status, refreshed-aitherdev-build.log/status,
refreshed-creation-browser.log/status and browser-only-watch-result.md.
All result statuses are 0 at the exact reviewed source heads.

Environment setup refusals were diagnosed before retries and are preserved:
shared Nix cache read-only under the native sandbox; confctl GC-root path not
available to that sandbox; older unrooted Playwright store path unavailable.
The corrections were session-local XDG_CACHE_HOME, adding only confctl's standard
GC-root output directory, and rebuilding/rooting tools from the pinned Nix input.
Only the remaining affected phases were rerun. No project source changed. The first native watcher stopped before building because its sandbox
could not write the shared Nix fetcher-cache SQLite database; preserve the
*-cache-refusal.log/status evidence. A fresh Luna/low utility runs the same
verification with session-local XDG_CACHE_HOME. No application/test assertion
failed in that setup attempt. Sources remain unchanged after independent review.

Earlier successful build/browser evidence is recorded in verification.md at its
original exact revisions; it does not alone establish this refreshed composition.
The broad browser fixture's existing empty-model expectation remains outside the
fix scope. Focused acceptance uses the shipped assets and actual pinned provider
and exercises notification serialization, stale/lost-response recovery, copy
success/failure, accessible feedback, spacing and overflow at 1280px/375px, and
separate-request isolation. Live acceptance will use malformed request IDs to
exercise field validation without creating an extra Codex session.
