# Implementation review packet

Clean current source is `9eee57542aa7d916ecbc6101935bbc6b3a4821b5` on
upstream `9b913695`. Unlock continuation25183 completed terminal0/all cells
settled, both mandatory hook passes and exact checked guard/config proofs pass.
Narrow affected four-lane review is accepted without findings; exact new head
is published with fresh remote proof below.
Two commits retain coverage with its fixture/unlock prerequisite, then diagnostics.
Earlier baseline review/publication remains scoped to138. Publication
of initial head `52162b26b` and refreshed head `13863c87` is verified. All previous
native effects are quiescent. At138, focused cloud-config and independent key,
script and cloud-script passed. Shared aggregate passed both cloud formats,
then failed in plain-script suite bootstrap on a repeated signing-key unlock;
its script examples did not begin. Preserved reinstall/key invocation was unrun.
The released local idempotent-bootstrap correction is committed/quick-checked.
Its first finalizer's ambient hook refusal is reconciled; the declared-only
continuation verified existing trust and completed with source/index clean9eee.
No new-head VM check is
released. No full runtime success, production fix/deployment
or default integration is claimed. NixOS is deferred.

## Source and ownership

- Owner: implementer0, sole vpsadmin edit/index/commit window.
- Canonical remote: `git@github.com:vpsfreecz/vpsadmin.git`, target `master`.
- Branch: `2026-11-30-vps-deployment-test-split`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`.
- Fresh fetched base: `31586a347d3d99ef75c0fc980b5a8633058f80c1`.
- Initial reviewed/published split head: `52162b26b4508b68c94a142d08dccc91f0f48929`.
- Original reviewed diagnostic head: `cf7e04ac4ecf474c34657f2d0ba8386959380bdc`.
- Reviewed pre-consolidation head: `fb456ec655af1a4de360ff11fc2074b7c298a4da`.
- Accepted old-base head: `993f3fd39a52367c73d7c755df58667bc5031ada`.
- Stable refreshed head: `13863c874a5342ff361653d936fbdd18c186ece7` on
  `9b913695f58789a5d6cf1e10f2b587e101e696fc`; final clean assertion passed.
- Current affected-review head: `9eee57542aa7d916ecbc6101935bbc6b3a4821b5`;
  coverage `c1dff961615ccc0fcdaa4dcd39db1bfe6a15e9e1`, diagnostics9eee.
- Refreshed series: coverage including pre-install cloud fixture
  `5be5c00927d24128dcb5193e9b83c7a122cea1c0`, then diagnostics
  `13863c874a5342ff361653d936fbdd18c186ece7`.
- Clean project index/worktree after commit. No peer worktrees/refs modified.
- Full current scope: five paths, 431 insertions/56 deletions; combined definition renamed
  to `tests/suite/vps/public-key.nix` (57% similarity), new `user-data.nix`,
  registration in `tests/all-tests.nix`, tags in `tests/ci-tags.nix`, and
  `tests/README.md`.

Worktree checkout initially finished before the existing post-checkout hook
refused unsigned Overcommit configuration. Actual branch/worktree/manifest
were inspected and reconciled; configuration/custom hooks were signed through
Overcommit 0.71.0. No bypass or duplicate worktree creation was used. Runtime
registration retains the exact initial base in `portal.yml`.

## Input identity

No source dependency/input files changed. The complete graph remains in
`flake.lock`, SHA256 `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`.
Root nixpkgs follows vpsadminos/nixpkgs (`nixpkgs_2`), not the older separate
`nixpkgs` lock node used by impermanence. Home-manager follows that latter input;
vpsadminos also consumes impermanence, netlinkrb, ruby-lxc and nixpkgsUnstable.

| Lock node | Exact revision |
| --- | --- |
| vpsadminos | `e9d55bada43c888ae91139d549d156a0831817de` |
| nixpkgs_2 | `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd` |
| nixpkgsUnstable | `2786a2a72088ecf32aea5b3ec52099e6a7cff78f` |
| impermanence | `fa627f4c8b8e92f58f58a73d99ee4e1304e64eb2` |
| nixpkgs | `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` |
| home-manager | `c47b2cc64a629f8e075de52e4742de688f930dc6` |
| netlinkrb | `d9de53d843d2586ffa5b7b404887fa801c697ddf` |
| ruby-lxc | `004bf35eb90d41ba60b347b5b1e73d868a4f95d9` |

vpsadminos narHash: `sha256-mKPHl/SUrgVdGjVvfv2+N06pGYo8F7vRZIPp7bgfFNA=`;
followed nixpkgs narHash: `sha256-IEuDsf80ubivfpidbRsIm30HVo7PZIdZt1stRsbaY4Y=`.
OS source: `/nix/store/dmfpxayn42w7b4kym8sdps3amh8n0239-source`.
Pinned runner: `/nix/store/5i0knn6xcgj3j9x989rmxp0nf8r30d84-test-runner`.

Declared developer shells generated only ignored local bundle state:
root `Gemfile.lock` SHA256 `65c565b08ea125b597c159c4a1d8182351dfc79d3ebcf9444611a42618303d2c`;
API `Gemfile.lock` SHA256 `fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f`.
Packaged runtime dependencies and all tracked locks are unchanged.

## Coverage and selection

| Selector | Examples/assertions |
| --- | --- |
| `vps/public-key` | Preserved completed deploy chain and exactly one requested key in root authorized_keys; stops guest afterward. No SSH-authentication claim. |
| `vps/user-data#script` | Isolated create + isolated owned-baseline reinstall; exact token plus exported VPS ID, exact new-only marker, old-only marker absent after reinstall, wrapper/unit/link cleanup. Third example preserves standalone deploy chain, wrapper reference and now exact payload staging on a separate running guest. |
| `vps/user-data#cloudinit-config` | Isolated create + isolated owned-baseline reinstall, each supplied through ordinary API; exact write_files effect and marker, fresh replacement and old-marker absence, cloud-init successful completion, exact NoCloud payload/instance ID/network-disable configuration. |
| `vps/user-data#cloudinit-script` | Same create/reinstall freshness and cloud-init/NoCloud assertions, with executable seed payload mode 0755. |
| `vps/user-data#*` | Seven examples total, nine primary first-start effect checks; three sequential scripts sharing VMs/DB. |
| `vps/reinstall-with-user-data-and-keys` | Byte-unchanged from base: key redeployment, reinstall/key-deploy/user-data-deploy/start handles and start reversible==2 retained. |

Create checks require Create/DeployUserData/Start handles and a completed chain;
reinstall requires Reinstall/DeployUserData/Start. Each reinstall first creates
its own VPS with an old payload of the same format and verifies its effect,
then attaches a fresh record to the normal reinstall request and checks exact
new contents and both marker states. No manual execution, reset, deletion or
repair restart is used. Every example gets unique tokens/VPSes; `after(:example)`
stops its owned guest. Bootstrap reuses only the exact node/filesystem pool and
checks its hypervisor role. `testScriptJobs=1` is explicit.

The standalone staging helper already defaults `start: true` and includes that
parameter in its normal create request (`remote-common.nix:347,362`); its
running-state wait is sufficient. The old test's extra start was redundant.

Direct tag evaluation proves public-key and user-data retain `vps-basic`;
user-data and the unchanged combined reinstall regression retain
`vps-user-data`. Existing `tests/suite/vps/*.nix` selection rules cover both
new definitions; registration/tag edits already select full CI. No selection
rule/test changes were needed. Only README migration prose mentions the removed
combined selector; no executable old-name caller remains. Bare `vps/user-data`
requires selecting a script; `#*` expands all three.

## Checks and evidence

All commands used the owned worktree. Logs below are ignored/untracked session
artifacts; the tested final source content is committed at the head above.

- Environment preparation: lead monitor `b7e13e7bf4e84d5abf94d8d774bc11ac`,
  exit 0 in 95.075s, original tool session 48424 joined. Exact command
  `bash /tmp/vps-deployment-test-split-prepare.sh`; root/API declared shells
  and hook signatures. Log: `prepare-environment.log`.
- `nix develop .#vpsadmin --command bash /tmp/vps-deployment-test-split-quick.sh`:
  nixfmt/check on four changed Nix paths; `nix-instantiate --parse` on both
  definitions; `ruby tests/ci-selection-test.rb` (16 runs, 55 assertions,
  zero failures/errors/skips); staged/unstaged whitespace checks. Exit 0,
  log `quick-checks.log`.
- Full definition/config evaluation:
  `nix eval --raw '.#tests.x86_64-linux."vps/user-data".text'`, exit 0,
  JSON saved at `/tmp/vps-deployment-test-split-test-config.json`. An initial
  `.test.config` lookup failed because this flake exports JSON derivations;
  `.text` is the correct attribute. No source fix was needed.
- All three full-config generated Ruby scripts pass `ruby -c`:
  `generated-ruby-syntax.log`. Pinned TestEvaluator DSL registration also
  passed with 2/2/3 examples, without executing suite hooks/VMs:
  `/tmp/vps-deployment-test-split-load.rb`, `generated-ruby-registration.log`.
- `./test-runner.sh ls vps/public-key`, exit 0, resolves the new key selector.
  `./test-runner.sh ls 'vps/user-data#*'`, original tool session 54985, exit 0,
  exactly three selectors; `selector-listings.log`. Its log birth-to-last-write
  interval was 180.023s, an output interval rather than a precise command timer.
  Wildcard resolution evaluated `testsMetaAll` (observed evaluator CPU active).
  Retained active-parent fallback for this initially quick command; it was
  observed to completion without a replacement launch. No kernel build.
- Commit command: `nix develop .#vpsadmin --command git commit -F
  /tmp/vps-deployment-test-split-commit.txt`, original tool session 40376,
  exit 0; `commit-hooks.log`. Nixfmt, MigrationSpecs, WebUI/API i18n hooks all
  passed. Commit-msg hooks passed with advisory body-width warnings above
  72 columns; all message lines obey required <=80 columns. Applicable
  configured hooks were active; no bypass. The original commit/API hook and
  its disposable MariaDB processes were absent after terminal completion.
- Final `git diff --check BASE..HEAD` passed. Tracked lock, schema/migrations
  and combined reinstall regression have an empty base-to-head diff.

## NixOS feasibility boundary

Published INDEX and directory reads on 2026-11-30 establish
`vpsadminos/minimal/x86_64/nixos/26.05`, archive 362.7 MiB/stream 377.2 MiB,
published 2026-11-07, at `https://images.vpsadminos.org/v1/`.
No image was downloaded or built. The existing fixture has no seeded guest
address allocation/route for first-start rebuilds, pinned flake input access
or substitutes. Existing IP helpers attach addresses after creation and do not
establish this pre-create route. An external immutable URI must also remain
reachable after rootfs replacement. Those prerequisites are not established.

The pinned minimal image source installs a default flake/lock in `/etc/nixos`;
plain `NIXOS_CONFIG` versus rebuild's default flake selection remains unverified
compatibility, not a demonstrated production defect. Architect confirmed that
removing that flake or wrapping rebuild would not establish the normal lifecycle.
Lead accepted bounded deferral. No NixOS selector, placeholder, skip, handler
change or broader NAT/image infrastructure is included; only three formats are
claimed implemented, with runtime verification still pending.

## History, migrations and documentation fidelity

Complete base-to-head series/final diff inspected: one coherent final commit,
no retained scaffold/follow-up/obsolete approaches, no migrations and no
production state/API/protocol/input changes. No migration was introduced,
rewritten, deployed, released or externally consumed. No repeated dependency or
channel-pin update streams exist. Independent reviewer should explicitly
confirm those whole-branch/history/provenance conclusions.

| Topic / reader and class | Authoritative path | Fidelity / applicability |
| --- | --- | --- |
| Test selection, lifecycle guarantees, isolation and NixOS limits / developer how-to | `vpsadmin/tests/README.md` | Commands match registered selectors and actual assertions; old name has replacement guidance. No runtime success claim. Existing sections/anchors preserved. |
| Exact revisions, commands, results and deferred feasibility / one execution receipt | This packet, linked from lead-owned state | Temporary evidence stays in this session, not product docs. |
| Production behavior, upgrades and recovery / operator reference | Existing owning docs unchanged | Test-only change has no new supported production behavior, migration, rollout ordering or data recovery contract. Reverting the test commit restores old selection; runner owns disposable guest/VM cleanup. |

## Next verification after independent review

The lead-owned native operation launched the external six-command batch.
The targets below remain the required verification scope. The failed cloud-init
boundary requires released diagnostics/review before another attempt; see the
terminal recovery receipt below. No next test has been launched.

```sh
./test-runner.sh test vps/public-key
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-config'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh test vps/reinstall-with-user-data-and-keys
```

Each run uses two VMs: evaluated total 16384 MiB RAM, 16384 MiB shared memory,
12 vCPU, max single VM 8192 MiB; node has a 20G file disk. Scripts are sequential.
Script subset creates three guests (two lifecycle baselines plus staging), each
cloud subset two guests; every format performs one reinstall. Aggregate creates
seven guests and performs three reinstalls, stopping owned guests between
examples. Cloud formats add three package-install/first-start boundaries per
format/run and require package network access. Image download, builds and two
VM boots per command remain long-check costs; no measured integration duration
or runtime pass is available. Diagnose the first failed boundary before retry;
stop unexpected local kernel builds per policy. No deployment is needed.

Lead owns review invocation/acceptance, subsequent monitored verification and
publication sequencing. Implementer0 retains diagnosis and review fixes.
Session remains open and active. Stable portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-30-vps-deployment-test-split/

## Publication and runtime recovery, 2026-11-30

Publication is settled. Canonical SSH remote remained
`git@github.com:vpsfreecz/vpsadmin.git`; fresh fetch before publication found
unchanged `origin/master` at `31586a347d3d99ef75c0fc980b5a8633058f80c1` and no
remote feature ref. Initial ambient push was refused locally by Overcommit's
missing configuration signature, with remote absence reverified. Ambient
Overcommit was 0.71.0; the declared bundle is 0.76.0. Retrying the identical
push through the already prepared/signed declared shell succeeded without
bypassing or rewriting hooks:

```sh
nix develop .#vpsadmin --command git push origin 52162b26b4508b68c94a142d08dccc91f0f48929:refs/heads/2026-11-30-vps-deployment-test-split
```

Push exit 0 is in `publication-push.log`. Fresh post-push `ls-remote` and fetch
proved remote feature equality with that exact SHA, unchanged remote master,
and `git merge-base --is-ancestor origin/master origin/2026-11-30-vps-deployment-test-split`
succeeded. Local head/index/source remained unchanged and clean. No PR/default
integration/deployment was performed.

The exact-head GitHub snapshot at 2026-11-30T16:43:21Z contains one push run:
workflow `228803702` (`CI`, `.github/workflows/ci.yml`), run `46465046523`,
attempt `1`, `in_progress`, conclusion null, exact head above. URL:
https://github.com/vpsfreecz/vpsadmin/actions/runs/46465046523
Raw bounded snapshot: `publication-ci-runs.json`. No waiting, rerun or
cancellation was performed. Lead registered runtime-CI observation
`4084c7fb27044be4a0b5d889496b78cb` for this exact identity.

One subsequent bounded failed-job triage read used the exact attempt endpoint
`actions/runs/46465046523/attempts/1/jobs?per_page=100` and saved
`ci-attempt1-jobs.json`. It returned total_count=1/received=1: job
`142011321392`, `Run selected ci-tagged tests`, in_progress, conclusion null,
with exact run/attempt/head independently checked. No completed jobs, failed
jobs or failed steps existed in that snapshot, so no failure logs/artifacts or
further status reads were needed. Root retains overall runtime-CI observation.

Prepared wrapper identity remains documented in [integration-batch.md](integration-batch.md).
The original native monitor accidentally launched it twice. Duplicate effects
were reconciled through identity-checked native interruption/cleanup; original
observation is handed back to lead. Exact IDs, process/start identities,
signals, terminal duplicate outcomes, live original effects and ownership limits
are in [runtime-reconciliation.md](runtime-reconciliation.md). No application
source/head/index/history changes or new test launches were made during recovery.

## Bounded cloud-init diagnostic follow-up

Original batch/process/VM recovery was accepted and the lead resolved the old
native operation's external-effects fence with resolution
`c5d4f1f3948f4bd9abf6e29b2733c9e7` at 2026-11-30T18:01:34Z; immutable
incomplete outcome and original opaque outer-exit limits were preserved.
The unconfirmed read-only observer `6fcb1d3263204bf8a12427116b9d399d` remains
unrelied-on and is not retried against the ended original PID.

Lead released the architect's `Bounded cloud-init failure diagnostics` brief.
Only `tests/suite/vps/user-data.nix` is edited: cloud-format-only worker-owned
snapshots through the existing serialized node/vps_exec path, stable
`CLOUD_INIT_DIAGNOSTIC_BEGIN` / `END` markers with VPS/format/token/phase,
nonwaiting status/version, six old/new unit names and properties, current-boot
journal bounded to 120 lines, status/result JSON tails bounded to 8192 bytes
each, ds-identify tail 40 lines, NoCloud/disabled stat metadata and payload
header only. Individual command exits are printed; the evidence-only shell
function continues after unsupported/missing/nonzero commands.

The initial one-shot guard is set before collection, inside the first existing
effect-wait iteration and before its effect read. Architect0 confirmed this
keeps diagnostic time inside the existing 900-second window. Cloud-only
method-boundary rescue captures failure evidence then uses bare raise. All
original effect/freshness/status/seed assertions, timeouts and cleanup remain;
Interrupt is not caught. Collection uses the existing 60-second transport bound
and best-effort logging; no early failure, production change or repair action.

Quick evidence: `diagnostic-generated-ruby.log` records syntax success for all
three scripts and `diagnostic-behavior-check.log` uses the actual generated
methods/pinned DSL with transport/logger failure injection. It passes original
exception-object/backtrace preservation for effect timeout, status and seed
assertion failure, one-shot behavior over a real retry, Interrupt propagation,
and the original after-example stop hook. The diagnostic shell bundle is syntax
parsed, not executed on the host. Temporary check driver:
`/tmp/vps-deployment-cloud-diagnostic-check.rb`.

Generated scripts after formatting:

| Script | SHA256 | Change versus tested 52162b26b config |
| --- | --- | --- |
| script | `c3939071609b9aecda64803013bafaade087bdd5b8dd934d47681902ee40040d` | Byte-identical |
| cloudinit-config | `8a75ab50b0faa13b1e2cb61a003faa8c3b2a381bf656a873c2ba8a4b5ad8ff57` | Bounded diagnostics added |
| cloudinit-script | `585421120985f725ab8bbb823bdc85bc687512f5e7758736b0b7925ec5025725` | Bounded diagnostics added |

Baseline actual config is
`/nix/store/9dh30y6l42qjb6ypqa3xfyw036vndjsx-os-test-vps-user-data.json`;
canonical machine JSON SHA256 is
`a216368b1a632fef965a8e17735e35228744ad130d552413e91a6bae7e92c8cb`.
Final-head identities are retained in `diagnostic-config-identity.json`.
Old public-key/script runtime results stay scoped to their tested source/inputs;
no new-head runtime pass is inferred.

Prepared finalizer `/tmp/vps-deployment-diagnostic-finalize.sh`, SHA256
`2b4501c01ee7038d9b8c52ba7c0dd746813445013c146a4eeba84c74609548df`,
binds old head `52162b26b4508b68c94a142d08dccc91f0f48929` and sole staged
blob `00591b090995630e869278e8ddf4aface73d7c8d`, protects concurrent launch
with flock and head guards, runs declared Nixfmt/mandatory commit hooks, then
renders final-head machine/script identity without starting VMs. Lead owns its
monitor launch. Source/index stay fixed until its outcome is reconciled.

### Final affected-review boundary

Finalize monitor `f9b0c497baed422c8be62b4bb53ed941` passed exit 0, exact guarded
script executed once, tool session 21152 terminal, elapsed 230.540s. No VM test
or kernel build ran. Actual hook artifact is
`/home/aither/workspace/ai/vpsfree.cz/work/2026-11-30-vps-deployment-test-split/diagnostic-commit-hooks.log`.
The utility's worktree-relative log label was a reporting error; the prepared
script's session-directory redirection and actual 1162-byte file agree. Hooks
were not rerun to repair that label. Nixfmt, MigrationSpecs, API/WebUI i18n and
commit-msg hooks passed; one advisory >72-column body warning remains within
the required 80 columns.

Affected review range:
`52162b26b4508b68c94a142d08dccc91f0f48929..cf7e04ac4ecf474c34657f2d0ba8386959380bdc`.
Full history/final-diff range:
`31586a347d3d99ef75c0fc980b5a8633058f80c1..cf7e04ac4ecf474c34657f2d0ba8386959380bdc`.
Exactly two coherent commits are retained: completed split/lifecycle coverage,
then targeted diagnostics for its observed cloud failure. No obsolete scaffold,
superseded approach, migration or repeated dependency/channel input stream is
retained or introduced. No migration was released/deployed/consumed. The second
commit changes only user-data.nix (+186/-127 including mechanical Nixfmt
reindent; whitespace-insensitive +65/-6, net +59). Functional assertion and
cleanup statements remain unchanged. No new production behavior or compatibility
contract is documented or claimed by this evidence-only diagnostic follow-up.
Project source/index are clean and fixed at the current local head.

Final configuration JSON is `/tmp/vps-deployment-diagnostic-final-config.json`.
All final selected-script hashes equal the formatted-script quick-check inputs
above, binding Ruby syntax/DSL/fault-injection evidence to the final generated
script bytes. Machine JSON hash changed to
`3156bac9d1035c30d6337a1b2132a65a9a230435a06dfddda51f0493538d67b3`.
There are exactly four changed machine leaves (full values in
`diagnostic-machine-config-diff.json`):

| Machine field | Old store path | New store path |
| --- | --- | --- |
| node squashfs | `/nix/store/bb44d6m4lswmnfqygsidqgkhy544j3g5-squashfs.img` | `/nix/store/5f7ppg0xz5zybcm7v85m5bxksqg1bjs7-squashfs.img` |
| node toplevel | `/nix/store/l357aj79y2l7ahzyqjad1rwjahl6jgzd-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba` | `/nix/store/awjgxx1pfzkcr1vbzmahwcrsdg69l6az-vpsadminos-system-vpsadmin-node1-26.05.git.e9d55ba` |
| services root image | `/nix/store/rvsv2bf1dj54gwd7q5xsjw3w3iywrm1n-nixos-test-disk-image/nixos-test.img` | `/nix/store/3d9ik4biaapln030sxvvs3zh1g1nx16h-nixos-test-disk-image/nixos-test.img` |
| services toplevel | `/nix/store/xz46n4hx0n6kmgwa9z82m4nnqqa3aha1-nixos-system-vpsadmin-services-26.05pre-git` | `/nix/store/2gyll8bwcybvi1g8kvlpxdhfqn6327zh-nixos-system-vpsadmin-services-26.05pre-git` |

Other machine fields (including kernel/initrd/QEMU, resources and shell layout)
compare equal. Complete old/new JSON inputs and unchanged locked graph identify
the remaining dependencies. Machines are not identical, so old successful VM
runs are not claimed as new-head passes despite identical script subset bytes.

One exact cloudinit-config wrapper is prepared with final head binding, fresh
TMPDIR, internal logging and a fixed flock plus persistent launch receipt. It
has not run. Its argv/hash/receipt and snapshot-marker observation instructions
are in [integration-batch.md](integration-batch.md#focused-diagnostic-run-preparation).
No diagnostic-head push/CI or integration run precedes affected independent
review and lead acceptance. Full reruns remain deferred until actual cause/fix
is understood; production root cause is still unknown.

## Cloud-init fixture connectivity correction

The completed installer audit in the diagnostic run establishes the test
prerequisite failure: `services-shell.log:2778` records transaction 10/2035
failed with exit 100, after `osctl ct runscript --run-container --network`
entered the installer and apt could not resolve the Debian mirror hosts.
Transaction 11/start succeeded. The complete running diagnostic snapshot is
retained at `test-runner.log:3478–3594`. These files are beneath
`/tmp/os-test-vps-cloudinit-diagnostic.FTNSOQih/os-test-runner/os-test-vps__user-data-f1ae1f18/`.
The released attempt was intentionally interrupted through the exact evaluator's
pidfd SIGINT; native cleanup, wrapper accounting and watcher tool exit 1 were
accepted. Its interrupted create/reinstall coverage is not a runtime verdict.

The architect's settled `Cloud-init fixture connectivity correction` is now
implemented only in `tests/suite/vps/user-data.nix`, committed from baseline
`cf7e04ac4ecf474c34657f2d0ba8386959380bdc`. Staged blob is
`2d1cf3bb3dad5fe846059b237564ba7d0aca6e75`; diffstat is +51/-3. Final head is
`fb456ec655af1a4de360ff11fc2074b7c298a4da`; project source/index are clean.
No push, CI or VM test for this correction has run yet.

Cloud-only suite setup registers an enabled/managed private-access VPS network,
its primary/autopick location link, four unassigned `/32` addresses and a
location-specific IPv4 resolver `10.0.2.3`. Repeated bootstrap reuses existing IP
records without clearing ownership, assignment or reservations. Four addresses
cover the two independently created guests in each cloud format; reinstall
retains its baseline guest's network configuration. Both cloud create paths
request `ipv4_private: 1` and the resolver before deployment through normal API
create. Script-generated bytes remain identical to cf7; public-key is untouched.

Allocation contract/source checks: `Ip::Allocate.selection_for` maps this request
to private-access IPv4/VPS networks in the node's location; `IpAddress.pick_scope`
requires enabled/autopick networks and unassigned eligible IPs. Registration
creates host IPs, whose `auto_add` default is true; Create requests host-address
allocation and DNS configuration before DeployUserData. The seeded private-IP
quota is 256, above the aggregate's four allocations. Existing assigned records
are neither reset nor reassigned. No guest repair, handler, OS, global seed,
shared helper, selector, API/schema or NixOS change is included.

Quick checks completed: pinned Nixfmt 1.5.0 format/check, Nix parse, diff checks,
all three generated Ruby syntax checks, actual pinned TestEvaluator DSL counts
(3/2/2), captured normal create and baseline request parameters, and Ruby syntax of
the generated server-side fixture. `connectivity-generated-ruby.log` records
both cloud requests carrying private-IP count 1/resolver 42 (transport stub ID),
and script carrying zero addresses with no resolver override. The actual
generated diagnostic/effect method texts compare equal to cf7, preserving prior
fault-injection evidence for those method bytes, all lifecycle/freshness/seed
assertions and the existing 900-second semantics. No model/database/network
execution is claimed by these syntax/DSL/transport-stub checks.

| Script | Prepared generated Ruby SHA256 |
| --- | --- |
| script | `c3939071609b9aecda64803013bafaade087bdd5b8dd934d47681902ee40040d` |
| cloudinit-config | `f824af74b2efdf44d6751c7654a34044f4b94198be70d5c36814c46f34913107` |
| cloudinit-script | `6603e51b865848ffcef5c3e3407ed8334319995c6cdef33b7ede59875986fc2c` |

Finalization was one exact parent-launched command:
`bash /tmp/vps-deployment-connectivity-finalize.sh`, cwd the vpsadmin feature
worktree. Script SHA256 is
`6af80754b29ac3494a323da315b32f038bf946fc0aadd6393e34afec5ec28f37`.
It used nonblocking flock, a persistent one-launch receipt, exact old-head and
sole staged-blob guards, and hashes for message, quick scripts, old config and
node-default evaluation input. It ran the declared hooks through the Nix
developer shell, committed once, evaluated final configuration and effective node
static/lxcbr/conntrack/resolver/NAT/forwarding settings, and binds final scripts
to the checked bytes. Parent active monitoring joined original tool session
94928 with exit 0; its supporting code cells g100:335/g100:337 also completed.
All four external input guards and mandatory hooks passed. TextWidth emitted
advisory >72-column warnings within the required 80-column maximum. Parent
reported only the expected vpsadmin-source-unknown derivation; no VM or kernel
build ran. Hooks were not repeated after this successful terminal result.

Authoritative artifacts are `connectivity-commit-hooks.log`,
`connectivity-config-evaluation.log`, `connectivity-node-defaults.json`,
`connectivity-config-identity.json` and `connectivity-full.diff` in this session;
affected diff is `connectivity-affected.diff`. All final generated script bytes
match the quick-check inputs above. Effective node settings are static/lxcbr/
conntrack enabled, nameservers `[10.0.2.3]`, user+socket networks, outbound eth0
masquerade and IPv4 forwarding. These are configuration/source checks, not a
runtime egress claim.

Canonical machine JSON SHA256 changed from
`3156bac9d1035c30d6337a1b2132a65a9a230435a06dfddda51f0493538d67b3` to
`344bbeb432c6ac3598ef377cd1c7b3816fcf079fe91150490ec3a95a96da5dbf`.
Full changed machine leaves are in `connectivity-machine-config-diff.json`.
Resources remain two VMs, 16 GiB RAM, 16 GiB shared memory and 12 CPUs.
Locked-input SHA256 remains
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`,
including vpsAdminOS `e9d55bada43c888ae91139d549d156a0831817de`.
No old machine-profile pass is reused as a new-head pass.

Affected review range is
`cf7e04ac4ecf474c34657f2d0ba8386959380bdc..fb456ec655af1a4de360ff11fc2074b7c298a4da`.
Full history/final-diff range is
`31586a347d3d99ef75c0fc980b5a8633058f80c1..fb456ec655af1a4de360ff11fc2074b7c298a4da`.
The complete series is:

1. `52162b26b4508b68c94a142d08dccc91f0f48929` — split public-key and user-data lifecycle coverage.
2. `cf7e04ac4ecf474c34657f2d0ba8386959380bdc` — retain bounded cloud-init failure diagnostics.
3. `fb456ec655af1a4de360ff11fc2074b7c298a4da` — establish pre-install cloud fixture networking.

All three commits contribute final behavior, but the affected reviewer found
that the fixture is an owning coverage prerequisite and must be folded into
the initial coverage commit. Publication alone does not justify retaining this
unconsolidated follow-up. The prior clean-history assessment is superseded by
that Important finding; no deferral was accepted. No obsolete final-tree
behavior, superseded pin or transitional migration remains. Only test
definitions/registration/tags/README differ from base: no migrations, schema/API/
production changes, released/deployed migration lineage or repeated input stream.
Original execution SHAs/results stay in receipts through the local rewrite;
the published remote remains unchanged until a later publication assignment.

Documentation fidelity: README selection/lifecycle descriptions remain accurate,
so `tests/README.md` needs no edit. The adjacent source comment explains the
pre-install networking requirement; accepted design retains its rationale.
Developer invocation/coverage remains in the tests README; current failed-run,
review and recovery evidence stays here. No production behavior, upgrade or
operator recovery contract changes, and no documentation is moved or removed.
At that affected-review checkpoint, history still had three commits. The
Important history finding was then fixed as recorded below. Lead owns acceptance
and later focused runtime release. Stable session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-30-vps-deployment-test-split/

## Accepted Important history remediation

Reviewer0's exact affected report is message
`8a53d2b345e7441587cf88d3b3ec3116`, retained in the own-session reviewer JSONL
at line 325 (successful delivery at 328). It requests folding `fb456ec6` into
the initial `52162b26b` coverage commit and retaining `cf7e04ac` diagnostics
separately. There were no source correctness/security, Blocking or additional
Advisory findings. Lead accepted correction before further VM verification;
mandatory-review step 9 applies to direct history remediation with exact tree
equality. This is not a request for another review rerun or source behavior.

The final first tree is `d5c49476717ced063b1b8efe51aad30039cee79c`, from
original coverage's other paths plus user-data blob
`b4ffe45e3f74775a338be3d22dc252e73e0b96b0`. It includes the cloud-only
fixture and excludes diagnostic code. Temporary first-source SHA256 is
`8e3276ab0480d715678495d784f60ce0cdf0b945faf4555d8f351d48b4bfe266`.
Nixfmt/Nix parse and reconstructed generated Ruby/pinned DSL 3/2/2 checks pass
(`consolidation-coverage-quick.log`); plain-script bytes and cloud create method
match reviewed fb456. These checks cover reconstruction of the new intermediate
commit; unchanged final-source tests are not rerun.

The final second tree equals the reviewed fb456 tree
`13790571ff551ad4f08fa2c50af9f09dfd47e50e`. The executed recipe used ordinary
interactive rebase on only the current feature branch, with auto-stash and
update-refs disabled. It picked original coverage, reconstructed/amended it
through normal mandatory hooks, then restored the immutable reviewed fb456
user-data blob and created diagnostics through normal hooks. Original cf7/fb
todo entries were explicitly dropped. No reset, clean, stash, commit-tree,
hook bypass, remote/default mutation or peer worktree was used.

One parent-launched command completed exit 0:
`bash /tmp/vps-deployment-consolidation-finalize.sh`, canonical cwd the vpsadmin
feature worktree. Script SHA256:
`902059e2f90576393005ab6703d31ae6061aaed6d5bab4064c2c50132be444c2`.
Its four immutable input guards passed. Parent joined original tool session
54507 and all operation-owned cells g100:366/368/370/372. Both normal final
commits passed required pre-commit and commit-msg hooks; advisory >72 warnings
remain within the required 80-column maximum. No VM/kernel test or publication
ran. Authoritative hook log is `consolidation-hooks.log`; hooks were not rerun.

Final two-commit range is
`31586a347d3d99ef75c0fc980b5a8633058f80c1..993f3fd39a52367c73d7c755df58667bc5031ada`:

1. `3522ea4237934448aa5b688d51484e699a5b4628` — coverage including its cloud fixture; five paths, +375/-56.
2. `993f3fd39a52367c73d7c755df58667bc5031ada` — independently useful bounded diagnostics; user-data.nix only, +60/-4.

Both old/new full ranges use the same base. Final tree is exactly old reviewed
fb456's `13790571ff551ad4f08fa2c50af9f09dfd47e50e`. Base-to-final binary
patches are identical, SHA256
`9c511cc6fbe05bd4eec038d65a64261adc87dfb8f7ecf90186c84bc747b70740`.
Full diff remains five paths, +431/-56. `consolidation-range-diff.txt` shows the
fixture folded into coverage and diagnostics retained after it. There is no
remaining fixup/obsolete unmerged approach, migration or repeated input stream.
No schema/API/production behavior, release/deployment or consumed migration
lineage is introduced. Original 521/cf7/fb456 execution SHAs and results remain
in their receipts; the remote published 521 head was not changed.

`consolidation-identity.json` binds actual final configuration
`/tmp/vps-deployment-consolidated-final-config.json` to the old fb456 config.
All script metadata/bytes, machines and resources compare equal. Canonical
machine SHA256 remains
`344bbeb432c6ac3598ef377cd1c7b3816fcf079fe91150490ec3a95a96da5dbf`;
exact machine paths are unchanged from `connectivity-machine-config-diff.json`'s
new values. Lock SHA256 remains
`217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`,
including pinned OS `e9d55bada43c888ae91139d549d156a0831817de`. Script hashes
remain `c3939071609b9aecda64803013bafaade087bdd5b8dd934d47681902ee40040d`,
`f824af74b2efdf44d6751c7654a34044f4b94198be70d5c36814c46f34913107` and
`6603e51b865848ffcef5c3e3407ed8334319995c6cdef33b7ede59875986fc2c`
for plain script/cloudinit-config/cloudinit-script respectively. Quick checks are reused only for
these proven identical bytes/inputs. No old VM pass certifies this new head.

Lead directly verified and accepted this exact requested remedy under
mandatory-review step 9; source review boundary is retained without another
review turn. Fresh read-only Git proof shows clean source/index at 993f3fd3.
Authoritative evidence includes `consolidation-hooks.log`,
`consolidation-config-evaluation.log`, `consolidation-identity.json`,
`consolidated-full.diff` and `consolidation-range-diff.txt`. Existing docs
fidelity/routing remains valid by identical final source tree; no project prose,
selector or supported contract changed. NixOS remains deferred.

The obsolete fb456-focused wrapper and preparation receipt remain intact and
unlaunched. A new prepared wrapper at stable 993f head has fresh launch/latch/
artifact/TMP identity; see integration-batch.md's current consolidated-run
preparation. Parent owns acceptance, fresh resource check and exact-once launch.
No source test was rerun, and no VM/push/CI or source edit was performed during
packet assembly. The new external wrapper received syntax parsing only.

## Consolidated publication continuation: parked at baseline gate

Lead released exact-head feature publication during the parent-owned focused
993f run, conditional on fresh baseline/ref checks. Verified current session,
retained owner settings, canonical fetch/push SSH remote and clean source/index
at `993f3fd39a52367c73d7c755df58667bc5031ada`. Fresh `git fetch origin`
completed exit 0; a fresh `ls-remote --heads` independently returned:

- `refs/heads/master`: `9b913695f58789a5d6cf1e10f2b587e101e696fc`.
- Feature ref: `52162b26b4508b68c94a142d08dccc91f0f48929` (expected lease value).

Master advanced by one commit from reviewed base
`31586a347d3d99ef75c0fc980b5a8633058f80c1`: `9b913695f58789a5d6cf1e10f2b587e101e696fc`
(`packages: update gem dependencies`), whose parent is that exact base.
Original base remains an ancestor of local 993f; fresh origin/master is not.
The explicit release requires stopping on master drift, so no push/ref lease
mutation, rebase or CI action was attempted. The source/index/history remain
fixed for the active native attempt; parent remains its sole observer.
No native logs/tool handles were read. No new-head CI identity is claimed;
old-head CI was not read/canceled because the conditional follow-up push did
not occur. Publication awaits the lead's baseline-drift disposition, with no
automatic source or verification change implied.

## Bounded baseline refresh (prepared)

After accepted exact-native quiescence of the 993f attempt, lead released the
architect's `Bounded baseline refresh: packaged MIME dependencies` brief.
Fresh fetch and independent remote heads match target
`9b913695f58789a5d6cf1e10f2b587e101e696fc`; remote feature remains expected
`52162b26b4508b68c94a142d08dccc91f0f48929`. Source/index remain clean at
993f and no rebase has started.

Old range is
`31586a347d3d99ef75c0fc980b5a8633058f80c1..993f3fd39a52367c73d7c755df58667bc5031ada`,
with coverage3522ea4237934448aa5b688d51484e699a5b4628 then diagnostics993f.
Target adds exactly `packages/{api,client,download-mounter}/{Gemfile.lock,gemset.nix}`.
The accepted brief identifies mime-types3.7.0→3.7.1 and
mime-types-data3.2026.1103→3.2026.1129. API/supervisor/client packaged inputs
change; download-mounter stays disabled. No product, flake, migration, test
fixture or NixOS expansion is part of the refresh.

Independent reconstruction uses a temporary index loaded from each old feature
head, replaces only the six upstream blobs/modes from exact9b, and writes the
expected tree. A separate merge-tree check agrees and reports no conflict:

- Refreshed coverage tree: `28992bdd3472bd0b044b7b3d34e2de90b0ee8434`.
- Refreshed final tree: `bd18a43a8610691224c516821d1644efaaf6e6b1`.

`refresh-preflight.json` retains the exact six old/new blobs and feature paths.
This changes only unreachable Git objects during preparation, not source,
index or refs. Whole-tree equality with old993f is intentionally not claimed;
the expected old/new head delta is exactly those six upstream package files.
Both feature patches and every feature blob must remain equal after rebase.

One prepared command, not launched:
`bash /tmp/vps-deployment-refresh-finalize.sh`, canonical cwd the vpsadmin
feature worktree. Immutable script SHA256:
`eb9d9046bcb8448251fa93366735c0a8650e0594bafdc58371167dc5f4b97fe6`.
It guards exact clean993f/branch/remotes, five external input files, active
hooks, a fresh fixed flock/persistent launch receipt and target9b. It fetches
target and rechecks master/feature remote immediately before mutation; new
drift or any conflict stops the command. Ordinary interactive rebase replays
both finalized commits with no auto-stash/update-refs, and amends each through
normal mandatory hooks using guarded temporary messages <=80 columns. No
reset/clean/stash, default/peer mutation, hook bypass or publication is used.

Required refreshed quick batch: Nixfmt/Nix parse, CI-selection16/55, complete
config evaluation, all five actual generated Ruby scripts' syntax/pinned DSL
(user-data3/2/2; public-key1; preserved reinstall/key1), feature blob and per-
commit/full binary patch equality, exact six-file upstream delta, independent
expected tree, and the known selector listings for key/user-data wildcard/
preserved reinstall. Wildcard listing previously cost about180s and stays in
this parent-monitored command. No unit/HaveAPI/mounter campaign or VM runs.

Identity capture evaluates old/new exported configs and declared package/bundle
recipes with explicit Git flake references. A bounded metadata check confirmed
that the Git reference binds993f while the plain absolute-path reference has
no revision; the prepared collector requires actual source revision equality.
It records API/supervisor/client/source paths, bundle build-input derivation
contexts, each test JSON derivation, machine kernel/initrd/toplevel/image
contexts and all script/resource identities. These are evaluated inputs; later
runtime evidence must bind its actual packaged config, as the interrupted993f
attempt's actual machine digest differed from earlier plain-path preflight.
Same flake.lock alone never certifies equal package/image inputs or VM passes.

Expected artifacts: `refresh-hooks.log`, `refresh-quick.log`,
`refresh-source-equivalence.json`, `refresh-range-diff.txt`, `refresh-full.diff`,
`refresh-upstream-only.diff`, old/new `refresh-*-evaluated-inputs.json`,
`refresh-config-identity.json`, generated-Ruby and three selector-listing logs.
No migrations, obsolete fixture fixup or repeated feature input stream is
restored. All original execution/fold/provenance/latch receipts remain retained.
Lead will invoke narrow general/history and risk/input review after actual
committed/quick-passed outcome; no certified-equivalence workflow is claimed.
Publication/fresh-ref proof precedes the next long local check. All six
refreshed runtime outcomes remain pending; old993f/fb/cf7 commands are not used.
An updated focused wrapper is prepared only after the new head is stable.

### Collector failure and reduced continuation

Original finalizer78865 exited1 before remote guard/rebase/hooks. Parent cells
419/421 and helper16336 settled; launch wrapper3796490 is absent and no matching
collector/child remains. Git is still clean993f with no active rebase. Original
script eb9d9046..., launch latch, 111845-byte failed log and zero-byte output
are retained. Bounded log prefixes/suffix markers identify `fromJSON` receiving
context-bearing exported JSON text. No history mutation or VM occurred.

The collector now strips context only for JSON decoding with
`unsafeDiscardStringContext`; exported JSON path/derivation/context stays
separate. Redundant old graph recollection, duplicate factory evaluation,
bundle build-input expansion and per-machine-field context capture are removed.
Only current source/package refs, exported test JSON refs and parsed full config
paths remain. Existing user-data baseline/hashes and feature blob/patch
invariants supply old comparison; no old public-key/regression graph is rebuilt.

`refresh-context-probe.json` records a successful small Nix builtins probe using
an existing immutable store source: nonempty original context retained, decoded
JSON context removed. It performs no flake/test/VM derivation evaluation or
realization. Failed collector/Ruby inputs are preserved as
`refresh-inputs.failed.nix` and `refresh-ruby-check.original.rb`.

Prepared continuation only: `bash /tmp/vps-deployment-refresh-continue.sh`,
canonical vpsadmin worktree. SHA256
`a85fbc1cdff8fd408a0ea38e6b4dc186c828a4e7ce57ac3c4ab0021cbf651e92`.
Fresh continuation flock/latch are distinct from the retained failed launch.
Six input guards bind preflight, two messages, simplified collector/driver and
existing consolidated user-data config. It resumes only unexecuted rebase/
hooks/quick/current-config/listings and all exact-six-file/tree/patch proofs.
No old full-input capture, test/VM run, push, source edit or new framework.
Parent owns one launch; final baseline/history/input review remains required.

### Final narrow refreshed review packet

This packet uses closed static artifacts and the parent's terminal receipt.
Original50827 passed0; all parent cells435/437/439/442/444/446 settled. All
three selector listings, including user-data wildcard and preserved reinstall,
succeeded; final source-clean assertion passed. No VM/kernel build or push/CI
occurred. Lead accepted reduced-scope proof and invokes reviewer0 narrowly for
general/history and risk/input compatibility. Feature behavior was already
reviewed; no full feature rerun or certified-equivalence workflow is requested.

Old range: `31586a347d3d99ef75c0fc980b5a8633058f80c1..993f3fd39a52367c73d7c755df58667bc5031ada`.
New range: `9b913695f58789a5d6cf1e10f2b587e101e696fc..13863c874a5342ff361653d936fbdd18c186ece7`.
Two commits are coverage5be5c00927d24128dcb5193e9b83c7a122cea1c0 and
diagnostics13863c874a5342ff361653d936fbdd18c186ece7. Range-diff marks both
`=`. Per-commit and combined binary feature patches match, combined SHA256
`9c511cc6fbe05bd4eec038d65a64261adc87dfb8f7ecf90186c84bc747b70740`.
All feature blobs match, including user-data2d1cf3bb3dad5fe846059b237564ba7d0aca6e75.
Actual coverage/final trees match independently reconstructed28992bdd... and
bd18a43a8610691224c516821d1644efaaf6e6b1. Old/new heads differ by EXACTLY
the six upstream MIME lock/gemset files, each equal to target9b's blob/mode.
Whole-tree equality to993f is not expected. Exact proof is
`refresh-source-equivalence.json`; `refresh-range-diff.txt` is two equal entries.

No migrations, obsolete fixup or repeated feature update stream exists. The
inherited baseline updates mime-types3.7.0→3.7.1 and data3.2026.1103→3.2026.1129.
API/supervisor/client packaged inputs change; mounter remains disabled per the
accepted architect brief. No product/schema/fixture/NixOS change was introduced
by rebase. Original execution/fold/recovery SHA receipts remain scoped and
retained; no older VM pass certifies this baseline.

Closed checks: both normal commits' mandatory hooks pass (advisory72-column
warnings within80); Nixfmt/parse and CI selection16/55 pass; generated syntax
and real pinned DSL pass for key1, reinstall/key1, user-data2/2/3. User-data
generated bytes/resources equal the stored consolidated baseline, with hashes
f824af74.../6603e51b.../c3939071.... Unchanged key/regression rely on feature
blobs/pins plus current syntax/DSL, without full old graph recollection.
Logs: `refresh-hooks.log`, `refresh-quick.log`, `refresh-generated-ruby.log`.

Current source is `/nix/store/ry9q156mmf32n5npdv0qgn67pmh066vg-source`, narHash
`sha256-aqadUkcn1fYe1kRZ8Hx7ynOTpuqFV6/JdUbiFdHvJxM=`, revision13863c8.
`refresh-config-identity.json` retains complete source/API/client/supervisor
package output+DRV references and exported test JSON refs/context. User-data
JSON is `/nix/store/nqamm1zp63kc32ihwx38lkhgrk41r4ga-os-test-vps-user-data.json`
(DRV j5w9jjaf83kc9n490f982gprl03cafw3). All three evaluated profiles have
canonical machine SHA1633085de715a450cda2093d7b9015be560c33120a4dee34af47bf2e759eedfc
and two VMs/16GiB RAM/16GiB shm/12CPU. Flake lock remains217f28c0...; package
and machine equality is not inferred from that lock. Full current configs and
refs are in `refresh-evaluated-inputs.json`; future runtime evidence must bind
the actual packaged config, not assume these preflight paths were used.

Docs fidelity/routing is unchanged by identical feature blobs: tests README
remains the developer selector/lifecycle/NixOS how-to, source comment explains
pre-install networking, and individual execution provenance stays in session
receipts. No documentation move, product upgrade/recovery contract or migration
lineage is introduced. All six refreshed runtime outcomes remain pending.
After narrow review, publication and fresh refs precede the next single
cloud-config run. A new-head wrapper may be prepared now but remains unlaunched.


## Refreshed publication and CI identity, 2026-11-30

Lead accepted narrow general/history+risk-input review without Blocking,
Important or Advisory findings at13863c874a5342ff361653d936fbdd18c186ece7.
Prior fold finding is resolved; no source review gate remains. Publication was
explicitly released, with no default integration or branch-readiness approval.

Fresh SSH fetch/ls-remote found exact target9b913695f58789a5d6cf1e10f2b587e101e696fc
and feature52162b26b4508b68c94a142d08dccc91f0f48929. Local13863c87 was clean.
One normal declared-shell push completed exit0 (original tool13016):

```sh
nix develop .#vpsadmin --command git push --force-with-lease=refs/heads/2026-11-30-vps-deployment-test-split:52162b26b4508b68c94a142d08dccc91f0f48929 origin 13863c874a5342ff361653d936fbdd18c186ece7:refs/heads/2026-11-30-vps-deployment-test-split
```

No refusal/uncertain push/retry, hook bypass or signature rewrite occurred.
Fresh post-push ls-remote and restricted fetch independently prove feature
EXACT13863c874a5342ff361653d936fbdd18c186ece7 and unchanged master9b. Target9b
is an ancestor of published138; local head/source/index remain unchanged/clean.
Proof time21:17:13.676759Z; `publication-refreshed-remote-proof.json` and
`publication-refreshed-push.log` retain details. Only feature was pushed.
Old521 is preserved as execution provenance, not called an ancestor or merged.
Old/new reviewed ranges, exact feature patch/tree reconstruction and input
receipts remain above; no default/PR/deployment/lifecycle action occurred.

Exact current-head push-run snapshot at21:17:45.850902Z:

| Workflow | Workflow ID | Run ID / attempt | Status | URL |
| --- | --- | --- | --- | --- |
| API Specs (topic parallel) | 234996228 | 46514976277 / 1 | queued | https://github.com/vpsfreecz/vpsadmin/actions/runs/46514976277 |
| i18n health | 307073542 | 46514976198 / 1 | in_progress | https://github.com/vpsfreecz/vpsadmin/actions/runs/46514976198 |
| CI | 228803702 | 46514975975 / 1 | queued | https://github.com/vpsfreecz/vpsadmin/actions/runs/46514975975 |

All have exact branch2026-11-30-vps-deployment-test-split/head13863c87, positive
attempt1 and null conclusion in this snapshot. Source workflow paths and full
SHAs are in `publication-refreshed-ci-summary.json`; raw API snapshot is
`publication-refreshed-ci-runs.json`. All three registered workflows are
reported, with no waiting/reruns/monitor registration/current-head cancellation.

The only superseded active run was CI46465046523/attempt1/workflow228803702 at
old521. Fresh run/attempt-job reads verified branch, immutable head and
in_progress status before one cancel POST. GitHub accepted HTTP202 at
21:19:11.379329Z; immediate verification still showed in_progress/null, so this
is CANCELLATION REQUESTED, not terminal cancellation. Existing root runtime-CI
observer4084c7fb27044be4a0b5d889496b78cb remains its observation owner.
No test verdict is inferred from cancellation. One old job142011321392 was
in_progress with no failed steps/completed failed job in the retained snapshot;
no failed-job log was collected. Current-head/otherbranch workflows were not
canceled. No polling loop or second cancellation request occurred.

Receipts: `publication-superseded-{run-before-cancel,attempt-jobs,cancel-eligibility,cancel-receipt,run-after-cancel}.json`
and `publication-superseded-cancel-response.log`. Publication is settled; remote
old-run terminal status is deliberately not awaited. Parent receives all three
new workflow identities for observation, then owns a fresh resource check and
one already prepared7c9b...focused wrapper launch. All six refreshed runtime
outcomes remain pending. Owner retains diagnosis/fixes; no native/proc/runtime
log read, VM run or source/index/history change was performed for publication.


## Closed aggregate bootstrap failure diagnosis, 2026-12-01

Capacity/current/env and retained implementer0 workspace_write/gpt-6.1-sol/xhigh
verified. Source138 stays frozen. Remaining-five61064 is terminal1 with all
parent cells settled. Results at `remaining-vps-checks.yrtD9WzZ/results.tsv`
prove independent key/script/cloud-script all four exits0. Aggregate row is
runner1/tee0/accounting0/accounting-tee0; preserved reinstall/key has no row and
was UNRUN. Focused cloud-config's accepted2/2 pass remains separate. These are
exact138 input/run scopes, not final-head evidence after a future correction.

Closed aggregate native root:
`/tmp/os-test-vps-remaining-checks.HOiz6o7t/os-test-runner/os-test-vps__user-data-f1ae1f18`.
`test-runner.log:2212–2237` identifies the exception: after cloud-script2/2 and
cloud-config2/2 succeeded, plain script's suite hook calls transaction-key
unlock and raises `OsVm::CommandFailed`, CLIstatus1, output
`Action failed: already unlocked`. No plain-script example verdict/entry
precedes this exception. Script duration28.58s ends01:26:34+0100; aggregate
3316.65s and wrapper terminal00:27:21Z are separate clocks.

The completed services-shell unlock receipts corroborate the shared state:
2179–2190 first unlock0 at00:40:31+0100; 7230–7241 second unlock0 at
01:04:34; 12326–12336 third unlock1/already unlocked at01:26:34. API fixture
uses2 Puma workers (`tests/configs/nixos/vpsadmin-services.nix:527`), and the
signer stores a process-local singleton key, explicitly rejecting another
unlock (`api/lib/vpsadmin/api/transaction_signer.rb:31–40`). The receipts do not
identify which worker served each request; no worker PID attribution is
invented. The response is the intended API state contract, not DNS/payload or
resource failure. Prior cloud passes and independent script pass fit this
aggregate-only non-idempotent bootstrap defect.

`tests/suite/vps/user-data.nix:60–65` unconditionally unlocks for EACH generated
named script; all share machines/database (`testScriptJobs=1` at369). Pinned
TestEvaluator clones the script context but retains shared machine objects,
and runs each script's suite hooks before examples (`test_evaluator.rb:623–676`).
The imported remote-common uses manageCluster=false, so its optional unlock
hook is absent; the failing generated line3579 is this local hook. Pool and
cloud network setup follow the unlock and cannot repair its early exception.
Existing `tests/suite/webui.nix:263–267` already handles precisely the same
idempotent setup condition with an OsVm::CommandFailed-only rescue.

Smallest proposed correction, awaiting acceptance/release: wrap ONLY local
user-data bootstrap unlock in begin/rescue OsVm::CommandFailed and tolerate
only the known `already unlocked` action response, following that existing
pattern. Keep normal unlock attempted for every independent script; do not
skip based on a Ruby flag, lock/reset the API, change worker count or alter
shared helpers/product behavior. Re-raise all other command failures; no
StandardError/Interrupt catch. This makes bootstrap independent of which script
runs first and which already-unlocked worker answers. All lifecycle, network,
seed, freshness, timeout, guest-stop and diagnostics behavior stays unchanged.

Faithful quick check BEFORE another costly VM run: load actual generated
scripts using the pinned TestEvaluator DSL, execute their suite callbacks
sequentially with one shared services test double, and inject the exact
OsVm::CommandFailed response after successful unlocks. Cover both already-
unlocked from the second call and the observed two-success/third-error order;
assert every callback proceeds to pool readiness/cloud-only fixture setup.
Verify invalid-passphrase/other command failure/transport errors and Interrupt
escape unchanged. This targets the real aggregate interface while avoiding
payload/VM simulation. No reproduction/check was executed during diagnosis;
only source and closed receipts were read. After accepted local patch/hooks/
affected review, the shared aggregate and unrun regression are the minimum
remaining runtime work, with new-head verification reuse assessed by actual
script/machine input receipts rather than assumed.

Actual closed config.json resolves to
`/nix/store/z2dd74j0s5gqkjip4isz5cmfk6c0891l-os-test-vps-user-data.json`;
canonical machines4ccf33d7d2b635526ead3afebdf3a1af61a4c02d3d7b0ed8d82bc30cba77a7bd,
script hashesf824...13107/6603...86fc2c/c393...040d, resources2VM/16RAM/16shm/12CPU.
Native node1025662/start268359659 and services1025450/start268359555 both
record qemu_exit0, killNONE and destroy; wrapper accounting says no retained
QEMU/run-path process. No control, newrun, guest/API/CI request or source/
index/history mutation occurred. Old logs/latches/config/provenance preserved.


### Released local unlock correction — staged, hooks pending

Fresh fetch/ls-remote on2026-12-01 matched master9b913695f58789a5d6cf1e10f2b587e101e696fc
and feature13863c874a5342ff361653d936fbdd18c186ece7. Capacity/session/env and
saved implementer settings verified. Only local user-data unlock changed:
OsVm::CommandFailed-only begin/rescue accepts the known `Action failed: already
unlocked` response; all other errors escape. Every script still attempts unlock.
The entire source diff is+5/-1 and staged blobd7a8a557706aa04cbffb213d1f328a9288bf4e40.
HEAD is still138; no history mutation, hooks, VM, push or CI has run.

Faithful quick reproduction used actual closed-run generated scripts and pinned
TestEvaluator suite callbacks with shared services state. Old code fails at
call2 after1success and call3 after2successes (`unlock-old-reproduction.log`).
Corrected generated callbacks all reach pool readiness and only2cloud setups
while retaining3unlock attempts for both sequences (`unlock-callback-check.log`).
Invalid passphrase, unrelated/lookalike command failure, MachineShellClosed and
Interrupt preserve original exception identity/backtrace and stop setup. No
real DB/API/VM or payload simulation is involved. Driver is temporary
`/tmp/vps-deployment-unlock-check.rb`, not a new repository framework.

Pinned Nixfmt/check, Nix parse of final/coverage reconstruction, actual generated
Ruby syntax+DSL2/2/3 and CI-selection16/55 pass. Every generated script differs
from the actual old config ONLY by the same unlock guard; all lifecycle,
network, effect, seed, diagnostics, 900s and cleanup code is byte-preserved.
New generated hashes: cloud-config8f63ec7ff09f91c6ce151faffd216cbc67fe8714632d056ed5630742db4fe094,
cloud-script6c3b48ef51a492fc57fac127a56a4d5b0459e12c61a723c3f244deab60d5ab66,
plain-script5e13a8ea0cabe396842f4392cf990c06946a2b7981275523677a39a00873f5ba.
All three script bytes changed, so their independent old passes are NOT exact
new-byte passes. Key/regression source is unchanged; machine/input equality
still must be proven before any runtime reuse.

Prepared normal-hook finalizer, NOT launched:
`bash /tmp/vps-deployment-unlock-finalize.sh`, canonical vpsadmin worktree,
SHA25618291a5039a38ed8f5cacf00d4f86d90a74780b856dbcbf856a64ecb196fc340.
It guards old138, sole staged path/blob, clean unstaged source,5immutable files,
active hooks and fresh fixed flock/persistent latch. It rechecks fresh master9b
and remote138 BEFORE any source/history mutation; drift parks with patch intact.
Only the guarded owned path is restored from old138 to permit ordinary rebase;
immutable corrected files reapply it. Coverage prerequisite is amended into the
owning coverage commit with normal hooks, then diagnostics recreated separately
with normal hooks; no new fixup/reset/clean/stash/bypass/default/peer mutation.
Both temporary messages<=80columns. All old SHAs/results/latches are preserved.

Independently prepared coverage treee96a28ea1124a2950b8248c6655b9d87a3b17411
and finaltree788a4372f4a25168803f8a40e5899d35ea24ecae must match at each
boundary. Final old138→new diff MUST exactly equal checked `unlock-affected.diff`.
No extra source behavior is allowed. Expected final artifacts: `unlock-hooks.log`,
`unlock-range-diff.txt`, `unlock-final-affected.diff`, `unlock-config-identity.json`,
`unlock-config-evaluation.log`, `unlock-final-proof.json`. One current user-data
config/source/exportedJSONref capture binds final scripts to checked bytes and
compares actual old config/machine/resources; no old graph collection/certificate.
Source/index stay fixed until parent owns terminal finalization. Known-long cost
is2hookpasses+current config evaluation, no VM/kernel test or arbitrarytimeout.

Affected review packet boundary: same base9b, reviewed old138 to final head
pending finalizer; exact narrow+5/-1 source delta, corrected coverage+diagnostics
as two coherent commits, no migrations/schema/API/production/worker/helper or
NixOS changes. README behavior/selector/docs routing remains accurate; no doc
edit needed for this local repeated-setup prerequisite. Retained reviewer0 gets
narrow affected review after normal commits/quickpass. Publication/fresh refs
precedes runtime. Runtime must cover actual aggregate failure contract and UNRUN
combined reinstall/key. Other independent-pass reuse requires actual generated
script/machine/input equality; no same-lock/source-blob shortcut is claimed.


### Hook-context refusal: reconciled, minimal continuation prepared

Parent40551 terminal1/all cells settled. Failed wrapper1439045 is absent and
no matching finalizer/child remains. Original launch00:38:25Z, script18291...,
5immutable inputs and failed parent output are retained. Actual boundary:
owned-path restore DID complete; HEAD stays138 onfeature branch, index/path
are oldblob2d1cf3bb3dad5fe846059b237564ba7d0aca6e75, statusclean, no active
rebase. `unlock-hooks.log` does not exist, proving the declared-shell/rebase
phase did not begin. No commit/config/VM/push occurred; corrected immutable
files, quick-byte proof and affected diff remain intact.

The restore's post-checkout hook ran outside the declared Nix environment and
loaded ambient Overcommit0.71.0. Its Configuration#stored_signature reads the
legacy Git config key, which is absent. Declared0.76.0 uses local signature-
history files and migrates/removes the legacy key. Existing common-repository
configuration approval history contains3 valid records; .overcommit.yml and
custom-hook sources are unchanged from9b (configblobbca50b39f752cdf62329c612a58ff92fdfa64ebd).
Thus this is an environment/version trust-store mismatch at the completed
restore, not changed/untrusted hook source. No signing/bypass/config rewrite
was performed. A raw partial GEM_HOME-only read lackedrexml and was not treated
as full declared-environment proof; no dependency install was attempted there.

New exact-once continuation (NOT launched):
`bash /tmp/vps-deployment-unlock-continue.sh`, canonical vpsadmin worktree,
SHA2560fe4d8db4b142a6c7a161291e7351fd99e1a433be658010a3b780377b1b977cb.
Fresh continuation flock/latch differs from the preserved failed finalizer
latch. Initial guard now requires actualclean138/oldindexblob, original failed
receipt and unchanged5immutable inputs; freshremote9b/138 guard is retained.
It skips the already-completed restore. ALL remaining hook-bearing Git actions
run inside declared `nix develop .#vpsadmin`; before mutation, bundle exec Ruby
requires Overcommit0.76.0 and verifies the EXISTING config approval, stopping
without signing if absent. Normal rebase/coverageamend/diagnosticcommit hooks
then run, followed by unchanged exactdiff/tree/currentconfig proofs. No setup
resigning, oldgraph, framework, test or collector expansion. bash-n passed.

Only unfinished history/normal hooks/config work is resumed, expectedknownlong
and parent-owned. No source checks repeat; original actualDSL/failure-injection
proof applies to unchanged immutable corrections. Affected review, publication
and aggregate/unrunregression runtime obligations remain pending. No new-head
success/reuse is claimed before actual final script/machine/input receipts.


### Final narrow unlock affected-review packet — ready

Continuation25183 passed0; all parent cells696/697/698 settled. Only unfinished
history/hooks/config ran. Declared Overcommit0.76 existing approval verified;
both ordinary commits' pre-commit/commit-msg hooks passed, advisory>72 widths
within80. No sign/config rewrite or bypass. Failed restore/finalizer18291 and
its original latch/output remain historical evidence, not silently retried.
No VM/push/CI, source/check rerun or broader collector was added in assembly.

Old reviewed range:
`9b913695f58789a5d6cf1e10f2b587e101e696fc..13863c874a5342ff361653d936fbdd18c186ece7`.
New complete range:
`9b913695f58789a5d6cf1e10f2b587e101e696fc..9eee57542aa7d916ecbc6101935bbc6b3a4821b5`.
Two final commits:

1. `c1dff961615ccc0fcdaa4dcd39db1bfe6a15e9e1` — coverage with network/unlock prerequisites, treee96a28ea1124a2950b8248c6655b9d87a3b17411.
2. `9eee57542aa7d916ecbc6101935bbc6b3a4821b5` — bounded diagnostics, finaltree788a4372f4a25168803f8a40e5899d35ea24ecae.

Full diff is5paths/+435/-56 (`unlock-full.diff`). Old138→newhead diff is ONLY
local user-data unlock guard,+5/-1, byte-exact to the quick-checked staged diff
(`unlock-final-affected.diff`, prooftrue in `unlock-final-proof.json`). Range-
diff shows the guard and rationale folded into coverage, diagnostics `=`.
No obsolete fixup/repeated dependency stream/transitional migration is retained.
No migrations, schema/API/production/worker/common-helper/NixOS change; old
execution source/input/fold receipts remain. Published remote stays138 until
separate publication release. Source/index freshly verified clean9eee.

Quick evidence remains actual old generated/pinnedDSL two failure reproductions,
corrected shared callbacks and exception/backtrace preservation, Nixfmt/parse,
generated syntax/DSL2/2/3 and CI16/55. Final exported scripts EXACTLY equal those
checked bytes; all lifecycle/network/seed/freshness/900s/diagnostic/cleanup code
is unchanged beyond the unlock guard. Logs: `unlock-old-reproduction.log`,
`unlock-callback-check.log`, `unlock-ci-selection.log`, `unlock-hooks.log`.
No quick test rerun merely for packet confidence.

Current evaluated source `/nix/store/6czngs8p6aj3ckff33ajl43qmpnrj4k9-source`
asserts revision9eee. Exported user-data JSON is
`/nix/store/fnslndqn42yg4l4vh89gy59rhmy7cy42-os-test-vps-user-data.json`,
DRV5kjgx91pp6gyif57hbfymsmixr5iw9m2, fullconfig/ref retained in
`unlock-config-identity.json`. Evaluated machinesSHA
9f25ffb18838fb6c31b0d838af204b54f41d092deddd368f67f828ed5b955d9b differs
from old ACTUAL4ccf33...; this comparison does not establish a future actual
runtime identity. Lock217f28c0... unchanged; resources2VM/16RAM/16shm/12CPU.
All3user-data script hashes8f63.../6c3b.../5e13... match quick bytes and differ
from old138. Therefore NO old independent VM pass is relabeled as newhead.
Key/regression source is unchanged, but any runtime reuse still needs actual
selected bytes/machine/input equality; same lock/blob is insufficient.

Affected review should cover this narrow local bootstrap/exception behavior
with full two-commit history context, not re-investigate unchanged feature or
baseline. README selectors/lifecycle/NixOS deferral remain accurate; unchanged
source/docs plus failure/rationale in session record preserve routing/fidelity.
No supported upgrade/recovery contract changes or documentation is moved.
Parent invokes retained reviewer0; publication/freshrefs precede another long
check. Runtime remaining plan explicitly includes aggregate failure contract
and UNRUN combined reinstall/key; no wider reuse/acceptance is assumed.


Runtime-plan clarification accepted after review-ready report: design.md's
`Runtime completion after the shared unlock guard` requires repeating ALL3
independent userdata selectors, plus aggregate and unrun regression. Actual
current public-key equality proof is absent, so finalwrapper includes it as6th.
No reuse-evidence campaign is needed. Two-selector draft is retained unlaunched;
finalsixrecipe/roots/hash are in integration-batch.md. No source/test/VM/push/
CI action occurred; source stays frozen9eee for current narrow review.


### Final unlock-head publication and CI identity, 2026-12-01

Lead accepted reviewer0's narrow affected4lanes at9eee without Blocking,
Important or Advisory findings. Source/review gate is settled; no newhead VM
pass is claimed. Final6wrapper18b906... remains UNLAUNCHED pending admission.

Fresh restricted SSH fetch/ls-remote matched master9b913695f58789a5d6cf1e10f2b587e101e696fc
and feature13863c874a5342ff361653d936fbdd18c186ece7. Verified localclean9eee,
coveragec1dff961615ccc0fcdaa4dcd39db1bfe6a15e9e1 and exacttwo-commitbase9b.
ONE push30352 terminal0 under declaredenvironment/normalhooks, no refusal/retry,
signing/configrewrite or bypass:

```sh
nix develop .#vpsadmin --command git push --force-with-lease=refs/heads/2026-11-30-vps-deployment-test-split:13863c874a5342ff361653d936fbdd18c186ece7 origin 9eee57542aa7d916ecbc6101935bbc6b3a4821b5:refs/heads/2026-11-30-vps-deployment-test-split
```

Fresh postpush SSH ls-remote/restrictedfetch proof at00:55:50.389348Z binds
featureEXACT9eee57542aa7d916ecbc6101935bbc6b3a4821b5, masterUNCHANGED9b,
masterancestortrue, localHEADunchanged/sourceindexclean. Onlyfeature was pushed;
no defaults/peers/PR/merge/deployment/lifecycle action. Earlier138 execution
head is retained as provenance, not called ancestor/merged. Raw receipts:
`publication-unlock-push.log`, `publication-unlock-remote-proof.json`.

Bounded branchsnapshot00:56:06.116986Z has ONE registered currenthead pushrun:
workflow228803702 CI (`.github/workflows/ci.yml`), run46549164544, attempt1,
head9eee57542aa7d916ecbc6101935bbc6b3a4821b5, fullfeaturebranch, queued/null.
URL https://github.com/vpsfreecz/vpsadmin/actions/runs/46549164544 .
No newhead API/i18n run was registered in that snapshot; their retained138
runs46514976277/46514976198 are completedSUCCESS and not relabeled9eee.
Allbranchruns/positiveIDs/attempts preserved in `publication-unlock-ci-runs.json`
and `publication-unlock-ci-summary.json`. No waiting/polling/rerun/currenthead
cancel or monitorregistration was performed.

The only superseded active138 run was mainCI46514975975/attempt1/workflow228803702.
Fresh specificrun+completeattempt-jobs confirmed exact repo/fullbranch/head138,
in_progress, one job142187998679 in_progress/no failedsteps/completedfailure.
No failurelog campaign was needed. ONE cancelPOST acceptedHTTP202 at
00:56:57.909050Z/CLI0; immediateGET stillin_progress/null, terminalfalse.
This is CANCELLATIONREQUESTED, not observedterminal cancellation or testverdict.
Rootexistingruntimeobserverfeadf85777b24b71b25b2c7d17e7f190 retains ownership.
Alreadyterminal oldAPI/i18n/521CI were not canceled; current9eee/otherbranch
runs untouched. Raw eligibility/job/request/afterstatus receipts have prefix
`publication-unlock-old-`; no secondPOST or pollingloop.

Own quick sessions4157/30352/79645/31690/57512 joined terminal. No uncertain
push effect, source/index/history mutation, native/proc/runtime-log read, VM
or newcheck occurred. Publication/freshref gate is satisfied at recordedproof;
parent owns newCI observation, freshresource/hashcheck and exactlyone final6
launch. All6newhead runtime outcomes remain pending; owner retains diagnosis/
fixes. This is featuredelivery, not readiness/defaultintegration approval.


### Final9eee aggregate: closed HTTP503 failure and bounded gap

Current/env/retainedsettings/capacity verified. Exact native recovery is complete
(runtime-reconciliation.md); parentouter50372 terminal1 accepted, four exit
columns1/0/0/0, no knownliveowned effects. Source9eee stays frozen. No guest/
API/CI request, source/index/history edit or newrun/check during diagnosis.

NATURAL firstplaincreate failed02:38:10+0100/83.18s before control. Closed
`7nJ0Bif2/.../test-runner.log:4609–4630` gives OsVm::CommandFailed/status1:
RestClient::ServiceUnavailable HTTP503 while HaveAPI client fetches its API
self-description (OPTIONS, communicator#description_for) for action-state
waiting. Normal create had already returned VPS3/chain8/token
script-create-f0a3c8d3ef10; this is not a missing payload-marker assertion.
Closed services-shell receipt5971–6124 confirms normal vpsnew/status1/
elapsed74.95s, same response and503. No chain audit followed this failing
call; actual chain8/installer/payload outcomes remain UNKNOWN.

Unlock guard cleared suitebootstrap and firstexample began02:36:47, proving
that corrected setup transition at this run only. API response retained
resolver2 from shared fixture, requestzeroaddresses for plainscript; neither
that inheritance nor an old DNS issue is proven cause of HTTP503. Pinned
HaveAPI Action.wait_for_completion:167 accesses action_state.show, which lazily
loads API description; vpsadminctl uses api.vpsadmin.test through normal frontend
→Varnish→HAProxy→API. Directly relevant proxy defaults include1m server/queue
limits, but no timeout/backend failure is proven solely from75s elapsed.
Closed services/node consoles contain startup entries and no matching OOM,
segfault, backenddown or APIerror evidence. Backend/proxy journals/status and
HTTP503 responseheaders/body were not retained, so exact issuer/cause
(unavailability, saturation, maintenance or proxy fetch failure) is UNRESOLVED.
No honest production/fixture correction can be selected from503 alone.

All formats share this create helper, so the accepted-create/CLIwait failure
mechanism is not script-payload-specific. @owned_vps is assigned only AFTER
vpsadminctl.succeeds returns, so this accepted-but-CLI-failed VPS3 is not handed
to the perexample stop hook; nativeVM destruction settles it now. Do not retry
vpsnew blindly or relabel later shellclosure as another natural failure.

Shortest justified next step BEFORE another costly run: lead/architect settle
small test-local precleanup diagnostics around this concrete API/CLI failure,
using existing serialized services commands for API/HAProxy/Varnish/nginx unit
state and bounded journals plus existing failed create chain/transaction receipt
where available. Preserve original command failure/backtrace/assertions and
cleanup; no restart/repair/retry or HTTPerror suppression. A faithful quick
check can inject this exact503 commandfailure with retained acceptedVPS/chain
JSON into actual generated create callbacks, verify one failure snapshot,
originalexception preservation/no secondcreate, and unaltered controlinterrupts.
This is a proposed evidence step, not an implemented sourcepatch or completed
check. If existing backendjournal export exists, reading that fixed artifact
would be smaller; none is identified in retained native log set. No new VM/API
query/mount or broad graph investigation was attempted to fill this gap.

At9eee, firstcloudscript2/2PASS is genuine partial aggregate evidence; first
scriptcreateFAIL is genuine. Later script/reinstall/staging and cloudconfig
setup statuses are interruption-related; remaining5selectors UNRUN. No whole
aggregate/newheadruntimecompletion/reuse claim. Logs/config/latches/oldoutcomes
remain preserved; owner retains diagnosis/fixes pending accepted nextbrief.

### Accepted-response correction — quick-passed, finalizer prepared

Implemented the settled design's accepted-response boundary only in
`tests/suite/vps/user-data.nix`. Primary create uses existing
`opts: { block: false }`; primary reinstall uses the same ordinary CLI arguments
and user-data parameter locally with that option. Accepted create ownership is
recorded before the existing DB chain wait. Its local wrapper passes timeout900,
keeps chain-done/required-handle assertions, and audits the returned rows and
existing failure details: required create/reinstall,2035,start must each be
done1/status1 without a corresponding failed receipt or nonnil error. Every
supported candidate payload is checked, including a later failing rollback after
an ok/error:nil execution payload. Missing/nil successful output is accepted.

No common helper, parser, client, API/product, staging create, cleanup, network,
seed, functional/freshness assertion or status180/effect900/diagnostic60 code was
changed. This avoids the optional CLI completion-metadata path; the original
HTTP503 issuer remains unknown and no production root-cause repair is claimed.
Original9eee execution, actualconfig bagnkaddw8wrzwdik1m5zdpj05ds67aj,
natural first-create failure and subsequent native interruption/cleanup receipts
remain historical, as do all original latches and earlier tested SHAs.

Quick evidence: [accepted-callpath-check.log](accepted-callpath-check.log),
[accepted-coverage-callpath-check.log](accepted-coverage-callpath-check.log),
[accepted-quick-identity.json](accepted-quick-identity.json),
[accepted-ci-selection.log](accepted-ci-selection.log). The bounded untracked
driver `/tmp/vps-deployment-accepted-check.rb` exercises the actual generated
Ruby, pinned TestEvaluator DSL, repository Vpsadminctl builder/JSON-prefix parser
and packaged HaveAPI0.32.2 option/parameter parser, raw formatter, lazy Client
constructor and ActionState methods. Only initial schema/auth/transport and DB
answers are doubled; no real VM/DB/API or payload simulation is involved.
Each final and reconstructed coverage-only source passed120 cases:3formats x
2primary paths x20conditions. The real blocking sensitivity control entered
ActionState/lazy metadata lookup; nonblocking cases did not. Actual accepted JSON
plus stderr help retained VPS3/chain8 and identical API parameters/normal returns.
Ownership precedes pending→done wait and all effects follow transaction audit.
Done-chain/failed keep-going2035, required status/done failure, missing handle,
failed root/execute/rollback output, nonnil errors and actual helper timeout all
reject before target effects, with exactly one business call per operation.
Initial request/wait/transport/Interrupt preserve original object/backtrace.
Nixfmt1.5, Nix parse, generated syntax/realDSL2/2/3 and CI16runs/55assertions pass.
Bootstrap, full functional/diagnostic/cleanup body and standalone staging bytes
are explicitly equal to retained9eee generated bytes outside the primary changes.

Prepared history remains two logical commits on base
`9b913695f58789a5d6cf1e10f2b587e101e696fc`: fold the prerequisite into owning
coveragec1dff961615ccc0fcdaa4dcd39db1bfe6a15e9e1, then retain diagnostics as
the second commit. [accepted-preflight.json](accepted-preflight.json) independently
constructs coverage tree4a370fa835f14b023888e709ea23aa97e6a07577 and final
tree212b7686e30afdc4f2a8975bd55b6378e51cc6ed. Diagnostic added/removed bytes
are unchanged ([original](accepted-original-diagnostics.diff),
[reconstructed](accepted-reconstructed-diagnostics.diff)); only surrounding
line locations/context differ. Expected old9eee→final diff is exactly
[accepted-affected.diff](accepted-affected.diff), +36/-12, one owned file.
No obsolete fixup, migration, dependency update or extra input stream is added.
README selectors and behavior remain accurate; this completion/audit prerequisite
needs no README edit. Review scope remains the affected four lanes and complete
two-commit history, with final heads/input identity pending normal finalization.

Fresh restricted SSH fetch/ref proof matches master9b and feature9eee
([accepted-fresh-ref-preparation.json](accepted-fresh-ref-preparation.json)).
Current HEAD remains9eee57542aa7d916ecbc6101935bbc6b3a4821b5. Only owned path
is staged, blob6532121ee8ea64a8b1b26338bb42d7a5abad2965; unstaged source is
clean and no rebase is active. No commit/hook/history execution has started.

Prepared, NOT launched: `bash /tmp/vps-deployment-accepted-finalize.sh`, CWD
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`,
SHA25616f8f482ffb9076ce24cd2a1c99da0ae2bd0ad7d0073f26aa8fe3fa387da6914.
Bash syntax passed. New fixed flock and persistent launch latch are both absent.
Eleven immutable input guards bind final/coverage source, both <=80column
messages, quick scripts/driver/proof, checked diff, original diagnostics and lock.
Exact branch/head/two-commit base/staged blob/status and fresh master9b/feature9eee
guards precede mutation; drift stops. ALL hook-bearing actions, including owned
restore, execute inside declared `nix develop .#vpsadmin`, after checking existing
Overcommit0.76.0 trusted configuration; no signing/config rewrite/bypass.
Both final commits require normal hooks. Exact tree/diff/diagnostic equivalence,
clean source/index and one current user-data config/source/exportedJSONref capture
then bind final generated bytes/resources to the quick inputs. JSON string context
is stripped only for decoding, with exported derivation/context retained; no old
graph capture or image realization. Known-long cost is two ordinary hook passes
plus one current config evaluation; parent owns launch and active observation.

After terminal success, finish exact-head narrow review packet before wrapper
preparation. Publication and all six new-head runtime outcomes remain pending
(aggregate, preserved combined regression, three independent formats, public-key).
No old pass is relabeled, no new run/publication/CI is authorized here.

### Accepted-response final affected review packet — ready at d196

Parent finalizer45089 terminated0 and all parent cells settled. Both ordinary
commits' pre-commit and commit-msg hooks passed in the declared environment;
existing Overcommit0.76.0 trust was verified, with only advisory72column warnings
within80 ([accepted-hooks.log](accepted-hooks.log)). No signing, bypass or
configuration rewrite occurred. Owner freshly confirms exact clean HEAD/index,
two commits and finaltree below; no source/history/check rerun was used to
assemble this packet. All intended source changes are committed.

Repository/worktree: vpsAdmin,
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin`,
branch `2026-11-30-vps-deployment-test-split`.
Full range:
`9b913695f58789a5d6cf1e10f2b587e101e696fc..d196778abd5f9a4c3b21761dc38e22cba82c46c9`.
Affected previously reviewed range:
`9eee57542aa7d916ecbc6101935bbc6b3a4821b5..d196778abd5f9a4c3b21761dc38e22cba82c46c9`.
Complete final series:

1. `2e7ff7b1f29b50536023cabc50007957f4781ea0` — tests: split public-key and user-data lifecycle coverage; coverage tree4a370fa835f14b023888e709ea23aa97e6a07577.
2. `d196778abd5f9a4c3b21761dc38e22cba82c46c9` — tests: capture bounded cloud-init failure diagnostics; finaltree212b7686e30afdc4f2a8975bd55b6378e51cc6ed.

[Exact final messages](accepted-final-messages.txt),
[complete history/trees](accepted-full-history.txt),
[full diff](accepted-full.diff) (5paths,+459/-56),
[affected diff](accepted-final-affected.diff) (ONLY user-data.nix,+36/-12),
[range-diff](accepted-range-diff.txt),
[terminal source/config proof](accepted-final-proof.json).
The final affected diff is byte-exact to the quick-checked staged change.
The coverage prerequisite and rationale are folded into their owning initial
coverage commit; diagnostics remains logical second with unchanged message and
added/removed source bytes. Range-diff marks diagnostics `!` solely because its
unchanged hunk context now follows the new audit's `[audit, rows]` return.
No obsolete fixup/diagnostic alternative, repeated dependency/input stream,
transitional compatibility path or migration remains. No migrations exist in
this feature range. All old published/tested SHAs and their original outcomes
remain in the preceding packets; old9eee is not claimed to be an ancestor of
the rewritten feature. No default branch, product API or persisted schema changed.

Requested narrow review: general/history, architecture/repetition,
scope/proportionality, risk/compatibility, retaining the already reviewed feature
boundary and reviewing this primary accepted-response/audit/budget change plus
complete final history/docs/input provenance. Overall feature risk remains high
because its tests exercise VPS lifecycle/reinstall and first-start behavior;
the correction itself is confined to the test consumer. Lead owns invocation
of retained reviewer0 under its saved identity/model/effort; no independent
review completion is claimed here.

Acceptance/check proof is the preceding preparation section and existing closed
logs, now bound to the committed exported scripts.120final+120coverage-only cases
exercise actual generated/pinnedDSL and real CLI branch: supported no-block,
unchanged accepted API arguments/metadata and normal returns, cleanup ownership
before authoritative pending→done wait(timeout900), required success statuses
before effects, every candidate failure receipt, nullable success metadata,
missing handle/timeout rejection and exception identity/backtrace/no duplicate
business call. Existing handles/chain/failure_details checks remain authoritative.
No-block avoids only the optional metadata lookup; the original503 issuer is
unknown. No diagnostic wrapper, retry, new query/parser or shared/product change
was introduced. Nixfmt/parse/generatedsyntaxDSL2/2/3 and CI16/55 passed; both
final normal hooks passed. All functional/staging/diagnostic/deadline bodies
outside the primary boundaries retain exact prior bytes.

[Current complete config and exported JSON ref/context](accepted-config-identity.json)
bind source revisiond196 to `/nix/store/p0rzllnfaca64nm1mn0gyxxyjq8q3z4w-source`,
NARsha256-VwnCZgB8nFbp0TeEWTQwkYFnn84App3eklDCWZ+VLlI=.
Exported JSON `/nix/store/yd560jrfkri1sbbqy4v9h05zpkpxg3ar-os-test-vps-user-data.json`,
DRV `/nix/store/db3y4c03gjdszqc0lq5446yzgi6jhd4c-os-test-vps-user-data.json.drv`.
Full JSON/context are retained; context stripping is confined to decoding, with
no image realization or full old graph recapture. Final config binds ALL3
generated script records exactly to checked bytes: config4b81692c97cde6b68582485abd5c5c8bb558fc966a56cddacbcae9cc28f410e0,
cloudscript4f37a1888bece35d0058d665fa29d1f76b8f2e2ba9277dbbff130dbcab0d51fd,
script0e51e849e36ecf376cdf9fba4951e963c7256c9671fde7f80b5c3c5d775217a4.
Lock217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858
is unchanged;2VM/16384MiBRAM/16384MiBshm/12CPU/max8192MiBVM resources equal
the retained actual old config. New evaluated machineSHA
0d9ebf4e9b7e7165b49099469c5e049c8ea28efbc85d0987002662f14cadc7c1
differs from old ACTUAL3c0c8252db4da4e213bae822240a8780d04490bc10b66caf91b4e433b0a3c70c.
Preflight does not certify future packaged runtime inputs. All three scripts
differ from old actual bytes; no independent or public-key old pass is relabeled.

Documentation fidelity/routing: test users' commands, lifecycle assertions,
selectors and NixOS limits (how-to/reference) remain in `tests/README.md`;
this narrow completion/audit prerequisite needs no additional README edit.
Settled scope/rationale/check decisions belong in `design.md`, section
`Accepted-response boundary after the closed HTTP 503 failure`; this individual
execution/history/input record belongs here, while exact natural503/interruption
and cleanup evidence remains in `runtime-reconciliation.md`. No product or
reusable operational/upgrade instructions changed or were retired. Complete
source documents remain understandable independently of temporary branch status.

Review-ready now; publication/fresh-ref proof and ALL6new-head runtime outcomes
remain pending. Accepted runtime order is aggregate→preserved combined regression
(previously UNRUN)→independent script→config→cloudscript→public-key. No wrapper
has been prepared for d196 before this review-ready report. Existing original
logs/configs/latches/outcomes are retained; fixes ownership remains implementer0.

### Accepted-response d196 publication and bounded CI handoff

Lead accepted reviewer0's narrow four-lane review with no findings, then released
publication. Fresh session/environment/retained workspace_write Sol/xhigh and
clean exactd196/two-commit series/base9b were verified. Restricted SSH fetch and
ls-remote at02:31:44.624008Z matched master9b and expected feature9eee. ONE push
under declared `nix develop .#vpsadmin` terminated0 at02:32:15.402645Z with normal
hooks, no refusal/retry/signing/configuration rewrite or bypass:

```sh
nix develop .#vpsadmin --command git push --force-with-lease=refs/heads/2026-11-30-vps-deployment-test-split:9eee57542aa7d916ecbc6101935bbc6b3a4821b5 origin d196778abd5f9a4c3b21761dc38e22cba82c46c9:refs/heads/2026-11-30-vps-deployment-test-split
```

Fresh postpush SSH ls-remote/restrictedfetch proof at02:33:08.250794Z verifies
featureEXACTd196778abd5f9a4c3b21761dc38e22cba82c46c9, masterUNCHANGED
9b913695f58789a5d6cf1e10f2b587e101e696fc, ancestryexit0, exactly2featurecommits,
same finaltree212b7686e30afdc4f2a8975bd55b6378e51cc6ed and localHEAD/source/
indexclean. Only the feature ref was pushed; no default/peer/PR/merge/deployment
operation occurred. Rewritten old9eee retains its reviewed/execution provenance
and is not described as an ancestor or merged commit. Raw receipts:
`accepted-publication-prepush.json`, `accepted-publication-push-start.json`,
`accepted-publication-push.log`, `accepted-publication-push-result.json`,
`accepted-publication-remote-proof.json`.

One bounded complete currenthead branch snapshot at02:33:05.677725Z returned
ONE registered push workflow, one page/total1, with exact repo/branch/head and
positive attempt verified: workflow228803702 CI (`.github/workflows/ci.yml`),
run46561830269, attempt1, headd196, queued/null.
https://github.com/vpsfreecz/vpsadmin/actions/runs/46561830269 .
No currenthead API/i18n run was registered in that snapshot; no old API/i18n
success is relabeled. Full bounded response and summary are
`accepted-publication-ci-runs.json` / `accepted-publication-ci-summary.json`.
Root owns new CI registration/ongoing observation; no waiting, polling loop,
rerun, currenthead cancellation or duplicate observer was started here.

Fresh old9eee run/attempt-jobs and complete oldhead branch enumeration verify
the sole eligible superseded active run46549164544/attempt1/workflow228803702,
fullfeaturebranch/head9eee/in_progress. Its only job142307713929 was in_progress;
complete one-page jobs contain no completed failed job, so no failure-log or
artifact campaign was needed. ONE cancelPOST acceptedHTTP202/CLI0 at
02:34:09.430883Z. This is CANCELLATIONREQUESTED, terminalNOTOBSERVED by this
owner; no secondPOST or waiting/status poll. Existing root runtime observer
f1b5b6408ec64a6aa6282a7896f04e75 retains terminal observation ownership.
Currentd196/otherbranch/terminaloldruns were untouched. Raw eligibility, jobs,
oldhead enumeration and POST receipts have prefix `accepted-publication-old-`.
Cancellation is not a test pass/failure inference.

Own command sessions87971/59065/55203/6814/5095 are joined terminal0, all code
cells settled; no uncertain push effect remains. Publication/ref proof is
settled, not integration/readiness approval. Accepted b09ef2 six-selector wrapper
remains prepared without owner launch; fresh parent admission/hash verification
and explicit single launch follow separately. All six exact-head runtime
outcomes remain pending. No source/index/history/test/VM/native/proc/runtime-log
reads or changes occurred in publication; original503 issuer remains unknown,
natural/interrupted receipts and old input-scoped outcomes/latches remain intact.

### Actual d196 aggregate receipt — selector 1 closed and accepted

The first accepted6wrapper invocation is now a natural PASS: aggregate#* ran
all7unique examples (cloudconfig2/2,cloudscript2/2,script3/3), native4227.07s.
Exact example names/order, UTC times/durations, closed native line references,
actual input binding and cleanup are recorded in
[integration-batch.md#accepted-d196-aggregate--closed-selector-1-natural-pass](integration-batch.md#accepted-d196-aggregate--closed-selector-1-natural-pass).
Only closed `/1`, its old native root, immutable actual config and the fixed
first results.tsv row were read; no moving batch suffix or current selector
was observed. Row2026-12-01T02:36:25Z→03:49:52Z has all4exits0.

Actual config rf4yhz2sdrqkr524p8ji4p9bz8myyclk/DRVadjqyz151wqqd3c56xxzw77k10x65m7l,
actual machine673172a73eb65628c26d52c9ffd7a3f16f775a59d65d8ac8345ee599fc13e944,
all3quick-checked script hashes4b81/4f37/0e51 and actual16/16/12/max8 resources
bind the result to accepted clean-d196/base9b/lock217f wrapperb09ef2 inputs.
This is actual current execution, not a preflight-machine or older-pass claim.
The passed exact scripts audit required primary transaction done1/status1 and
existing corresponding failure receipts before genuine create/fresh-reinstall
effects; ownership, unchanged normal arguments, staging, seed/status/deadlines
and cleanup remain intact. No separate transaction-forensics campaign was needed.
Closed native accounting proves both known QEMU identities ended and no retained
aggregate run-path process. Original503 issuer remains unknown; exact guest image
archive hash/allocated addresses/apt process exit are not established by this
subset. Earlier failures/interruption/results/configs/latches remain untouched.

Only1of6required selector outcomes is complete. Parent7016 alone observes the
other fresh fixtures; regression and three independent formats/public-key are
not inferred passed from this aggregate. No API/guest/DB command, source/index/
history/check/VM/control/push/CI/proc/tool7016 read or collector change occurred.
Owner has capacity for a later explicitly released findings/results package;
this evidence assembly neither gates the active batch nor queues another task.

### Closed d196 selectors 2–5 — five of six verified

Existing [integration batch receipt](integration-batch.md#accepted-d196-closed-selectors-25--five-of-six-complete)
now contains ONLY closed /2–/5 outcomes alongside accepted /1: preserved combined
regression1/1/native1099.91s, independent script3/3/native1665.17s,
config2/2/native1984.27s, cloudscript2/2/native1971.30s. Fixed first5rows read
once confirm every runner/tee/accounting/accountingtee exit0; native closed
example lines, UTC boundaries and all eight ended VM PID/start identities are
retained there. These are five invocations/15natural example executions, not a
six-selector or independent-key pass. No global process quiescence is claimed.

All user-data invocations use actual rf4yhz2sdrqkr524p8ji4p9bz8myyclk JSON and
checked4b81/4f37/0e51 script bytes. Preserved regression actual JSON
0njfqkfxz3yxp0hfx2qqs0m8czbdr04z has confirmed defaultSHA
42b37302136d9f76095948ba1fee9125c8bd0fd8d2a47d18cab576908a64c650.
Actual machine673172a73eb65628c26d52c9ffd7a3f16f775a59d65d8ac8345ee599fc13e944
and16RAM/16shm/12CPU/max8 resources match across these closed fixtures, bound
to accepted clean-d196/base9b/lock217f wrapper guards. Primary user-data status/
receipt audits, authoritative wait/ownership and genuine first-start/freshness
effects passed independently; unchanged combined regression asserts its original
key/script effects, transaction handles and start reversibility. No old-pass
relabel or stronger new-primary audit claim is made for the preserved regression.

Public-key /6 remains UNVERIFIED here; parent7016 alone observes that separate
fixture. No live/moving rows, /6 logs/root, proc, CI or parent tool were read.
Only existing evidence records changed; no source/index/history/check/query/
VM/API/guest/control/push/monitor action. Image archive/apt-exit and original503
limits remain unknown, prior failure/recovery/latch provenance remains intact.
Closed-package owner has capacity for a separately released final assembly or
finding; no next task is implied or queued.

### Final current-head local evidence — all six natural PASS

[Complete six-selector receipt](integration-batch.md#final-d196-six-selector-receipt--local-batch-pass)
is finalized in the existing integration record. Original parent7016 EXIT0/all
cells settled; batch02:36:25Z→05:57:41Z. Parent validates exact six unique
planned rows/all24exit fields0; accepted /1–/5 records were reused, only closed
/6 and its sixth row newly read. Natural execution counts7/1/3/2/2/1 total16,
including the independent public-key exactly-once/count assertion, not16unique
behaviors. Public-key1/1 succeeded314.33s; native848.67s/end05:57:40Z,
outer/accounting end05:57:41Z. Both recorded /6 VM identities ended, matching
clean accounting for all six owned fixtures; no global-host/remote-CI claim.

Parent's actual public-key8cf2y37v178hbnyplfwai3cksy2rl1fm JSON/DRVyyd85icnzwvsz8rkwwgaj4c0cslnwfxc
sample has defaultSHAba460a4dc59bb18bfa160b3efd33963684f20ed7a4c77495d30e2c90a2597448.
Actual user-data/regression/public-key identities, shared actualmachine673172a7…,
reviewed scripts/resources and clean-d196/base9b/lock217f wrapper guards are bound
in the receipt; no old-pass/preflight reuse. Normal primary transaction-success
audits before first-start/fresh-reinstall effects, NoCloud/staging/cleanup and
preserved combined key/script assertions remain authoritative. No manual repair.

Reuse parent4984 terminal0 proof at05:59:10.586339Z: local clean exactd196,
coverage2e7ff7b1f29b50536023cabc50007957f4781ea0 + diagnosticsd196 on9b,
canonicalSSH and remotefeatured196/master9b unchanged/ancestor0. Accepted final
four-lane review, full history/messages/diff, no-migration conclusion and docs
fidelity remain linked in the source packet above; no new source review is needed
for this routine evidence. No Git/SSH/check/API/guest/proc/control/push query or
new monitor/collector was run during final assembly.

Remaining limits: root observere45ff594377c4db18e058646c0a146ab reports current
CI46561830269/attempt1/headd196 IN_PROGRESS at05:59:10.203579Z, no CI verdict;
old API/i18n successes are not current results. Integration still requires its
separate approval; no production or deferred NixOS coverage is claimed. Original
503 issuer/image archive/apt-exit remain unknown, and all prior natural failure
versus interruption/recovery/latch/oldSHA provenance is preserved. Session stays
OPEN/active. Final packet complete for lead acceptance/handoff; capacity remains
available for a separately assigned finding, with no next task queued.

### Approved master integration — target prepared only

Lead records user approval: “ok, merge it. then cancel the duplicit CI on master
to save time.” Final exact-d196 CI success, six local selections and final review
are accepted. Implementer prepares only; parent owns the short repository claim,
fresh critical-section checks, normal fast-forward/push/ref proof and release,
then exact duplicate-master CI handling. No claim/merge/push/CI action ran here.

Fresh restricted SSH fetch/ls-remote at2026-12-01T09:20:18.418108Z confirms
master9b913695f58789a5d6cf1e10f2b587e101e696fc/featured196 unchanged.
Exact clean feature/two commits/coverage and final trees/full diff/messages match
the retained reviewed packet; no migrations or obsolete update stream.
`dev-session worktree capture-comparison 2026-11-30-vps-deployment-test-split vpsadmin --as-is`
terminated0, capturing base9b..headd196 before integration.

New target:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-30-vps-deployment-test-split/vpsadmin-master-target-20261201T0920Z`.
ONE `git worktree add --detach ... refs/remotes/origin/master` ran inside declared
`nix develop .#vpsadmin`, terminal0 at09:21:18.975013Z. Target is detached at9b,
index/worktree clean; feature remains untouched atd196. Existing Overcommit0.76.0
configuration approval verified in feature AND target; executable post-checkout,
post-merge/pre-push hooks active. No signing/config rewrite/bypass or refusal.
Receipts: `integration-preparation-refs.json`, `integration-target-create-start.json`,
`integration-target-create.log`, `integration-target-create-result.json`.

Parent command sequence from this target, under its independently verified held
repository claim: fresh exact feature/target/SSH refs and cleanliness guards;
`nix develop .#vpsadmin --command git merge --ff-only d196778abd5f9a4c3b21761dc38e22cba82c46c9`;
inspect actual hook output/effects (post-merge hook failure can coexist with Git0),
then `nix develop .#vpsadmin --command git push origin HEAD:refs/heads/master`;
fresh SSH ls-remote/restrictedfetch proof of master/featured196 and clean target,
then immediate claim release/verification before CI or records. Drift/refusal/
uncertainty requires reconciliation, not blind retry/rebase. No integration,
cleanup or new CI result is claimed by this preparation; session stays open.
