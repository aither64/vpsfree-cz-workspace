# Deployment test split: planning recommendation

Status: lifecycle design accepted by lead; implementation sequence added for
planning acceptance. Owned by architect0. Supersedes the earlier
standalone-deployment-first recommendation. Application work awaits later user
direction.
No application changes, tests, builds, worktree creation, commits or deployment
were performed. This is a planning brief, not an implemented documentation
deliverable. Runtime feasibility remains unverified.

## Recommendation and scope

Replace `vps/deploy-public-key-and-user-data` with:

- `vps/public-key`: preserve the existing SSH-key scenario and assertions.
- `vps/user-data`: use the existing `testScripts` interface for `script`,
  `cloudinit-config`, `cloudinit-script`, and, subject to fixture feasibility,
  `nixos-configuration`, `nixos-flake-configuration`, `nixos-flake-uri`.

Each format script must contain two primary, isolated lifecycle examples:
**create with attached user data → first start/configuration → exact effect**,
and **reinstall with attached user data → first start/configuration → exact
fresh effect**. Use ordinary API operations, with user data attached before the
operation starts. A standalone deploy followed by restart does not satisfy either
case. Existing standalone deployment/staging assertions remain secondary
regressions. All six formats are explicit below; NixOS is conditional on a viable
fixture and must not be reported as covered before both lifecycle cases pass.

The requested scope is test splitting and coverage. It does not include product
changes, a distro census, a new image-building framework, or changes to the
existing reinstall regression.

## Sources inspected

All vpsAdmin references below are at
`31586a347d3d99ef75c0fc980b5a8633058f80c1`, the locally available
`refs/remotes/origin/master` at inspection; no freshness fetch was performed.
Runner and image references are at its locked vpsAdminOS input,
`e9d55bada43c888ae91139d549d156a0831817de` (`flake.lock:134-154`). Sources were
read from canonical bare repositories, without entering peer worktrees.

- `tests/suite/vps/deploy-public-key-and-user-data.nix:36-138`: bootstrap,
  running Debian VPS, key deployment/count and script staging assertions.
- `tests/suite/vps/reinstall-with-user-data-and-keys.nix:93-148`: neighboring
  script execution sentinel after reinstall; retain this separate regression.
- `api/models/vps_user_data.rb:4-18`: the complete six-format list.
- `api/models/os_template.rb:43-59`: support flags and NixOS-only apply decision.
- `api/db/seeds/test.nix:194-217`: Debian, Ubuntu, Alpine and Fedora templates;
  Debian id 1 enables both script and cloud-init. No seeded NixOS template.
- `libnodectld/lib/nodectld/vps_user_data/{script,cloud_init,nixos}.rb`: actual
  deploy/apply behavior, detailed below.
- `tests/all-tests.nix:113-121`, `tests/make-test.nix:7-34`,
  `tests/suite/webui.nix:4959-4979`: registration and existing named scripts.
- Pinned runner `test-runner/lib/test-runner/test_script_list.rb:27-61`,
  `cli/app.rb:46-124`, `test_evaluator.rb:67-89,100-129,589-624`: selection and
  shared machine lifetime.

## Coverage matrix

| Format / subset under `vps/user-data` | Supported fixture | Create → first start/configuration | Reinstall → first start/configuration |
| --- | --- | --- | --- |
| `script` / `#script` | Seeded Debian, `enable_script=true` | Attach shebang script at creation; first boot writes the exact create token, optionally including `VPSADMIN_VPS_ID`; assert wrapper/service cleanup | Reinstall an independently prepared running VPS with a new script token; first boot writes the new token and removes old-only evidence |
| `cloudinit_config` / `#cloudinit-config` | Seeded Debian, `enable_cloud_init=true` | Attach `#cloud-config` with `write_files`; first boot produces the exact create token and completes cloud-init | Attach fresh config to reinstall; first boot produces the new token despite the previous instance's cloud-init state; no manual cloud-init reset |
| `cloudinit_script` / `#cloudinit-script` | Same Debian support flag | Attach shebang payload at creation; first boot executes it and writes the exact create token | Reinstall with a different script token; first boot executes the new payload, with old-only evidence absent |
| `nixos_configuration` / `#nixos-configuration` | Test-local NixOS template and compatible image | Create with config; deploy → start → ApplyUserData activates the exact create token, e.g. via `environment.etc` | Reinstall with fresh config; deploy → start → ApplyUserData activates the new token and removes old-only configuration evidence |
| `nixos_flake_configuration` / `#nixos-flake-configuration` | Same, plus compatible pinned flake inputs and `nixosConfigurations.vps` | Create with flake content; apply switches `/etc/vpsadmin-nixos#vps`; assert exact activated create token | Reinstall with fresh flake content; apply activates its new token and removes old-only evidence |
| `nixos_flake_uri` / `#nixos-flake-uri` | Same, plus deterministic flake fixture resolvable after image replacement | Create with URI; apply activates the referenced configuration; assert exact create token | Reinstall with a URI/configuration yielding a different token; apply must activate that fresh configuration, with old-only evidence absent |

The independent `vps/public-key` test retains a completed chain containing
`vps_deploy_public_key` and exactly one occurrence of the requested key in root's
authorized_keys on the running guest. The existing single deploy request does
not prove repeated-deploy idempotence or successful SSH authentication.

## Lifecycle isolation and assertions

Each format's create example uses its own new VPS, user-data record and unique
token. Supply `vps_user_data` in the normal create request with startup enabled;
wait for chain completion, the expected deploy/start transactions and the exact
guest effect. Include ApplyUserData for NixOS. Configuration must succeed during
this initial lifecycle, without a repair restart, manually invoking the script,
calling cloud-init directly or running nixos-rebuild from the test.

The reinstall example prepares a separate VPS rather than depending on the
create example. Establish and verify an old payload/configuration effect on that
VPS, then reinstall the running VPS through the normal API with a new user-data
record and fresh token/configuration. At the same assertion path require exact
new content, assert the old token is absent, and check an old-only marker has
gone and a new-only marker exists. Leave those checks to the real reinstall and
configuration path: do not manually delete markers or clean cloud-init state.
The URI case must change the effective referenced configuration; reusing an
unchanged URI/configuration cannot demonstrate fresh application. Its fixture
must remain resolvable after the old root filesystem is replaced.

Wait for the reinstall chain and expected reinstall/deploy/start handles, plus
apply for NixOS, and independently wait for the exact effect. Chain completion
alone is insufficient for asynchronous first-boot services. Match complete
contents rather than a substring that could pass on stale data. Keep payloads
small and deterministic; new tokens distinguish both operations and formats.

Preserve `vps/reinstall-with-user-data-and-keys` unchanged as the combined
operation regression. It also checks auto-add key redeployment, the reinstall,
key-deploy, user-data-deploy and start handles, and start transaction
`reversible == 2` (`reinstall-with-user-data-and-keys.nix:105-148`). Those
assertions must not disappear merely because the new format matrix overlaps its
script-effect check.

Script details: `script.rb:7-40,64-89` installs an executable wrapper/payload
and systemd unit on Debian. The wrapper exports the VPS ID, logs output and
removes its installed files after execution. Cloud-init details:
`cloud_init.rb:13-32,35-72,85-86,114-115` installs through `ct runscript` with
network enabled, writes NoCloud seed files and disables cloud-init network
management; script format additionally gets mode 0755. Do not assert an
invented config-file mode. Preserve the old wrapper-reference and exact payload
staging checks in a separate secondary standalone example within `#script`,
using its own running VPS so boot-time cleanup cannot race the inspection.
NoCloud payload/metadata,
network-disable configuration and executable script mode provide secondary
checks alongside lifecycle effects; staging never replaces those effects.

Support is template-specific: `script` depends on `enable_script`, both cloud
formats on `enable_cloud_init`, and all `nixos_*` formats on distribution
`nixos`. NixOS formats on seeded Debian are unsupported. Script/cloud-init on a
NixOS image are not established by NixOS format support. Direct chain helpers
bypass the public endpoint's support check, so they cannot prove unsupported
input rejection (`remote-common.nix:427-436` versus
`api/lib/vpsadmin/api/resources/vps_user_data.rb:165-178`). No new negative API
test matrix is needed for this bounded split.

## NixOS feasibility and apply boundary

NixOS is feasible in principle, with a larger fixture cost than Debian.
The pinned OS contains `image-scripts/images/nixos-26.05/{config,build}.sh`
and a container flake exporting `nixosConfigurations.vps`
(`os/lib/nixos-container/template-flake.nix:49-60`). This establishes image
source support, not published-image availability or a passing test.

Minimum prerequisites for releasing its coverage:

1. A test-local OS family/template with distribution `nixos`, a concrete
   available image tuple, and appropriate image configuration. Avoid changing
   global seeds just for this case. The existing `create_vps` helper hardcodes
   template 1 and 1024 MiB (`remote-common.nix:340-369`); use a narrowly scoped
   fixture helper or explicit creation parameters for NixOS.
2. A small compatible configuration retaining container boot/network settings,
   with a unique observable sentinel. Flake content must supply `#vps`; URI
   content must resolve to a deterministic fixture. Verify guest Nix tooling,
   input availability/cache/network, memory and disk before claiming feasibility.
3. Exercise both existing create and reinstall boundaries, which append deploy,
   start the VPS and then append `ApplyUserData`. References:
   `api/models/transaction_chains/vps/create.rb:274-284` and
   `reinstall.rb:26-45`. These are the correct primary flows, with distinct
   tokens/configurations for each lifecycle example. NixOS apply can force start
   even when create requests `start=false`; use normal startup rather than
   treating stopped staging as the main contract. The current standalone chain
   only appends deploy (`deploy_user_data.rb:5-10`). A reboot alone does not apply
   NixOS user data.

If these prerequisites need broad infrastructure work, defer the NixOS subset
and explicitly describe the resulting coverage as the three Debian formats.
Do not silently skip NixOS failures or add production behavior changes to make
the coverage appear complete.

Production behavior to flag separately: standalone NixOS deploy does not apply
configuration, and URI deploy does nothing (`nixos.rb:7-19`). Also, its apply
command pipes rebuild output through `tee` without an explicit pipeline failure
guard (`nixos.rb:25-36`), so transaction success alone is insufficient evidence
of activation. The proposed sentinel catches ineffective application without
changing this handler in the test-split task.

## Files, helpers and ownership

For a later implementation, one implementer selected by the lead should own the
cohesive split: replace the combined file with
`tests/suite/vps/public-key.nix` and
`tests/suite/vps/user-data.nix`, update `tests/all-tests.nix`, and add
selection examples to `tests/README.md`. Reuse existing `remote-common.nix`
helpers; keep user-data bootstrap/payload helpers local to the new user-data
definition. Existing create helper parameters do not accept attached user data;
use a small local helper around the ordinary API create request rather than
following creation with standalone deployment. Reuse the existing reinstall
operation path with attached user data. Do not extract or refactor the broad
storage helper library.

Named scripts share VMs and database state when selected together; they are not
fresh clusters. Keep `testScriptJobs=1`, make the pool bootstrap idempotent for
the exact node/filesystem, and give each format/lifecycle example its own VPS
and sentinel. Each subset must bootstrap correctly when run alone and neither
lifecycle example may depend on the other. Stop its guest after
assertions so aggregate runs do not accumulate unnecessary memory usage. Existing
`create_pool` always creates a pool (`remote-common.nix:323-337`); concatenating
the old setup unchanged into every script would be unsafe.

Use metadata names `vps-public-key` and `vps-user-data`. These derive `vps`, and
the user-data name derives `vps-user-data`; the renamed tests no longer match
the existing `vps-basic` operation-name expression. Add explicit matching for
these two names to preserve their `vps-basic` selection
(`tests/ci-tags.nix:129-147`). Existing
`tests/ci-selection.yml:245-256` covers `tests/suite/vps/*.nix`; registration and
shared helper/tag edits select full CI through lines 32-59. Validate and adjust
selection rules/tests for renamed paths as required; no runner extension is
needed. No compatibility alias is proposed for the removed combined name;
update repository callers and document the replacement selectors.

Settled release boundary: public-key split and both create/reinstall first-start
cases for each of the three Debian formats. Staging-only results do not meet it.
Runtime package/network availability remains a verification dependency. NixOS
fixture/application work is conditional and must not block the independent split.
No implementer is assigned or released by this planning document; lead owns that
decision and any consequential scope change.

## Implementation sequence and package boundary

This sequence is a future execution plan, not an assignment or authorization to
start implementation. After user direction, the lead selects one implementer
with confirmed capacity to own the complete package through checks, commits,
review fixes and verification evidence. Architect0 resolves design questions;
the lead accepts scope and results. Use the existing repository procedures and
Nix environment when execution begins.

| Step / dependency | Owned files or work | Acceptance and evidence |
| --- | --- | --- |
| 1. Prepare after implementation direction | Fresh vpsAdmin source, session feature branch/worktree and required hooks; lead owns tracking | Fetch and record exact base/head and locked vpsAdminOS input. Compare relevant contracts with the inspected revisions above; report material drift before changing the accepted design. Confirm clean ownership and preserve unrelated work. No default-branch integration. |
| 2. Split and scaffold after baseline check | Replace combined definition with `tests/suite/vps/public-key.nix` and `user-data.nix`; update `tests/all-tests.nix`, `tests/ci-tags.nix`, and affected selection expectations | `vps/public-key` preserves the key chain/count assertions. User-data uses existing named scripts, local bootstrap/helpers and sequential execution. Explicitly preserve `vps-basic` for both renamed metadata names; preserve `vps-user-data`. Retain script staging as a secondary example. Scaffold is intermediate work, not a ready deliverable. |
| 3. Complete mandatory Debian coverage after scaffold | `user-data.nix`: `script`, `cloudinit-config`, `cloudinit-script` | Each script independently performs create with attached user data and reinstall with fresh attached user data, verifying exact first-start effects. Reinstall owns its baseline VPS and proves new-token/new-marker effects with old-only evidence absent. No manual execution, repair restart or cloud-init reset. Record the example/assertion inventory. |
| 4. Bounded NixOS feasibility gate, then conditional coverage | `user-data.nix` plus only small test-local fixture files if needed; no global seed or image-framework expansion | Attempt to establish the concrete image/template, compatible config, deterministic available inputs/URI and resource prerequisites already listed. Record the image tuple/input identities and evidence, or the specific unavailable/incompatible prerequisite and affected formats. On a viable fixture, add the three format scripts with both create/reinstall deploy → start → ApplyUserData effects. URI fixtures must remain resolvable after reinstall. |
| 5. Reconcile selection/docs after coverage scope settles | `tests/README.md`, registration/tags, `tests/ci-selection.yml` and `tests/ci-selection-test.rb` where rules or expectations need changes | Document actual selectors and conditional limits. Check old-name callers, retained broad CI coverage and unchanged `reinstall-with-user-data-and-keys` operation assertions. No new selector framework or broad `remote-common.nix` refactor. Supply changed-file inventory and coverage/selection mapping. |
| 6. Commit/check, review, then long verification | Implementer's owned feature branch and check evidence; lead invokes independent review | Finish intended commits and pass quick checks below; provide exact base/head, complete history, no-migration conclusion and known limits. Independent final review precedes monitored long tests. Run each implemented format independently and then aggregate user-data, plus public-key and the preserved reinstall/key regression. Report commands, revision, results/log locations and remaining gaps. |

All source edits share one implementer and one sequential index/commit window;
no competing packages edit registration, tags, fixtures or helpers. Steps 2–3
form the minimum complete implementation. NixOS feasibility is attempted, but a
specific unresolved fixture prerequisite does not invalidate the Debian work.
Report the blocker to the lead and record it explicitly rather than silently
skipping, weakening assertions, or expanding infrastructure scope. Do not add
placeholder, pending or known-unusable NixOS scripts to default registration.
Register only complete scripts with established fixture prerequisites; runtime
success remains to be demonstrated after final review. If long verification
reveals an unmet prerequisite, diagnose it within this package and return a
specific blocker instead of leaving an apparent passing or usable selector.

Keep commits coherent: first the split, complete Debian lifecycle coverage and
their registration/tags/docs; then NixOS fixture/scripts and corresponding docs
if feasible. Fold caused follow-up fixes into their logical change before final
review. Intermediate scaffolding is not an independent published deliverable.
The implementer owns required hooks, source checks, evidence and review fixes;
the monitor observes long checks under its existing workflow. Any substantive
post-review fix follows the required affected review/check process. No deployment
is needed or planned; integration remains outside this implementation package.

## Commands and verification plan

Proposed commands, derived from the pinned runner; not executed this turn:

```sh
./test-runner.sh ls vps/public-key
./test-runner.sh ls 'vps/user-data#*'
./test-runner.sh test vps/public-key
./test-runner.sh test 'vps/user-data#script'
./test-runner.sh test 'vps/user-data#cloudinit-config'
./test-runner.sh test 'vps/user-data#cloudinit-script'
./test-runner.sh test 'vps/user-data#nixos-configuration'       # conditional fixture
./test-runner.sh test 'vps/user-data#nixos-flake-configuration' # conditional fixture
./test-runner.sh test 'vps/user-data#nixos-flake-uri'           # conditional fixture
./test-runner.sh test 'vps/user-data#nixos-*'                  # all NixOS formats
./test-runner.sh test 'vps/user-data#*'
./test-runner.sh ls --filter 'tag=ci && tag=vps-user-data'
```

The bare path `vps/user-data` is invalid for multiple scripts: the pinned
runner requires choosing one or using `#*`. It accepts one path pattern, including
quoted globs, and metadata tag filters. It exposes no CLI RSpec-example selector,
so each selected format runs its create and reinstall examples together (plus
any secondary staging regression in that script). Existing multi-script support
is sufficient; no selector mechanism is added.

Later quick checks: declared Nix/Ruby hooks as applicable, Nix parsing and
evaluation of the new definitions, inspection of generated Ruby scripts for
syntax, `ruby tests/ci-selection-test.rb` in the repository environment, and the
listing commands above. Confirm old-name removal and preservation of every old
assertion, including the existing combined reinstall regression. Check that every
implemented format has isolated create/reinstall examples, fresh tokens and
normal first-start behavior. Final independent review follows intended commits
and quick checks, before the long integration runs.

Long checks: run public-key and each implemented subset independently, then one
aggregate user-data run to detect shared-state conflicts. Each format run must
report both lifecycle examples passing, including proof of a fresh effect after
reinstall. The preserved combined reinstall/key regression remains in the relevant
verification selection. Use the existing monitor workflow. These are Nix builds
plus two VM boots and guest creation, not quick
unit tests. Node defaults are 8192 MiB/4 CPUs plus a services VM
(`tests/machines/cluster/mk-cluster.nix:6-7,55-77,91-110`). Cloud-init adds package
network dependencies; NixOS adds rebuild/cache costs for both create and reinstall.
The isolated reinstall baseline also adds guest/configuration work; keep examples
sequential and release guest resources after assertions. No measured duration or
runtime success is available. Diagnose the first failing boundary before another
costly run; stop unexpected local kernel builds under workspace policy.

Acceptance requires the names `vps/public-key` and `vps/user-data`, independent
format selectors, and exact first-start effects from both create and reinstall
with user data attached for every implemented format. Reinstall must prove fresh
configuration rather than accept a prior effect. Preserve the key/script staging
regressions and the operation-specific combined reinstall assertions, verify
aggregate isolation, and state unsupported/unverified NixOS constraints explicitly.
Test-only changes introduce no persisted formats, schemas, API/protocol changes or production deployment
ordering. Recovery is reverting the test changes and using the old selector;
runner-owned disposable test state follows existing cleanup rules. No deployment
or session lifecycle action is proposed.

## Verification reassessment after measured startup cost

At reviewed head `52162b26b4508b68c94a142d08dccc91f0f48929`, the lead reports
public-key passed with clean exit/accounting after a 17-minute invocation;
the next independent script incurred roughly seven more minutes of fresh
VM/bootstrap work. This justifies avoiding duplicate evidence, not relaxing any
acceptance check. Local public-key and the three independent format runs retain
their scope. Successful equivalent CI evidence may supply the other two outcomes:
shared-state user-data aggregation and the unchanged reinstall/key regression.

The selection contract permits this: this head's `.github/workflows/ci.yml:118-190`
previews selectors and runs one filtered invocation with `-f --jobs auto`.
Pinned runner `executor.rb:160-172,550-561,614-648` groups selected scripts by
test and passes the complete group to one evaluator; the previously inspected
evaluator shares VMs/DB between scripts. Cross-test parallelism and fresh disks
at evaluator startup do not remove aggregation. Actual results must still prove:

- Exact run/attempt/head, complete unchanged lock/source graph, effective runner
  and system/test configuration, and matching test JSON derivation/output and
  machine store identities. Existing local user-data JSON output is
  `/nix/store/9dh30y6l42qjb6ypqa3xfyw036vndjsx-os-test-vps-user-data.json`.
  Bind receipts to the actual execution; a later reevaluation is not that proof.
  Live guest-image/package downloads are not pinned by `flake.lock`; do not call
  their identity established if retained receipts do not establish it.
- All three user-data selectors executed together in one successful native test
  attempt with `testScriptJobs=1`, seven successful non-skipped/non-pending
  examples and their real first-start/fresh-reinstall assertions. A union of
  independently retried scripts is not the required aggregate evidence.
- The preserved reinstall/key selector and its actual example passed, retaining
  its operation handles, auto-add key and `reversible == 2` assertions. Preview
  selection or an overall green badge alone is insufficient. Retain successful
  completion/cleanup evidence and reconcile any failed earlier attempt.

As of this reassessment, run `46465046523` attempt 1 is reported in progress;
neither replacement outcome is established. The workflow uploads full test logs
only on failure/cancellation (`ci.yml:192-203`) and always schedules cleanup.
Available job output/native retained receipts must therefore establish the
identities and example results; do not assume success will supply config/input
artifacts. If CI fails, lacks matching aggregate semantics or lacks the required
identity/result evidence, keep the corresponding local check pending.

Root alone owns any schedule change. The original fixed six-command driver
remains unchanged. Replacement requires an explicitly established boundary after
the current selector's terminal result and native cleanup/accounting, before an
unneeded later selector starts; preserve the original execution record and map
unrun local obligations to accepted CI receipts. There is no assumed pause hook
between commands. If such a boundary cannot be safely established, let the
original schedule proceed. Do not interrupt a live selector, silently skip a
command, invent local pass/exit records, or relaunch a check to obtain receipts.
This planning note does not authorize or perform driver/process control.

## Bounded cloud-init failure diagnostics

Lead-reported failure at head `52162b26b4508b68c94a142d08dccc91f0f48929`:
`#cloudinit-config` create failed at 17:53:17Z after the real 900-second effect
wait; create/deploy/start completed and VPS 1 was running. Cause is unknown.
In `tests/suite/vps/user-data.nix:108-150`, cloud-init status is read only after
the effect succeeds; `after(:example)` then stops the guest (159-164). This
explains the evidence gap, not the missing effect.

Owner: implementer0, only `tests/suite/vps/user-data.nix` and its execution
evidence. Dependency: lead accepts original batch/process/VM quiescence and
fence reconciliation before releasing edits/checks or a new run. Retain the
existing serial node object, selector definitions and cleanup ownership.

Add one small best-effort diagnostic helper for cloud-init formats only:

- Invoke it once after the VPS reaches running state, before the effect wait,
  and on a cloud-init effect/status/seed assertion failure before guest cleanup.
  Label output with VPS ID, format, token/lifecycle and snapshot phase. Both
  calls execute inside the owning worker through its existing `node`/`vps_exec`
  transport; no external shell/socket attachment or observer guest query.
- Capture non-blocking `cloud-init status --long` and its exit status, installed
  cloud-init version, and `systemctl show` load/active/substate/result/main-exit
  properties for cloud-init-local, cloud-init, cloud-init-main,
  cloud-init-network, cloud-config and cloud-final services. Missing units,
  unsupported commands and nonzero status are evidence, not helper failure.
- Include a bounded current-boot journal tail for those units (for example the
  last 120 lines), available cloud-init status/result JSON and a short
  ds-identify log tail. Keep output in existing native test logs; no new artifact
  framework, service, selector or unbounded log dump. Use the existing transport
  command bound; do not add `status --wait` to the diagnostic snapshot.
- Preserve the original assertion/timeout exception and backtrace. Diagnostic
  command errors must be logged without replacing it or preventing existing
  cleanup. Any command-success wrapper is restricted to evidence collection;
  it must never hide failures in the functional checks.

Keep the full existing effect wait and all exact content, marker freshness,
cloud-init completion, seed and create/reinstall first-start assertions. No
install/enable/reset, manual payload execution, restart, repair boot or product
change is included. Early snapshots expose already-visible errors promptly.
There is not yet evidence for a safe automatic early-failure predicate: nonzero
CLI status, absent status files/units, inactive units and not-run/running states
must not be treated as definitive failure during boot. Do not add a shortened
deadline or fail-fast parser in this diagnostic-only change. A later proposal
would need proven terminal failure for this boot/lifecycle and must escape the
retrying wait rather than repeatedly swallowing that failure.

Acceptance/quick checks: generated Nix and Ruby parse/format/DSL registration
checks for the changed definition; inspect unchanged assertions/deadlines and
that both lifecycle failure paths collect evidence before stop. Confirm helper
failures retain the original exception and cleanup. Commit the bounded change
with required hooks and provide exact head/diff/check results for lead-owned
affected independent review. The smallest faithful next monitored run is only
`./test-runner.sh test 'vps/user-data#cloudinit-config'`, using the existing two
create/reinstall examples. It must reveal guest status/journal evidence or pass
the real effects; do not relaunch the six-command batch or invent example
selection. Diagnose the resulting evidence before another expensive attempt.

Public-key and script successes remain evidence at their tested head/scope;
later checks remain pending. No production root cause, cloud-init fix or new-head
runtime success is established by this brief. Root alone releases execution,
review and monitoring after recovery acceptance; this note performs none of them.

## Cloud-init fixture connectivity correction

At `cf7e04ac4ecf474c34657f2d0ba8386959380bdc`, retained evidence reported by the
lead proves the cloud-init installer exited 100 after apt could not resolve
`security.debian.org` / `ftp.cz.debian.org`. This does not by itself prove a DNS
server fault. Bounded source tracing establishes a missing fixture prerequisite:
`--run-container --network` configures the container's existing network; it does
not allocate a temporary Internet address. At pinned OS
`e9d55bada43c888ae91139d549d156a0831817de`, `container_control/transient_network.rb:41`
uses `NetConfig.create(ct)`, and `net_config.rb:36-62` adds addresses from the
configured interfaces and skips a routed family's default route when it has no
address. The current create fixture requests zero addresses in every family.

An existing egress recipe is available, so no new networking framework is needed:
`tests/configs/vpsadminos/base.nix:31-35` enables static networking, lxcbr and
conntrack with resolver `10.0.2.3`; `os/modules/tasks/network-interfaces.nix:343-345`
adds outbound `eth0` masquerade, and `os/modules/config/runit.nix:31-33` enables
forwarding. The vpsAdmin cluster already has QEMU user networking on that
interface (`tests/machines/cluster/mk-cluster.nix:64-77`). Use this existing
fixture resolver rather than assuming the globally seeded `8.8.8.8` is broken.

Settled narrow correction for implementer0, after lead accepts runtime recovery:

1. Change only `tests/suite/vps/user-data.nix` plus its evidence. Add a small
   idempotent test-local setup before any cloud-init VPS create, following the
   existing Network/LocationNetwork/IpAddress recipe in
   `tests/suite/network/common.nix:123-187`. Use the test node's location directly
   rather than requiring an already-created VPS. Seed a private-access VPS
   network, for example `203.0.113.0/24`, managed/enabled, split `/32`, with its
   primary location and `autopick=true` location link. Register four unassigned
   `/32` addresses (`203.0.113.10`–`.13`) through `IpAddress.register`, enough for
   both formats' two independent VPSes in an aggregate run. Registration creates
   host addresses (`api/models/ip_address.rb:151-155`), whose `auto_add` default
   is true (`api/db/schema.rb:503-505`). Preserve already assigned records on
   shared bootstrap; never reset/reassign addresses to manufacture availability.
2. Create/reuse a test-local IPv4 DnsResolver for `10.0.2.3`, valid for that
   location, without changing global resolver/seed records. For cloud formats
   only, pass its ID as `dns_resolver` and request `ipv4_private: 1`, keeping
   `ipv4: 0`, `ipv6: 0`, attached user data and `start: true`. `VPS::Create`
   accepts those inputs (`resources/vps.rb:258-289`); its chain creates the
   routed interface, allocates routes/host addresses and sets DNS before
   deploying user data (`transaction_chains/vps/create.rb:192-281`).
   `Ip::Allocate.selection_for:13-23` maps private allocation to this network
   role. Keep plain-script/public-key fixtures unchanged.
3. Use the same setup for `cloudinit_config` and `cloudinit_script`. The
   independently created reinstall baseline obtains its address/resolver before
   its first deployment; normal reinstall then retains the VPS configuration.
   Reinstall accepts template/user-data inputs, not fresh IP-allocation counts
   (`resources/vps.rb:854-878`). Do not attach networking after create, overwrite
   guest resolv.conf, manually install cloud-init or run a repair start. Preserve
   every first-start, fresh-token/marker, seed and diagnostic assertion/deadline.

Quick checks: required formatting/hooks, generated Ruby syntax/DSL registration
and config evaluation; verify the existing node networking defaults above remain
effective, fixture records satisfy normal allocation, and create requests carry
the intended cloud-only parameters. No broad helper/seed/OS/handler edits.
Commit and obtain lead-owned affected review before the smallest focused runtime
check: `vps/user-data#cloudinit-config`. Require the actual installer transaction
to succeed and both create/reinstall payload effects to pass; a completed overall
chain or Start transaction alone does not establish successful installation.
Then verify `#cloudinit-script` and aggregate pool/address reuse under the
existing remaining-check plan, reusing only evidence with valid input identity.
Retain worker diagnostics if resolution still fails; report the concrete next
route/resolver/upstream gap rather than adding speculative infrastructure.

Recovery is reverting this test fixture correction and preserving failed-run
evidence; disposable VM state remains runner-owned. No production deployment,
product fix or NixOS expansion is part of this correction. Source evidence now
supports the missing pre-install address/route prerequisite; live success of the
existing NAT/DNS path and installation remains to be demonstrated by the focused
test. No runtime operations were performed during this design check.

## Bounded baseline refresh: packaged MIME dependencies

Source-only assessment of upstream `9b913695f58789a5d6cf1e10f2b587e101e696fc`
on `31586a347d3d99ef75c0fc980b5a8633058f80c1`: its six changed paths are
`packages/{api,client,download-mounter}/{Gemfile.lock,gemset.nix}`. They update
only `mime-types` 3.7.0 → 3.7.1 and `mime-types-data` 3.2026.1103 →
3.2026.1129, with matching gemset hashes. No application, fixture, handler,
flake-input or migration source changes are present in this upstream commit.

These are real runtime input changes. `packages/api/common.nix:13-18` supplies
the bundle shared by API and supervisor (`api.nix:9`, `supervisor.nix:9`).
`packages/client/default.nix:12-17,44-46` supplies the client used by the test
wrapper (`tests/configs/nixos/vpsadmin-services.nix:57-58`); the API module
defaults to the packaged API (`nixos/modules/vpsadmin/api/default.nix:54-58`).
The download-mounter has its own changed bundle, but is disabled in this fixture
(`tests/configs/nixos/vpsadmin-services.nix:557-562`). These references are at
the new upstream revision. No separate download-mounter runtime campaign is
justified for this test-only branch.

The frozen old-base focused run remains useful evidence about the connectivity
fixture and actual first-start effects at its recorded inputs. The upstream
update does not invalidate that diagnostic value or require an immediate
interruption. It cannot establish runtime acceptance of the refreshed branch:
API/client dependency identities change. Root alone decides the active run's
timing and accepts native quiescence; no active-run inspection or control is
part of this assessment.

Minimal later boundary for implementer0 and lead:

1. After accepted quiescence, record the full old base/head/two-commit range and
   accepted fold/tree proof, refresh the target, and rebase the two commits.
   Preserve hooks and existing review receipts. Compare old/new ranges and
   feature blobs; the old-head/new-head tree delta should be exactly the six
   upstream package files. Whole-tree equality with the old head is not expected.
   Record no migrations and no restored obsolete history. Conflicts or any extra
   delta return to the lead for an affected-scope assessment.
2. Run the existing bounded quick-check set on the refreshed head: required
   hooks, Nix parse/config evaluation, generated Ruby syntax/DSL registration,
   CI-selection tests and actual selector listings. Retain generated test and
   machine/package derivation identities with the new source/input graph.
   Unchanged source-only results may be reused with matching content/tool inputs;
   do not infer unchanged node or test store paths without the later evaluation.
   No broad unit-suite expansion or HaveAPI-specific check is required solely
   by these MIME dependency updates.
3. Lead may retain the accepted independent review through the installed
   certified-equivalence workflow only with its schema-1 receipt and independent
   final-tree reconstruction, binding original reviewer/decision, repository,
   target, old/new ranges and migration conclusion. Range-diff alone is not that
   certificate. If this proof is unavailable, obtain narrow affected
   baseline/history review; substantive changes/conflicts need applicable lanes.
4. Final runtime acceptance uses the refreshed inputs for all six outcomes:
   public-key, the three independent Debian formats, shared-state user-data
   aggregation, and the preserved reinstall/key regression. Keep old successes
   scoped to their tested inputs. CI substitution still requires actual matching
   input/derivation and executed-selector/example receipts under the earlier
   reassessment; otherwise the local checks remain pending. Publication follows
   the refreshed checks/review process, with no deployment or default merge.

Remaining proof is the actual clean rebase/equivalence, refreshed derivations and
runtime results. None was executed or inferred here; the NixOS gate is unchanged.

Settled clarification on evidence scope: omit a full old package/test graph.
Preserve the existing scoped old Git, lock, feature-blob, user-data preflight and
actual `zd0` receipts; no old VM pass is reused for final acceptance. Prove both
per-commit and combined feature patch/blob equality after rebase, and independently
reconstruct the final tree using exactly the six upstream blobs. Retain the narrow
baseline/history review instead of extending certification machinery.

Collect only the current source, relevant package, test and machine identities
needed to bind forthcoming actual runtime receipts, plus current quick checks,
hooks and selector listings. The owner's small contextual-JSON probe must not
grow into per-field context recovery or a certification/monitoring subsystem.
Do not use `readFile` on an exported JSON derivation in a way that forces VM-image
builds. Existing proof obligations remain; redundant old-input collection does not.
The continuation contracts are settled and do not depend on this note's timing.
Next milestone: refreshed published head, then one focused DNS/install run under
lead-owned runtime control. All six final runtime outcomes above remain required.

## Runtime completion after the shared unlock guard

Settled from the lead's supplied receipts, without new source/runtime inspection:
coverage commit `c1dff961615ccc0fcdaa4dcd39db1bfe6a15e9e1` and diagnostic head
`9eee57542aa7d916ecbc6101935bbc6b3a4821b5` remain on the same `9b913695f` base.
The only old-`138` to new source delta is the local unlock guard, changing all
three generated user-data scripts. Old independent passes remain evidence at
their original head. The failed aggregate established a shared-setup defect;
its four passing cloud examples do not constitute a passing aggregate. The
preserved reinstall/key regression has not run. Callback reproduction and quick
checks support the fix but do not replace the required guest outcomes.

After affected review and the ordinary publication boundary, implementer0
prepares existing wrappers and the parent launches these checks serially:

| Order | Selector passed to `./test-runner.sh test` | Required outcome |
| --- | --- | --- |
| 1 | `vps/user-data#*` | All three scripts share one evaluator/VM state with `testScriptJobs=1`; all seven examples pass, including bootstrap through the formerly failing transition. |
| 2 | `vps/reinstall-with-user-data-and-keys` | The previously unrun operation-specific regression passes with its preserved assertions. |
| 3–5 | `vps/user-data#script`, `vps/user-data#cloudinit-config`, `vps/user-data#cloudinit-script` | Three separate selected invocations pass 3/3, 2/2 and 2/2 respectively, each from its normal fresh evaluator state. |
| Conditional | `vps/public-key` | Reuse only with the actual input-equality proof below; otherwise run on the final head. |

Yes, all three independent selectors need new runtime results under the accepted
exact-input reuse contract: each generated script changed. Aggregate success
does not establish their independent execution, and prior independent passes
cannot be relabelled as new-head results. Preserve ordinary create/reinstall
first-start and fresh-effect assertions, terminal outcomes and native cleanup.
On a failure, reconcile and diagnose that boundary before another costly run;
the parent owns continuation. No additional order permutation or error campaign
is required by this clarification.

Public-key reuse requires retained successful actual execution/cleanup receipts
and a matching current packaged public-key test/script, runner/settings, machine
store identities and relevant package/lock/input identities. Bind this comparison
to the final head while retaining the old result's true tested head; unchanged
source text or a new direct evaluation alone is insufficient. Old actual packaged
`z2dd` / machine `4ccf33...` versus new direct-evaluated `9f25...` is not a
like-for-like comparison and proves neither equality nor an actual runtime-input
change. The forthcoming actual new configuration is still missing. Use existing
receipts and normal wrapper preparation to settle reuse; if proof remains absent
or inputs differ, retain the public-key run rather than expand evidence tooling.
This note does not hold review/publication and adds no source or runtime action.

## Accepted-response boundary after the closed HTTP 503 failure

At `9eee57542aa7d916ecbc6101935bbc6b3a4821b5`, the lead's closed-run receipts
establish acceptance of the plain-script create, then HTTP 503 during the CLI's
completion-metadata request. They establish neither chain/payload failure nor
the 503 issuer. The genuine failure preceded interruption: VPS 3 / chain 8 for
`script-create-f0a3c8d3ef10`, CLI 74.95 seconds, example failure at 01:38:10Z;
native interruption followed at 01:41:32Z and the sole aggregate row ended at
01:41:38Z. Recovery is accepted; later interruption failures are not new payload
verdicts. Existing evidence anchors are
`implementation-evidence.md#final9eee-aggregate-closed-http503-failure-and-bounded-gap`
and `runtime-reconciliation.md#final9eee-aggregate-genuine-first-failure-then-native-stop`.
The lead selected the existing nonblocking CLI mode over a new diagnostic wrapper.
No proxy diagnostics, product fix or fallback collector is included.

Owner: implementer0, only `tests/suite/vps/user-data.nix` and existing evidence.
Add `opts: { block: false }` to primary `create_with_user_data`; replace the
primary reinstall helper call locally with the same normal `vps reinstall` CLI
arguments and this option. Preserve every API parameter, attached data, network,
normal first start and effect/freshness assertion. Assign accepted `@owned_vps`
before the explicit chain wait. Leave staging create, cleanup, the preserved
reinstall/key regression, common helpers, client and diagnostic code unchanged.

Actual supported contract: packaged HaveAPI client 0.32.2 `cli/cli.rb:119-152`
prints the accepted raw response before optional blocking; `:267-269` supports
`--[no-]block`. The nonblocking branch only prints help to stderr
(`cli/action_state.rb:102-109`); the new client constructor is lazy. Existing
`Vpsadminctl` options/building and JSON-prefix parsing
(`tests/runner/extensions/vpsadmin_services.rb:44-123`) therefore retain the
accepted VPS and `_meta.action_state_id`, including mixed captured help text.
No response parser, retry, error rescue or second business request is needed.

The lead accepted these two bounded contracts; this brief is ready for owner
release:

- **Success audit:** `expect_chain_done` already waits for terminal state and
  requires `done` plus expected handles, but only records transaction failures
  (`remote-common.nix:1326-1395`). API ActionState also derives success solely
  from chain state (`api/lib/vpsadmin/api/action_state.rb:40-46`), so CLI waiting
  never proved a successful keep-going installer. Handle 2035 explicitly uses
  `keep_going` (`api/models/transactions/vps/deploy_user_data.rb:1-6`). Add one
  small test-local primary-chain assertion around the existing returned audit
  and rows: required create/reinstall, deploy-user-data and start rows must each
  be executed with `done == 1`, `status == 1`, and have no corresponding failed
  execution/error receipt in the existing `failure_details`. Retain existing
  handle-presence and chain checks. The values come from
  `libnodectld/lib/nodectld/command.rb:145-159`; do not infer installer success
  from a later successful start or payload alone. No common-helper change.
  Reuse `[audit, rows]` already returned by `expect_chain_done`: string-keyed
  rows contain `id`, `handle`, `done` and `status`; `audit[:failure_details]`
  contains existing parsed failure/error output. Check only the required handle
  rows and corresponding failure entries, with no new SQL/API query and no
  mandatory output metadata where a successful transaction legitimately omits it.
  Create requires `Transactions::Vps::Create.t_type`, `vps_deploy_user_data`
  (2035) and `vps_start`; reinstall requires `vps_reinstall`, 2035 and
  `vps_start`, using the existing `tx_types` mapping. Accepted create extraction
  remains `output.fetch('vps')` plus `output.fetch('_meta').fetch('action_state_id')`;
  reinstall retains the existing `action_state_id(output)` extraction and
  `{ 'chain_id' => id }` shape passed to the wait.
- **Wait allowance:** the existing DB wait defaults to 300 seconds. Retained
  whole-example timings do not prove that sufficient for each successful chain;
  the one derived successful create CLI interval of roughly 269 seconds is not
  a complete duration set. Accepted bounded choice: call the existing
  `expect_chain_done(..., timeout: 900)` for these primary operations, transferring
  the runner's existing 900-second blocking-command completion allowance
  (`osvm/lib/osvm/machine.rb:169-174` at pinned OS `e9d55bada43c888ae91139d549d156a0831817de`)
  to the authoritative chain wait after acceptance. Keep shared defaults,
  effect 900, cloud-init status
  180 and diagnostic 60 unchanged. This is the existing helper's bounded polling
  contract, not a new strict wall-clock framework or a guarantee about apt delays.

Before a VM retry, owner quick checks must exercise actual generated scripts,
pinned DSL and real CLI builder/parser across all three formats and both primary
operations: emit `--raw --no-block` only there; parse accepted JSON plus help;
set create ownership before a pending→done chain wait; audit required successful
transactions before effects. Inject a done chain with failed keep-going 2035
(including failed execution output), a failed/missing required handle, and chain
timeout: each must fail before effects, with no second create/reinstall. Inject
genuine initial request failure, wait/transport error and Interrupt and preserve
their normal object/backtrace/control flow. Demonstrate that the real CLI's
optional action-state request is not entered in nonblocking mode; flag-string
inspection alone is insufficient. Verify unchanged parameters, normal returns,
existing cleanup ownership and all functional/deadline assertions together.

Fold this prerequisite into the coverage commit, retaining the unchanged
diagnostic commit separately; preserve hooks,
whole-branch history and affected independent review before runtime. No obsolete
fixup, migration, new monitor or evidence subsystem. Parent owns launch: aggregate
first, preserved regression next, then the three independent selectors and
public-key under the existing exact-input reuse rule. All six final-head outcomes
remain required. Source/review/quick/runtime success and the original 503 cause
are not established by this planning brief.
