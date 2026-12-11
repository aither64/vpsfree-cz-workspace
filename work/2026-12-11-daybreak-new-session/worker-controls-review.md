# Existing-worker Daybreak settings and combined goals candidate

The operator requested worker badges and enable-all/disable-all controls for
existing sessions. The lead and all current, non-removed team members are in
scope. Unavailable workers are reported by address. No session-wide default
is persisted and per-worker settings remain independently editable. The
worker's existing settings endpoint owns mutation and idle/program checks.
The provider view projects the already-read native choice. The normal Team
refresh adds no reads on provider-configured hosts. The selected conversation
uses its thread payload, and writes update display from confirmed results.

Worktrees are in worktrees/2026-12-11-daybreak-new-session. Compare the
following exact bases to heads with git log and git diff.

| Project | Published goals base | Combined head |
| --- | --- | --- |
| codex-web | 31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5 | 781cc9248aaaaad165d522cd9390e6701aa2a4da |
| dev-workspace | 5b17a7edba2e745f0f23ef078722dbe63392038c | 390806c65c876daac7d874ecc581748317495cb6 |
| workspace | 794ded7a82273db62c6b1e680a72cf23b84f6567 | e5099f8a26fa7dfbf1b367c03815f12afc5e10ea |
| vpsfree-cz-configuration | d66c4e1b3bdf50968ee8f3cb5bb5fb9018dd8f63 | b3899dcb531578de56f4adddbe81a9c0bf5cf34c |

The prior review in review-packet.md covers new-session Daybreak on the
previous default. The runtime series on the published goals base is 581e2393
(package and single final codex-web pin), 80765c8c (one-worker settings),
ef2f45d9 (creation) and 390806c6 (badges and bulk controls). The codex-web
series is f1a00b5 (0.175 compatibility and manual Daybreak) and 781cc92
(optional projection). Each downstream has one pin commit. The user authorized
deployment after the goals session finishes, followed by default integration
and release. The other session is still active and may revise its baselines.

The combined browser writes Daybreak draft format 7. Both schema 6 choices
from the independent branches keep their original IDs and frozen bytes.
Goals-only drafts keep format 6, Pi keeps 4/5. No database or bulk state
migration. Operator instructions are in docs/codex-providers.md in dev-workspace.
docs/session-preparations.md describes the read and rollback contract.
The local host operator is trusted. The remote browser is untrusted.

Go worker-provider HTTP, Codex goal/Daybreak and team admission tests passed;
native request corpus coverage and codex-web CI 48883510088 passed. Both
Playwright browser suites (new session and team settings) passed against the
combined source. The draft suite passed all 43 cases with enable/disable goal
preferences, Daybreak, exact replay and backward compatibility. Ruby focused
checks passed (8/85 and 17/220) and the final two-pin deployment contract
passed. Check every applicable lane, including API projection, roster identity,
races, partial writes, missing/disabled state, all preexisting manual and
creation paths, draft compatibility and combined goals behavior.

## Revised combined candidate

This revision supersedes the first table. Review the four full ranges and
the previous findings, including the rebased goals integration. All four
feature heads are published. Each consumer has a single owned runtime pin.

| Project | Goals base | Feature head |
| --- | --- | --- |
| codex-web | 31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5 | 60d9cbfdbdfe3140ae90675e77003007c3f2889b |
| dev-workspace | 265bc6c3cad6dbd525868eab7cc136d11848b1e4 | bb42ac210a109e3bb8629804144701082c694db1 |
| workspace | 31221e211572f04be27cec85037c1c9f183d3cc5 | a0db88fcab6944e0b42edeae9860f32eb2960249 |
| vpsfree-cz-configuration | f2a6f3731583c63c12b340fb06595f046ebf1394 | 5480881ef54ac65809676dd9ee0fa1bbe936c2c1 |

The first worker-controls review blocked stale cached modules and stale
worker identity, and flagged writes for implicitly off workers. The Team
action now snapshots session and original roster thread identification,
uses conditional reads and writes, and compares under existing Codex
admission. Worker routes still resolve independently against trusted state.
Busy and unsupported native refusals have distinct public HTTP errors.
Confirmed conversation state drives the badge and queue actions with the
same settings generation. Tests cover a reused address and recreated slug
through the HTTP handler, successful writes before and after replacement
and a mixed browser roster with an absent preference. The goal native
fixtures now target 0.175.0. No migrations. Long native checks follow review.

Corrected cache version and adjacent goals markup assumptions found by
superseded runtime CI 48884791399. The three previously failing tests now
pass. Worker condition, idle, access availability and HTTP settings tests
pass. Playwright covered team changes and new-session settings in 61.7s;
43 draft cases passed. codex-web CI 48887589417 and deployment contract pass.
Final runtime CI 48888369124 is in progress. No deployment or default merges.

## Settings write admission and final compatibility revisions

The second review accepted the three preceding corrections and found that
a refused settings change could invalidate managed retry state. Native
preflight and idle/model checks now execute under the same settings/queue
locks as the write. A synchronous callback saves retry invalidation under
the outer transaction immediately before that write. If persistence fails,
the native write cannot proceed. Definitive pre-write refusals preserve
the prior epoch and binding. A failed native write retains invalidation.
The managed wrapper regression exercises busy, unsupported and uncertain
write outcomes. Warm settings tests remain intact. CI 48888369124 exposed
three failures inherited from the earlier goals baseline. The goals author
published fixes to all three areas in bf576851. The complete goal policy,
product and budget native fixtures now target the exact 0.175.0 binary.

| Project | Goals base | Feature head |
| --- | --- | --- |
| codex-web | 31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5 | 662375a61c6dd1618a90571ee9f4a79db5c3aa93 |
| dev-workspace | bf57685144ce0df0493f4b367655b174f489bc07 | eec37eef8db5656af3a8f4d873e6e2942d8bbe71 |
| workspace | 2affd1f830177e317fe470afda87afd0b53a7364 | cac8082fb16025e86006366aa7f855fa6a47b4da |
| vpsfree-cz-configuration | 9e4fd1bf4e878ec2da90bc2959225ab8eacf1984 | e013280804b2ffe7001086257dadc611d7442ec8 |

All four ranges were published and captured. The deployment contract and
codex-web CI 48889811563 passed. Historical default-integration and
predecessor ordering conditions still apply.

The independent reviewer cleared all Blocking and Important findings for
these exact ranges. Its advisory notes that a save failure before the
native write was established by code inspection. The tests exercise busy
and unsupported refusals and unconfirmed native writes. Final runtime CI
48890302056 passed the two scheduled jobs. The three extended jobs were
skipped. Combined native first-turn, goals lifecycle and product checks
passed on the selected binary, as recorded in state.md.
