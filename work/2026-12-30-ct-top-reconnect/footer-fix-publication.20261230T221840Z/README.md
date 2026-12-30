# Final-head feature publication and bounded CI handoff

## Scope and release

Lead accepted final runtime packet `footer-fix-final-runtime-receipts.20261230T221146Z` (34-file manifest SHA256 `de8c526fdb74f743e7f5ecf7b7eccd86fa687abe1ea8174d3c887bc7febe8ce6`) and separately released the exclusive application Git/publication window in team event184. This packet records that publication and a bounded read-only public API sample. Event188 limited further work to closing this packet, with remote runs unchanged pending decision. No credentials were pursued.

All paths below are relative to this packet unless explicitly stated. Times and statuses are historical samples, not ongoing monitoring.

## Exact publication: PASS

- Fixed base and unchanged remote staging: `18f5906b53e9fd0db0b08e2e8daf6140ff592972`.
- Freshly fetched and independently SSH-sampled feature predecessor: `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`.
- Sole published head: `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`.
- Head tree: `f5f03155e29619c6cb349811fe3f68398cde2e12`.
- Sole target: `refs/heads/2026-12-30-ct-top-reconnect` on origin, `git@github.com:vpsfreecz/vpsadminos.git`.

`git fetch --no-tags` updated only the two origin-tracking refs used for guards. `remote-before.txt` independently confirmed the exact predecessor/base. Clean local HEAD and both fetched/fresh remote values were checked immediately before the push. Hooks remained enabled; normal Git push was used inside `nix develop`, without `--no-verify` or hook-disable variables.

The exact executed push is preserved in `push-command.txt`:

```sh
git push \
  --force-with-lease=refs/heads/2026-12-30-ct-top-reconnect:1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6 \
  origin \
  ee309daa82ec4e3a3a783c562c4ebb1582a0d778:refs/heads/2026-12-30-ct-top-reconnect
```

`push.status` and `publication.status` are both zero. `push.stderr` records the successful `1007a7dfd...ee309daa8` update. The independent postpush SSH sample in `remote-after.txt` proves feature=head and staging=base. `local-before.txt` equals `local-after.txt`, including tree; both status files are empty. `guards.log` records both guard sets. Start/finish timestamps and fetch output are preserved.

The development shell provisioned its hook environment (three small shell/source derivations and the existing bundle), recorded in `environment.*`; it did not run product tests. No source, launcher, workflow, tracking document, or source commit was changed in this publication window. No automatic rebase, merge, deployment, cleanup, second push, dispatch, rerun, or cancellation was performed.

## Source/history and verification provenance

The published head is the already reviewed, clean, two-commit head over the frozen base:

1. `1f6b41a6e66dff07a1723ac282d569858aaee6b0`: reconnect behavior and its caused fixture.
2. `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`: separately attributed pre-existing compact-footer fix.

The published feature predecessor `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6` is historical development publication, not this head's parent/base. The earlier coherent-history/refactor provenance remains in `../footer-fix-review-packet.md` and the accepted runtime packet's `source-history.log`; no further history rewrite occurred here. This packet supersedes only their then-pending publication/remote-status statements.

Accepted local proof is reused, not rerun: specs315/0, 37-file lint/nixfmt/hooks, final independent zero-finding review, and final-head whole `osctld/restart` parent8/8 (571.84s, interactive51.91s, JSON25.24s), including real installed-client/140x24/same-PID/abrupt-recovery evidence. The final runtime packet documents original regular-file receipts, exact installed source/helper/client closure, successful terminal service/cgroup absence, 44 receipt assertions, and all34 checksums. No required local coverage gap remains. Optional finite namespace coverage is unrun; this is not full-suite success. Raw guest PTY files were not separately exported, as already documented; the existing host machine-shell receipts preserve accepted frames/results and the original guest disk remains untouched.

No new migration, protocol/schema, generated metadata, kernel, pin, daemon, or general-client changes were introduced by publication. Earlier upstream packaging provenance is unchanged.

## Bounded current CI and required-context sample

The requested `gh run list` and two `gh api` reads exited4 before making authenticated requests: this environment has no configured GitHub API credentials. Their `*.status`, `*.stderr`, and empty outputs are retained. No login/token lookup was attempted.

A normal unauthenticated **GET-only public REST** fallback succeeded. Every `public-*.request` records the exact endpoint; `*.headers`, `*.http-status`, `*.status`, and raw `*.json` preserve the response. All seven public reads returned HTTP200/curl0. They covered exact-head push runs, feature branch/rules, staging branch/rules, the selected CI job list, and exact-head check runs. Query start/finish timestamps are retained. No API pagination was needed (three runs/checks, one selected CI job, empty rule lists).

Observed exact-head push runs, all for `ee309daa82ec4e3a3a783c562c4ebb1582a0d778` and branch `2026-12-30-ct-top-reconnect`:

| Workflow/run | Initial action-run sample | Later check/job sample |
| --- | --- | --- |
| CI (ci), `52851693556` | in_progress, no conclusion | Build OS and populate binary cache, job `163610666357`, in_progress |
| RSpec, `52851693587` | in_progress, no conclusion | RSpec check `163610666547`, completed/success |
| RuboCop, `52851693559` | completed/success | rubocop check `163610666056`, completed/success |

RSpec's success was captured within the current read-only sample (`public-exact-head-check-runs.json`), without waiting for the whole suite or refreshing runs afterward. Its initial workflow-level in_progress value is preserved truthfully; no later workflow-level conclusion was sampled. API response URLs are preserved in raw receipts for run navigation.

Exact whole-CI identity for lead/runtime read-only observation (from the existing run-list response, not a new query): workflow ID `162100852`, path `.github/workflows/ci.yml`, run ID `52851693556`, runAttempt `1`, run number `1618`, event `push`, branch `2026-12-30-ct-top-reconnect`, headSHA `ee309daa82ec4e3a3a783c562c4ebb1582a0d778`. The same identity is preserved structurally in `ci-selection.json`.

The selected CI job was on self-hosted `gh-runner3.int.vpsadminos.org`, at the NixOS guest compatibility/generated-flakes step when sampled. It includes broader OS/cache checks; it is not a standalone restart job. No whole-CI completion or success is claimed.

Both branch responses independently matched the frozen head/base and reported:

- `protected: false`, `protection.enabled: false`;
- required status-check enforcement `off`, `contexts: []`, `checks: []`;
- applied branch rules `[]` for feature **and staging**.

These are observed current public API results, not a guarantee about future branch-policy changes or private requirements. No required head context was exposed by the current branch-policy sample.

## Selection decision and execution limit

Retain the hosted RSpec/RuboCop successes. Following the architect's already accepted workflow analysis, the self-hosted CI workflow first builds/populates cache and then prebuilds/runs the full stable ci tag; it has no separate `osctld/restart` job. The unchanged final-head parent8/8 already covers the relevant restart/PTY/JSON behavior; unrelated ci.nix livepatch/registry-mirror readiness adds no relevant ct-top coverage. The observed policy sample exposes no required context, and no changed input or package-specific shared-build need has been established.

The returned recommendation was to select only exact-head feature-push CI run `52851693556` for cancellation, retaining RSpec/RuboCop. **Lead decision, team event190 (2026-12-30T22:24:10Z): accept exact-head hosted RSpec/RuboCop successes; the whole self-hosted CI is not a remaining feature-readiness requirement given no required contexts and the exact local8/8 coverage. Prefer cancellation only of CI52851693556 as redundant, but configured authenticated mutation access is unavailable, so leave it unchanged and record this limitation.** This is not a claim that the full suite passed, nor permission to cancel any other run. Remote runs remain untouched.

`gh` authentication is unavailable here: actual cancellation would require an authorized authenticated executor. The lead explicitly prohibited credential hunting or unsupported cancellation. No credentials will be pursued and no unauthenticated mutation will be attempted. Do not dispatch/rerun/restart tests or wait for the full CI workflow merely to close this package.

## Integrity, handoff and remaining dependency

`checks.json` contains assertions over the preserved publication/API receipts, not newly executed product tests. `files.sha256` covers every other file in this directory; its own digest is reported to the lead after verification.

Application Git/publication work is complete; exact local/remote head, predecessor, base, lease result and limitations are recorded above. The exclusive application Git window closes on the final report to the lead. Source scope and all accepted verification remain unchanged. Remaining dependency is lead final-packet acceptance/handoff; CI selection is decided, and any later observation/cancellation belongs to the lead/runtime and is not a feature-readiness blocker. Lead retains state/plan/portal ownership.
