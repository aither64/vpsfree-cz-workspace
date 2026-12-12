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

## December 12 deployment baseline

| Repository | Remote master | Published head |
| --- | --- | --- |
| codex-web | 31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5 | 662375a61c6dd1618a90571ee9f4a79db5c3aa93 |
| dev-workspace | 978489a13a98f7d506e5288627c6f59f786283f9 | 58687493e554758e21867c7a837d12e69f809f58 |
| workspace | 91c6c940470a5f9368ab39cf909013f883f79e5f | 0631cc82e8978b715e6944991c5560aac3ad6939 |
| vpsfree-cz-configuration | 7883deb39574db7a33a8189cb788ce3e7e81f724 | 5814e6b382f5e34845ce7add04d7118b9a26c493 |

Each consumer has one final composed pin. The runtime keeps four logical
commits. The predecessor contributed frozen automaticGoals receipt validation
and a proof of owned forced native shutdown. The range-diff removes two lines
that duplicate the upstream boolean validation. Other runtime patches match.
No changes to migration choices or external interfaces since the earlier
accepted review. The previous native, browser and CI checks cover those
unchanged behaviors at their recorded heads. Final-head Go worker, automatic
goals, maintenance exit/admission tests and six Ruby cases (305 assertions)
passed. The two-lock deployment contract passed.

The retained independent reviewer verified all four final ranges on December
12. It accepted the receipt validator, target capability checks, forced-stop
proof and original source ownership. It found no blocking, important or new
advisory findings, no migrations and no obsolete commits or repeated pin
updates. Its own quick checks included seven Ruby cases and 320 assertions.
The previous advisory about inspection-only evidence for save-failure ordering
still applies.

## Source roster reader discovered at activation

The predecessor writes retained team conversation locks with a valid slug and a
lowercase SHA-256 digest. Its package transition reader rejects those filenames.
The release system activated and passed both confctl health checks, and the
DeepSeek strict-config probe succeeded. The application switch exited before
creating maintenance. No native cutover or roster changes occurred.

Compare the same four remote bases above to the following published heads.
The runtime adds one lock-name parser correction on 58687493, retaining all
strict owner, file type, mode and length checks. The regression obtains the
actual writer lock, holds it through inventory and verifies preservation.
Malformed slugs, missing extension or invalid digests remain rejected. The
three focused scanner cases pass. The corrected reader accepted the actual
live state (schema 3, 236 retained sessions). No new migration or public API.

| Repository | Corrected feature head |
| --- | --- |
| codex-web | 662375a61c6dd1618a90571ee9f4a79db5c3aa93 |
| dev-workspace | 74aeec7311fc6829e64ac2f2bfe549753e8a3e82 |
| workspace | 49ee2596cba73f36ab7be965f950431cdacfe242 |
| vpsfree-cz-configuration | 7882fa15950488e11cb9d72d9b6c3528fd4ed331 |

The previous exact system configuration is retained in refs/daybreak-deployment
and its built system is rooted. Each consumer still has a single final pin.
The separate source-side recovery retains the previous Codex and host workflow,
and changes only that source's read-only roster scan for this deployment. The
source later revalidates the target inside its own maintenance worker, so
using a corrected target alone cannot repair both phases. Source and target
already agree on retained schema 3. No lock files may be removed.

For the selected 0.174 source, the temporary, private systemd bind mounts
the original Ruby host with a seven-line conditional inside its read-only
run_pi_team_preflight method. The conditional requires the exact selected
package, only the registered workspace, explicit initiative and claim UUID.
It selects the scanner rebuilt from the 978489a1 source with only the same
Go lock grammar diff. All other calls and source/target checks stay with the
original package. Compare the installed source libexec/.workspace-host-wrapped
to gcroots/source-reader-host. The source reader (gcroots/source-preflight)
also returned schema 3 and 236 retained sessions. The executable and original
host are both immutable, and a private systemd mount verification passed.

The ordinary launcher receives the bind and an owned drop-in for the standard
workspace-maintenance@ worker receives the same bind during this reservation.
The runtime has one registered workspace, the original operation is terminal
and the machine is exclusively held. The unchanged maintenance worker restores
the prepared exact claim environment before revalidation. The temporary
drop-in is removed and the user manager reloaded after the operation is
terminal. The global source store and the running portal stay untouched by
the bind. Preserve original journals and stop on unrelated refusal.

The final configuration head is b6f0f6d1316b21b84a568b8e0c1224caaeac4576.
Its complete tree is identical to 7882fa15. Its immediate parent is the
operator-approved, currently running NixOS configuration 5814e6b3. The
confctl rollback generation and its embedded configuration-info.json require
that exact deployed revision; the operator can still boot it. Preserve its
ancestry on the public default for release and recovery. No intermediate
portal application pin was ever selected, so the workspace has one pin.
The fresh-plan build guard issue identified in review was corrected and
checked before starting either build.

The private systemd bind namespace could not read the running source native
process executable. An independent host-only probe with the bind received
EACCES on /proc/PID/exe, and an ordinary user unit read the exact native
path. Maintenance prepare exited before admitting any operation or pausing
the source, and its proposed UUID has no journal. The private bind and owned
drop-in were removed. The corrected system is active and both health checks
passed. Keep the original application selected until its normal switch.

Use checks/selected-reader-entry.rb through the exact immutable RUBYOPT
require path in the launcher and the transient maintenance worker drop-in.
The launcher remains a standard user unit with its normal process visibility.
The loader executes the same reviewed immutable Ruby host at its original
filename only for its public prepare, switch or maintenance-worker entry.
The original host ends by exiting with its normal return code. The source,
workspace, and claim checks at the reader call, all other validations,
operation ownership, and all service process checks are preserved. Other
programs and other generations load their own entry normally. The user
manager and worker had no inherited Ruby options. Inspect the rooted loader,
checks/reader-entry-binding.sh and checks/source-entry-switch.sh. Remove the
owned drop-in on terminal settlement and confirm no effect on future units.

The reviewer accepted the final configuration history, the corrected build
guard and the source loader. The public prepare command completed on the
expected package pair, with the original host process namespace. Both native
protocol checks passed. Operation 9ea8c5e0-664c-4cf3-b509-ad49c2ad0b03
completed with both continuations accepted, and the temporary worker override
was removed. All public defaults were verified at the deployed heads.
