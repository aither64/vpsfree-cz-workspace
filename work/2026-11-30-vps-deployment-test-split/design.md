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
