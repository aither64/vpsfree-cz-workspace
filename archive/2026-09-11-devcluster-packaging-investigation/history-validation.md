# History cleanup and final package validation

## Result

The six vpsAdminOS feature commits are consolidated into two, rebased onto
current staging and pushed with an explicit lease. Organization and workspace
pins are updated, committed and pushed. The final user-profile package is
deployed. Both providers passed bridge startup, live update, normal restart and
retained-data checks; both clusters are now stopped with all five images retained. The user authorized
merging on the passing shorter checks without waiting for full OS CI.
Kernel/NFS/livepatch repairs remain in the separate user-owned follow-up.

## Exact history equivalence

Original base: `3eaf7b7320754715b38fc629e7f0ce23d13402cd`.
Original head: `1b65662190532308e1d2135b7fb52cdd127a1385`.
Original final tree: `90ce5e9c72096049940ae774f50d6aaf3c42e3c7`.

Intermediate squashed head `0d85d8429` has exactly that tree ID and an empty
diff against the original head. The root-only API and fixture corrections are
represented by their final implementation, without intermediate revisions.

Rebased onto staging `1a6c9980cf6e8c7eb8c73f063788708f5c93d447`:

| Final commit | Content |
| --- | --- |
| `9ff85c8a3c2caa58ed8c65046747d869a13667ff` | Per-disk preservation, QEMU preparation, docs and final with-tank fixture |
| `15802517e2d92dda4ddc07ebac3d1d7ea087b430` | Test/debug/fresh lifecycle and state locking |

The old-base-to-old-head binary diff is byte-identical to the new-base-to-new-head
diff. Final-tree differences from the old head are only upstream's six-line
flake.lock update. No kernel, livepatch, NFS, assertion or provider logic changed.
The remote rewrite lease named the exact old head 1b6566219.

Organization head: `c4df3838de8b42083bd43e86bfdff7d45a7e952f`.
Workspace final head: `da639eb240d0e7bea874bf6aaf8aa575f67d73b7`.
Its pin commits were rebased from 1de69c67 onto shared master 941bf0ae before
integration; flake/config files and the resulting package are unchanged.
Targeted lock updates changed only the organization, OS and OS Nixpkgs nodes.
Generic runtime and its dependency nodes are unchanged. Published feature refs
match all three local heads and their remote default branches. Project
worktrees are clean; feature branches are retained.
vpsAdmin remains the unmodified validation input at `8d0ccafd5`.

## Review disposition

The earlier four-lane per-disk review, lock-lifetime remediation and narrow
fixture verification cover the identical implementation. The history rewrite,
upstream dependency rebase and generated consumer pins add no new design or
accepted boundary. The mandatory review skill's unaffected-lane rerun rules
therefore do not require another review of identical code. Existing reports and
this old-to-new mapping are retained. No implementation change was introduced
while performing this follow-up.

## Quick and packaging checks

| Check | Result |
| --- | --- |
| OSVM RSpec | 118 examples, 0 failures |
| Test-runner RSpec | 235 examples, 0 failures |
| Normal OS hooks | Nixfmt and RuboCop pass |
| QEMU disk lifecycle flake check | Pass |
| Organization runner contract | 3 tests, 9 assertions, pass |
| Full organization flake check | Pass |
| Packaged configuration smoke | All 8 configurations and both runner loads pass |
| Workspace deployment contract | 3 tests, 14 assertions, pass |
| Workspace flake check and package build | Pass |

The initial runner invocation used the wrong working directory and inherited
Nix's private TMPDIR, producing four path-expectation failures. The documented
repository-root invocation with `TMPDIR=/tmp` and an explicit spec load path
passed without code changes. No local kernel compilation was triggered.
Local-network smoke cases are evaluation only; every live cluster uses bridge.

## Deployed package and retained VMs

`workspace-host switch --source` returned 0 and stable dev-session resolves to
`/nix/store/aamx7bqmg406w3zrfnvpd60knhrgps4s-dev-workspace-0.2.0/bin/dev-session`.
Router, portal, Codex and tmux services are active. A credential-free portal HTTP
probe returns 401 at the authentication boundary. TLS verification was disabled
for that internal-issuer probe and is not claimed.

vpsAdmin first booted its known retained configuration through a temporary
wrapper scoped to this slug, single topology and bridge. The wrapper preserved
the installed package environment, provider checks and runtime shared generation
lock, overriding only config selection. Normal stable update then activated the
new closures, and normal stable stop/start booted the new configuration
`wkprmzmg9lz22q0hr35y1j6wmn27r78c` without an override.

After both update and restart, each NixOS guest passed active-toplevel equality
and `nix-store --check-validity` for every closure reference:

| Guest | Final closure prefix |
| --- | --- |
| services | `hgr7c6sl75xc6mjfdfpw5cfgkhawm11n` |
| DNS primary | `sdzfz2m67n43s7xvisannai52m97r8jp` |
| DNS secondary | `ki0qdz4c984iw6d97wqrpz6gf3a5qrz5` |

API VPS1 retains hostname `packaging-smoke`. Its host and container markers
match `2026-09-11-packaged-devclusters` after startup, update and restart.
API stop/start of VPS1 also passed, followed by another container marker check.
The preceding VM stop used the existing DNS timeout fallback; a repeated stop
confirmed the runner had exited before restart.

Standalone OS passed ordinary start, update and restart at closure
`wpspxy2wib658ajdnsh8azsq46rz2l4q`, with hostname `dev-os1-updated`, its tank
marker and container `packaging-smoke` marker intact. It is stopped with its
tank image retained.

Two premature standalone probes exposed its existing readiness contract:
provider start waits for the VM control channel, before SSH/networking and
osctld container metadata are ready. The initial probe reported `container not
found`; the restart probe reported `No route to host`. The final probe waited
up to 300 seconds for SSH and retained container metadata, then executed all
marker assertions once successfully. No data assertions were retried or
weakened. See the durable readiness note under notes/vpsadminos/.

The temporary bootstrap wrapper and old-config GC root were removed after the
new configuration passed normal restart and complete closure verification.
No retained disk was reset or deleted. No other session's cluster was touched.

## CI

Final organization CI 34686202032, OS RSpec 34686156376 and RuboCop 34686156220
pass. OS CI 34686156204 has passed build/cache and AMD/Intel livepatch jobs;
its full suite was still running at the final snapshot. The user explicitly
waived waiting for full CI as a merge gate. Default-branch runs 34688125397
(OS) and 34688141237 (organization) also continue; no current-head run was
cancelled. See history-ci-status.json.

## Kernel handoff

`nfs-livepatch-handoff.md` is the standalone artifact for the separate kernel
session. It replaces the insufficient conclusion that matching staging symptoms
closed the investigation. Kernel repairs are excluded by explicit user direction.

## Integration and cleanup

All integrations were fast-forwards and are pushed: OS to staging, organization
and workspace to master. OS and organization targets had not advanced. Workspace
master gained a tracking-only commit, which was preserved by rebasing the
feature before integration. The deployed package stayed byte-identical.

Temporary target-worktree checks pass. The fresh OS worktree initially refused
push because its Overcommit configuration needed a signature. The configuration
and custom hooks were verified unchanged, signed through the normal Nix shell,
and the normal push passed. No hook was bypassed.

Shared master integration staged nothing and preserved all pre-existing dirty
file contents and index state. Temporary integration worktrees were removed with
non-force git worktree remove. Both stable cluster statuses report stopped and
bridge, all five original image sizes are unchanged, and readiness/PID metadata
is absent. See retained-images.json. Local bootstrap and validation scratch
files were removed; retained cluster data and the open session remain.

## CI addendum observed during resource cleanup

[Run 34686156204](https://github.com/vpsfreecz/vpsadminos/actions/runs/34686156204)
at integrated head 15802517e completed with 77/80 tests successful. Downloaded
artifact 10295904850 (`os-test-logs-34686156204`) confirms:

- The identity fixture still fails reading the absent livepatch-monitor.json.
- NFS still fails its hard-mount assertion and reproduces the exact teardown
  crash: 6.12.109, rpc_cancel_tasks+0x4f/0xb0, address 0x28, R15=-8, called by
  shutdown_store+0x103/0x1b0. This reinforces the separate kernel handoff.
- The additional `kernel/vpsadminos#memory-view-cgroups-v2` failure occurred
  installing Python before memory assertions: Alpine APKINDEX DNS failure,
  then xz-libs-5.8.3-r0 HTTP 404. It is a package-fetch/setup failure, not
  evidence of a failed kernel memory assertion. No blind rerun was performed.

All six driver tests, including disk preservation and both OS drivers, report
expected_success. Curated exact excerpts are in cleanup-ci-evidence.txt beside
this handoff. The full download was removed after curation. Default-branch CI
continues independently; the user explicitly waived waiting for full CI.

## User-requested resource cleanup

The two stopped test clusters were reset through their installed stable
providers, removing this initiative's five disposable images and socket/state
directories. Four clean worktrees were removed through dev-session after
fetching each default branch and proving the exact local head is already an
ancestor. Local/remote feature branches and portal repository head metadata
remain. Shared provider credentials and other sessions were untouched.
Tracking and the standalone handoff remain under work/; no archive or delete
lifecycle operation was requested or performed.
