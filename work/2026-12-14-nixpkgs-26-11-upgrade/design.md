# Moving active NixOS and nixpkgs inputs to 26.11

## Scope clarification

The user has already handled vpsAdmin, vpsAdminOS and both configurations
and their porting guides. Limit those repositories to read-only checks.
**A, G2, Z1, Z2 and Z3 are withdrawn.** No new pins, generated files,
commits or channel changes in those projects. The only vpsAdminOS site
configuration here is vpsadminos-org-configuration. Treat that as the
requested vpsadminos-configuration. No downstream package requires new
work in any of those repositories. Keep the composed runtime aligned with the current
host contract and record its remaining upstream dependency below.

The user also corrected the recurring KB storage claim. Charge the
campaign's own incremental demand and evidenced concurrent commitments.
An unrelated sparse file's unused length does not establish a reservation.

## Release contract

Architect0 owns this brief and baseline audit. Each package below has **one**
implementer appointed by the lead in [state.md](state.md), with exclusive
ownership of that package's named project worktree, files, index, hooks,
generated locks, checks, commits and fixes. Release requires lead allocation.
Use this session's branches, fresh remote default bases and local instructions.
Do not modify a default, publish a release, switch a package, activate a
system, change a peer's branch or start a service as part of this design.

Upgrade active 26.05 source selectors under project control. Keep the existing
input names, follows graph, owner, fetch type, stable/unstable split, platform
coverage, public outputs, CLI/API and service contracts. Keep state versions,
persistent formats, migrations, historical records, compatibility tests,
supported rollback targets and unrelated dependencies intact. No database or
protocol transition is intended. Report any required scope change to the lead.
Prior source and lock together recover the previous build. These branches
alone change no running instances. Separate deployment planning must check
actual mixed-version behavior and state before any later activation.

For a direct `nixos-26.05` pin, change its ref to `nixos-26.11` in
`flake.nix` and regenerate only its node with `nix flake update nixpkgs`
unless the package specifies a different owner. Upstream advertised
`ff8c1669a92f2e940794464130164ea73ed8c9a6` on 14 December. Branches
can advance. Verify resolved source version, ref, revision and NAR hash.
Compare old/new locks by semantic input path including follows arrays,
unchanged sibling inputs and the changed upstream's actual nested graph.
Never hand-edit locks or refresh every input as a shortcut.

Quick checks for every package include `git diff --check`, parsing changed Nix,
locked metadata with no lock writes, forcing relevant output derivation paths
and project-required hooks and focused checks. Report exact base, head, branch,
paths, effective pins, evidence per command, failures and gaps, full commit
series and migration conclusion. Keep one final update per logical pin stream.
The lead coordinates feature publication, independent final review after
commits and quick checks, then longer integration checks and CI under the
verification and monitor procedures. Stop unexpected kernel builds. Use
disposable fixtures and no production data. Follow local review/PR rules.

## Independent direct inputs ready for allocation

Each row is a separate package. Each repository defines its own single-node
nixpkgs lock with no upstream project prerequisite. Own only root `flake.nix`
and `flake.lock`. Preserve application source, static content, public outputs
and vendor hashes unless a demonstrated toolchain change requires a correction.
No current version-specific instructions need changing in these three projects.

| Package | Base and old nixpkgs | Acceptance beyond common checks |
| --- | --- | --- |
| B, blog | main `87e0667eb542`, `f3a73bcf5d1c` | Evaluate site and dev shell on both Linux systems. Install/preserve the documented pre-commit hook, run the staged article check. Verify the pinned Hugo/Pagefind pipeline with `nix develop -c bin/check` and `nix build .#site`. Keep both languages, drafts and release guards untouched. Feature CI checks only. |
| C, codex-web | master `aac93d0a3eaa`, `6aefcda9401b` | Evaluate default and generic-source checks. Run `nix flake check --print-build-logs` for packaged Go, protocol coverage and Node contracts. No Codex release, protocol, schema or runtime change. No live server needed. |
| S, vpsfree-sms-gateway | remote default `2026-06-15-vpsadmin-events` at `af7b3fafb780`, `e8210c649915` | Base a new branch on that exact remote default despite the local bare HEAD. Evaluate both Linux package and dev-shell outputs. Run `nix develop -c go test ./...` with fakes and verify `nix build .#default` for both binaries on native Linux. Do not send SMS, use a modem, touch live queues or alter SQLite/callback behavior. |

### D, dev-workspace, ready independently

Own `flake.nix` and `flake.lock` from initial master `200bc3ddca3b`.
See the E and P refresh below for the later default. Move the root
`nixpkgs` (`a5cc6f2c37`) only. Package C is independent because codex-web
is source-only (`flake = false`). Leave Pi's upstream Darwin x64 compatibility
input `nixpkgs-26.05-darwin` and unstable Node path, llm-agents, pinned
Codex and all host/test state versions intact. Do not select or activate a
runtime. Preserve journals, manifests, authority, namespace, cluster state and
old/new profile recovery. Keep existing application/host deployment boundaries.
Force default, package check, host-module, Pi worker and example NixOS toplevel
derivations, then focused package checks per AGENTS. After review, exercise
`nix flake check --print-build-logs` including disposable NixOS VM coverage,
or document the matching CI coverage. Report published SHA for consumers.

**D correction after feature CI at `467ad2a`.** Extend D's exclusive
scope to `nix/tests/session-creation.nix`. Remove only the obsolete
`options.driver` override and its obsolete explanation. The
[26.11 driver configuration](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/lib/testing/driver-configuration.nix#L100)
already writes `config.testScriptString` with `hostPkgs.writeText`.
[The driver](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/lib/testing/driver.nix#L72-L107)
reads that store file for ty and Ruff and copies it to `$out/test-script`.
The former testScript attribute is now passthru. The writer uses structured attributes.
Keep `runNixOSTest`, the full script bytes, both VM variants, lint, type
checks, all assertions and the separate extended package. Do not patch the
new driver's shell text or turn off checks.

Force both `checks.x86_64-linux.session-creation` and
`packages.x86_64-linux.session-creation-extended` derivations and their
drivers. Inspect the script store path and size, check unchanged test
definition, run the no-build flake check and existing separation check.
After review verify the actual smoke VM on the corrected head. Ensure the
extended driver's script exceeds the single environment-entry limit where
expected and compare its installed script hash/length with the evaluated
script, including type and lint results. Record separate extended VM
coverage if run. Full flake checks omit the extended package. Supersede
`467ad2a` with the corrected tested published revision for standalone E.
No host or deployment changes.

**D, driver type checking after `e164415`.** The corrected flake
evaluated. [Smoke job 151762825083](https://github.com/aither64/dev-workspace/actions/runs/49320694832/job/151762825083)
then reached the upstream driver type checker. The two
`machine.copy_from_vm` calls at the end of the session creation fixture
use a deprecated alias. The [pinned wrapper](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1039-L1041)
delegates directly to `copy_from_machine(source, target_dir)`. Replace
only the deprecated method name, preserving both argument lists,
`finally` execution, diagnostic evidence, exceptions and both modes.
This is the sole script change justified by this failure.

Inspect the other VM fixtures for this API break. Equivalent direct
aliases proven deprecated by the pinned driver may be updated in
`nix/tests/{host-module-idempotency,pi-runtime-host,session-archive-lifecycle,session-recovery-boot}.nix`
only where used. Report any changed semantics separately. Check the
six generated scripts with the driver's actual prelude, machine hints,
pinned ty and Ruff settings, or exercise the exact driver derivations.
Retain existing warning policies. Verify the actual smoke job after
review and use the corrected published D revision for E. A type check
alone does not confirm VM execution.

**D, Go test compatibility after `e164415`.** The Essential application
contracts job also failed. The portal declares Go 1.24.0 and
`sync.WaitGroup.Go` arrived in 1.25. Limit this fix to
`portal/internal/maintenance/performance_test.go` and
`portal/internal/teamruntime/roster_cache_test.go`. Use the existing
`maintenance/controller_test.go` pattern. Call `wg.Add(1)` before
launching each goroutine and defer `wg.Done()` as its first statement.
Keep `wg.Wait()` after the loop. Retain all four concurrent workers,
ten iterations, distinct per-iteration stores in the maintenance test,
shared roster store in the other, caller mutations, error paths and
assertions. No production changes, module or dependency updates,
serialization, skipped checks or vet suppression.

Check gofmt, the two packages with `go test -mod=readonly` in the
flake shell from `portal/`, and repeat `TestMaintenanceConcurrentWireReplacement`
and `TestRosterCacheConcurrentUpdates` with the race detector when
available. Inspect the complete failed run for independent errors, then
verify the packaged application check and both failed CI jobs at the
corrected head after review. Keep E on hold for that revised D candidate.

### L, syslog-exporter, ready independently

Own `flake.nix`, `flake.lock`, current `README.md` toolchain guidance and
`rust-toolchain.toml` if needed to keep the stated toolchain aligned. Master
`4fc468357bfe` pins exact `718f670e845328e9c2cecdd832835712b2cbd065`.
Upstream `lib/.version` proves 26.05. Keep exact pin semantics and use
`66c57d8321982360dbdfea29dc7815778ae28b97` from the configuration's
existing 26.11 stable input so development matches its package. Verify
rustc and cargo versions and update the matching Rust channel where needed.
Keep historical fixture provenance, Cargo.lock, runtime config, FIFO and
metrics interfaces. Use the README's worktree-local hook invocation on commit
and push. Run `nix develop -c scripts/check`, both Linux output evaluations
and the sandboxed CI package build with checks. Limit any new compiler/lint
fix to a demonstrated compatibility issue with equivalent behavior. Route
user-facing text through lead before committing. No consumer pin or service
restart is needed for these standalone developer changes.

### R, security-advisories development shell, ready independently

The remote default is `2026-07-13-security-advisory-automation` at
`5edb29b36cde`. Use that explicit base. Own root `flake.nix` and
`flake.lock` only. Upgrade the single Linux input (`569d578509`),
preserve Ruby 3.4 and verify the shell dependencies on both platforms,
including Bundix. Run local `bundle exec rspec` and
`bundle exec rubocop --parallel --force-exclusion` in the locked shell with
Overcommit active. Confirm both workflow results after publication. No
assessment, evidence collection, live API, dossier, draft or publication
operations. Existing evidence and synthetic version fixtures stay intact.

## G, guarded CI tools, ready independently

Five repositories pin `github:vpsfreecz/confctl/822c0e35dbe2549111912f539116b4225dfd3035#confctl`
directly for automated updates. Its own lock follows
`vpsadminos` `67fcc17372` → `nixos-26.05` `8b8c811c7c`.
Select the published exact successor
`a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` (OS `9f346619aa` →
`nixos-26.11` `66c57d8321`). Preserve the separate package selector,
scheduled targets, cache, final strict `check-update`, hooks and ordinary
push protections. No root dependency update is implied by G.

| Owner's scope within each repository | Workflow under `.github/workflows/` | Current guard link |
| --- | --- | --- |
| G1, haveapi | `update-nixpkgs.yml` | `doc/agent-instructions/development.md` |
| G2, vpsadminos, evidence only | `flake-update.yml` | `docs/operations/flake-updates.md` |
| G3, terraform-provider-vpsadmin | `update-vpsadmin-flake.yml` | `README.md` |
| G4, vpsf-status | `update-dependencies.yml` | `README.md` |
| G5, vpsfree-irc-bot | `nixpkgs-update.yml` | `README.md` |

Assign G1 independently. G2 is read-only and excluded. Give G3–G5 to the
corresponding consumer owner or sequence their Git windows before the consumer update.
Update each matching link and explain the guard change where the current
instructions would mislead. The new guard skips an attempt that points
strictly behind an existing pin when no other failures exist. Divergence,
missing evidence and unsupported transitions still fail. The final strict
comparison still covers all reachable paths. Check the no-change path
and guard invocations in each workflow and helper, including multi-input
updates, without triggering a publishing workflow. Verify official upstream
action versions per workspace procedure before editing. Use the newest
compatible imports unless the workflow justifies a specific older pin.
Lint each workflow with actionlint and check its shell and references. Confirm the new package resolves, and smoke-test the
shared tool once with read-only `inputs ls --json`, supported flags and an
unchanged lock pair for `inputs check-update`. Share evidence of identical
tool identity. Verify relevant CI where triggered. No production operations,
default pushes, livepatch/kernel rebuilds or application release. Reverting
the workflow and its matching current guard link restores prior behavior.

## K, KB runtime qualification, ready for allocation

Use `vpsfree-kb-contracts` master `80dcb9796fe9` once. The old captures
name is an alias. This is deliberate qualification of the managed-page
VMs, pinned launcher and cluster fixtures. Read `AGENTS.md`,
`docs/webui-change-workflow.md` and `cluster/runtime-contract.md`.
Inspect page, landmark and capture bindings before making the branch.

The runtime imports the provider's actual services, PHP-FPM, cache,
nodectld and VM modules. Its old vpsAdmin `8df386afd5` predates the
Vinyl Cache, structured PHP-FPM and native gem compatibility fixes. For
this exact-pin consumer, use published vpsAdmin
`1fe3b39d769ab563a59ec6506fea367b2ab37faa` with its existing explicit
OS override set to `ecec859f124a3ceb6df0eced42f7d9993f5a54d5`. This is the
first integrated provider with all three fixes. It avoids bringing in the
subsequent broad PHP theme and layout changes. The override selects the
actual 26.11 OS and nixpkgs for this consumer. Inspect the 44 intervening
commits, especially snapshot removal, lists, advisories and dependencies.
Report any contract or media drift to the lead for a scope decision.

- Own `flake.nix`, targeted generated `flake.lock`, exact vpsAdmin
  metadata in `captures.json`, `contract/navigation.yml` and
  `contract/pages.yml`, the latter's vpsadminos revision and **all five**
  matching action references in `.github/workflows/page-runtime.yml`.
  Preserve the existing OS override, follows and independent unstable
  toolchain. Verify workflow imports at upstream and lint. Check
  `tools/check-page-contract.rb`'s revision and workflow invariants.
- Scope fixes to required compatibility in `cluster/nix/test.nix` and
  affected fixtures. Use the supported Vinyl option/socket and structured
  PHP settings. Protect the original workload, reproducibility, leases,
  isolated instance ownership, evidence and restore semantics. Keep old
  media provenance. No automatic recapture, content, wiki or staging changes.
- Qualify with semantic checks on the target vpsAdmin source,
  `nix develop -c bin/check`, launcher and capture package derivations,
  cluster and managed-page metadata/VM evaluation, and relevant fast
  fixture tests. After review, use page-runtime CI for the affected suites.
  Distinguish permissive and strict results. For a real launcher change use
  the runtime contract's separately coordinated disposable runtime-smoke
  route. No adoption of an existing instance. Restore the complete prior
  source/lock/contract/workflow set to recover previous fixtures.
  Report published exact SHA for the extension.

### K, narrow OSVM compatibility boundary

OSVM `9ff85c8a` consolidated disk preparation. The selected OS at
`ecec859f` emits `rootDisk` and also accepts legacy `diskImage`. Its
common preparation now visits the root and data disks. The old KB adapter
creates the root a second time and fails with EEXIST. Extend K to
`cluster/lib/kb_machine.rb`, `cluster/lib/kb_source.rb`,
`tools/runtime-verify.rb`, `tools/test-machine.rb` and
`tools/test-runtime-verify.rb` for this change and its focused tests.

- Validate the new descriptor against the current owned direct-boot
  NixOS machine shape. Only a managed file at `{machine}-root.img` with
  creation and preservation enabled and a nonempty image is equivalent.
  Keep legacy image-only configs and vpsAdminOS squashfs behavior.
  Reject conflicting, unsafe, ambiguous, colliding or non-preserved disks
  before mutation. Keep the existing layout boolean, data layout and
  `machine_boot.diskImage` and `initial_images.root` receipt semantics.
  Resolve the real image in capacity checks and the Nix projection,
  preserving string context. No new schema or changes to credentials,
  adoption rules, leases or retained-state ownership.
- Within `DiskPreparation.prepare` on first creation keep the exclusive
  no-follow root copy, flush and fsync. Perform it **before** the common
  OSVM preparation. Then call the inherited preparation once. The
  protected root already exists so `preserve` skips it. Keep private
  permissions and validated identities before marking complete. On
  retained starts validate only. Preserve interrupted journals, disallow
  recreation of missing files and refuse unrecorded or changed disks.
- In the synthetic transport only, match the pinned deferred QEMU
  reaper's actual startup order. The old `qemu_mutex` was removed and
  raises NameError before reaper assignment. Remove that fixture-only
  block. Under the existing interrupt mask, publish the PID, assign the
  reaper, publish running state and then start the reaper. Preserve
  rollback ownership of each child and descriptor. Keep the real
  wait/cleanup behavior and deadlines. Do not mask failures with waits.
  Test old/new image equivalence, root/data inode and sentinel retention
  with changed boot sources, invalid layouts, partial and missing disk
  refusal, and the affected listener and verifier checks before broader
  reruns. This is launcher code, so retain the disposable runtime check
  and independent review requirements above.

**K, service configuration projection.** At `961d45c` the strict
projection in `tools/test-runtime-verify.rb` assumes `env.text` for
native Puma and PHP-FPM configuration payloads. An offline 26.11
`writeText` probe at `ff8c1669` returned Nix derivation JSON v4 with
`structuredAttrs.text` and only `out` in `env`. Read the structured
payload when present, preserving any needed historical `env` path
only for records without structured attributes. Fail closed on missing
or malformed text. Keep the v4 schema, selected derivation names, actual
native payload checks and complete workload assertions. Exercise the
focused projection across both topologies and all memory combinations
before the strict suite. Do not construct services to inspect these files.

The generated PHP-FPM strings may be quoted. Normalize only the exact
expected rendering in the test. The owner checked both profiles with the
selected PHP-FPM 8.5.13 parser. At `18e6f9c` the nested FPM loop reassigns
the Ruby variable holding the outer projection. A string lookup then
returns nil at line 1161. Remove that inner assignment or give the scalar
a separate name. Preserve each singleton payload and workload check.
There are only two native derivation reads in the verifier tests. The
image query still requires one `rootDisk.image` derivation, v4 and the
exact basename. OS `tests/make-test.nix` passes service memory through
`nixos/lib/make-disk-image.nix` to `pkgs/build-support/vm/default.nix`.
That builder explicitly sets `structuredAttrs.env.QEMU_OPTS`. Keep the
single matching `-m`, memfd size and shared machine backend assertions
for 2048 and 4096 MiB, including mixed node sizes. This correction stays
in `tools/test-runtime-verify.rb`. The real launch and capacity gates
remain separate.

### K, direct verifier storage admission

**Cause and ownership.** At `e0b6bed`, the private preparer extrapolated
the [October note](../../notes/vpsfree-kb-contracts/2026-10-09-retained-sparse-growth-admission.md)
(`b73995877`) and `cluster/runtime-contract.md` lines 470–477 from retained
test roots to arbitrary sparse files. A partial filename scan summed EOF
minus allocated blocks, even without evidence of concurrent writers.
Neither shared UID nor uncertain cleanup ownership establishes test demand.
The draft stopped before invocation. At 16:27:46 UTC, removing just that
unsupported 205,805,039,616 B changes 291,940,438,552 B to 86,135,398,936 B
against 264,542,531,584 B then free. Those old margins are superseded.

The launcher reserves addresses and ports (`kb_runtime.rb`, `kb_resources.rb`).
Its exact image build checks payload fit. The separate guest update check
in `kb_closure.rb` covers imports into retained guests. None requires host
image discovery. Workspace storage retention and CZ's aitherdev disk
retention guide protect others' files and recovery roots. They grant
neither cleanup authority nor a claim on all possible future bytes.

**Release for implementer3, subject to lead allocation.** In K limit the
change to `tools/runtime-verify.rb`, `tools/test-runtime-verify.rb` and
`cluster/runtime-contract.md` under Verification and limits. The existing
WebUI workflow already points there. Preserve the launcher, state, checks
on the actual guest payload, leases, process proof, command line and
immutable campaign, source, configuration and receipt bindings.

- `capacity_assessment` currently skips `retained_growth_bytes`. At
  lines 476 and 487, `capacity` accepts any nonnegative integer for the
  field and adds it to each device's threshold.
  Keep the schema-1 scalar. Require a nonblank string
  `retained_growth_assessment` on that same filesystem budget **only if
  positive**, alongside the existing overlap assessment. Validate before
  campaign creation and on every reread. The recorded assessment and digest
  already preserve the evidence. Zero needs no new field. Reject an
  unsupported positive input explicitly. Keep earlier campaigns on their
  own exact package and receipts. Never edit, convert or replay them.
- The operator identifies each actual overlapping reservation or active
  writer by owner, workload, host/device, window, current evidence reference
  and remaining incremental bytes with basis. Sum disjoint commitments once.
  Confirm timing with the lead and relevant owners. Resolve a known but
  unquantified conflict or sequence it separately. With no such commitment
  use zero. Recheck applicability before work. The field records the
  operator's basis for review. It cannot authenticate that estimate.
  Never require a host scan or access to unrelated paths. Ports, GC
  roots and retained apparent lengths cannot establish future writes.
- Keep the initial 8 GiB store image and two 8 GiB writable extents.
  On cold resume and capture the rooted immutable image cannot fill its
  holes. `remaining_growth` line 421 currently charges that difference.
  Credit the full image only for the existing verified campaign's one
  regular, canonical, 8 GiB store image from its rooted result config,
  matching path, device, inode and size in `continuity.json` for repeat
  admissions. The first resource observation precedes that record. Later
  resource receipts must agree with admission on zero remaining image
  growth while still reporting physical and apparent bytes. A guessed
  placeholder, path in the assessment or a sparse writable disk earns no
  such credit. Preserve refusals on changed or ambiguous identity and the
  original allocation observations. No additional image or rebuild on
  resume. Deduct each unique writable inode's physical allocation
  (`st_blocks × 512`, capped at 8 GiB) once from its device's demand.
- Keep the positive build margin mandatory in the assessment. Apply
  construction-only scratch and staging on start. Resume and live capture
  do no construction, so exclude those costs there. Keep the original
  assessment and distinguish applied amounts in the operation receipt.
  Test a fresh no-build threshold with those margins still present in
  the plan. Unavailable required roots remain a hard failure.
  Preserve base reserve, real concurrent growth, live measurements,
  remaining writable demand and the existing guest and capture margins.

**Immediate assessment and follow-through.** Implementer3 prepares new
private evidence independently. The lead coordinates execution after
final source checks and review. Bind the exact canonical root even when
measuring its existing ancestor. Recheck disk backing, mount, type and
`st_dev` for state, store and actual daemon scratch. Use the minimum fresh
`df -B1 --output=avail` across roles on each device. Count each device
once. Include unique still-missing closure NAR bytes once on the store,
excluding the budgeted image, download sizes and already allocated bytes.
Add the state device's 16 GiB base, documented concurrent commitments,
positive distinct construction headroom and assessed excess overlap.
No cross-device offset. Preserve the 24 GiB intrinsic envelope in reports.

The [selected image builder](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/nixos/lib/make-disk-image.nix#L464-L640)
stages a root, populates the fixed raw file with `cptofs` and moves it to
the output. `kb_runtime.rb` lines 106–126 build before the runner creates
the two writable disks. On the shared device, a one-image staging
allowance and raw image total 16 GiB, inside the later 24 GiB envelope.
Charge only the excess simultaneous peak per device. A separate import
copy needs evidence. Keep daemon scratch explicitly unknown. Use one job
and one core, and assess separate unpack, compile and squashfs work from
the current plan. Client `TMPDIR` and NAR sizes cannot bound that work.

At 16:39:14 UTC the owner measured 288,805,867,520 B free on shared ext4
device 64769. The lead confirmed a window without known competing
construction. The conditional estimate is **51,763,193,016 B** including
24 GiB for campaign output, 16 GiB base, 223,585,464 B for 24 remaining
substitutes and an 8 GiB scratch allowance scaled to one image. Both
concurrent commitments and excess overlap were zero. Scratch peak remains
unknown. KVM API 12, 84,202,659,840 B RAM and 49,047,334,912 B shared
memory met the selected
4096/4096 MiB profile's 10/9 GiB gates then. These observations cannot
admit a later run. Refresh exact source, package roots, build and cache
plan, commitments, disk, KVM, sequential peak RAM and shared memory at
the actual boundary. Monitor remaining writes and free reserve during
construction. Halt advancement if free space approaches protected reserves
plus remaining known writes, a kernel starts compiling unexpectedly or
capacity checks fail. Preserve owned evidence and follow
the original recovery procedure. No foreign cleanup or automatic retry.

**Checks.** In the pinned shell run Ruby syntax and focused verifier
tests with synthetic measurements. For a positive amount, reject a missing,
blank or malformed basis before creating state. Show zero works without
the field and the same fresh free space gives the same answer beside
unrelated sparse files. With fixture margins, test 45 GiB without a
commitment and 48 GiB with 3 GiB evidenced, passing at equality and
refusing a byte below. With that 3 GiB commitment, no missing closures
and 16 GiB remaining on the writable pair, resume and capture need
35 GiB. Exercise equality and one byte less, and check the resource
receipt with a sparse immutable image.
Keep device binding, missing-path deduplication, nonwaivable margins,
inode, changed image, sparse immutable versus writable, resume, capture
and recovery coverage. Run strict `nix develop -c bin/check` on the committed
head. Report scoped diff, exact source and tests, then independent review
before the finite final-source disposable `runtime-smoke` above.

**Workspace note.** The lead assigns its correction in a separate workspace
window. Edit only the linked October note to supersede the general rule in
its title and opening. Preserve historical figures as that run's assumptions,
the original evidence pointer and no-cleanup boundary. Link to K's owning
contract. Check the link, the surrounding capacity notes and whitespace.
No change to the host, archived evidence or other sessions.

**Composition.** E `3cf2ea9` uses only `kb-runtime` and `runtime-source`
from published K `e0b6bed`. K's `runtime-verify` is separate. Keep E and P
on that reviewed graph while the diff stays within this verifier boundary.
Retain the selected published commit. The revised full source changes
store paths and attestation even with identical launcher code. Attribute
the new smoke only to its actual K head and report the engine equivalence
and exact source distinction. Reassess E and P if any consumed interface,
runtime source code, fixtures or input graph changes.

### K, distinguish node refresh failures

**Released to implementer3.** Limit this diagnostic change after
`d74ee2f74755565196630e23794e920821d010f2` to `cluster/lib/kb_runtime.rb`,
`tools/test-runtime.rb` and a brief failure interpretation beside discovery
in `cluster/runtime-contract.md`. The admitted smoke built and booted both
guests. The exact launch checked node1 before services. The stopped
services disk's journal showed three authenticated sessions after the
last keyscan, the last ending at 17:45:41.227 UTC. That establishes
successful identity and closure checks on both guests and completion of
the services seed query. Only the node script at line 878 can then return
that generic node1 SSH error. The following 103 seconds fit a 90-poll
timeout. Neither the duration nor the console's untimed child-exit trace
proves which check failed. The pinned CLI still emits `State: running`.

- At that single internal `refresh` call preserve the existing failure
  and machine context. Add only a fixed node-refresh label, the native
  SSH exit code or signal, and one allowlisted failure stage. The existing
  verifier captures this in its private launcher stderr. No new files,
  broad SSH logging or changes to public SSH forwarding, attestation,
  seed queries, updates or closure imports. Never relay raw stderr,
  stdout, input, argv, endpoint, key, session or config data.
- In the actual node shell script mark the current step using constants.
  Emit one fixed marker only on failure, preserving the original exit.
  Distinguish ZFS pool and dataset preparation, directories, osctld
  socket/group readiness, device grants, `sv restart`, and the last
  unsuccessful readiness predicate among `sv check`, control socket and
  `nodectl status` matching the expected state. Preserve `set -eu`,
  existing success and early-exit behavior, command and pipeline
  semantics, ordering, short circuiting, polling counts and sleeps.
  A local failure callback or equivalent can extract an exact marker
  from captured stderr. Missing, malformed or ambiguous evidence yields
  a fixed unknown stage. Never interpret guest text as a command,
  signal authority, success or a reason to retry.
- Exercise the real embedded script through the existing test fixture
  pattern with isolated fake commands and no actual system changes.
  Cover an early failure, failed restart, each final predicate, eventual
  success and exhaustion, preserving command order and counts. Through
  the real refresh call test native nonzero exit, signal, missing and
  misleading markers, and private canaries. Assert silence on success,
  unchanged generic SSH failures and no sensitive output. Use pinned
  Ruby syntax, focused runtime tests and required hooks, then review the
  committed range before strict checks and the fresh real campaign.
- Do not replay or resume this failed attempt. `await_ready` publishes
  preparation and accepted-artifact records only after refresh. The owned
  run was stopped and retired. Preserve its evidence. Reuse rooted valid
  dependencies, refresh the exact new package, kernel plan and capacity,
  then coordinate one fresh registered private `runtime-smoke` with the
  lead. Keep actual stop, complete exit and same-artifact resume required.
  On recurrence identify the stage and native outcome first. Only with
  lead coordination, collect bounded read-only service state and classified
  log events from that still-owned failed run before ordinary public stop.
  No new live entry, stop, fixture fix or timeout change follows from this
  brief alone.

This touches K's launcher failure message. E and P retain their tested
`e0b6bed` launcher if the only runtime difference is this diagnostic,
with unchanged success behavior, exit semantics, readiness, trust,
locks, receipts, inputs and recovery. The locks in E `3cf2ea9` and P
`b5ef4d6` resolve the same K revision and NAR hash. E's
`dev-clusters/kb/lib/provider.rb` checks the exit status and forwards
the error text. Neither consumer parses this message. This makes the
allowlist necessary even though the direct verifier records stderr
privately. Attribute the new smoke solely to its tested head.
Reassess downstream pins before any behavioral correction.

### K, local multicast transport on aitherdev

**Environment diagnosis at `e02a1879fc339124be27aecb5b87c5f15e1fe05d`.**
The two retired launches at `d74ee2f` and `e02a187` both requested UDP
31249. The effective inputs and both guests in each digest-checked
generated configuration agree on `230.0.0.1:31249`. Their first NIC uses
QEMU user networking for forwarded SSH. Guest traffic between node and
services uses the second NIC over multicast. The realized eth1 addresses
are distinct on one /24, the daemon targets the services address, and
the services firewall admits AMQP from that /24. Both guests can accept
SSH independently of this link.

The second launch's services seed SSH session ended at 18:37:04.716 UTC.
Through failure at 18:38:50.617 the stopped services journal has no
RabbitMQ unit events. The node returned exit 1 at `control-socket`. The
supervisor and a daemon child were observed afterwards without a socket.
At locked vpsAdmin `1fe3b39d7`, `run_daemon` calls `load_db_settings`,
which requests `get_node_config` through RabbitMQ before daemon init
starts remote control. A failed TCP connection can retry every 15 seconds
there. The missing socket is consistent with that sequence. These facts
alone do not distinguish a failed connection, delayed RPC or another
startup failure. The child-exit trace cannot establish that distinction.

CZ `217342a6` at `cluster/cz.vpsfree/machines/aitherdev/config.nix`
and the selected active host firewall's generated `firewall-start` admit
test-runner multicast UDP **10000 through 30000**. Unmatched multicast
is dropped without a log. The OSVM allocator at `ecec859f` uses that
same range. Its `SocketNetwork` takes integer ports literally, bypassing
allocation. A free bind proves availability alone. K's portable contract
accepts integer ports 1 through 65535 and the supplied default is 10000.
No portable example directs users to 31249. Keep site-specific selection
in campaign preparation, preserving the reviewed K source, E/P selections,
host policy, guest setup, clocks, readiness and all failure semantics.

**Control passed at 18:49:58 UTC.** Implementer3 acquired the two OSVM
port locks, checked K's registry under its mutex and bound exclusive UDP
receivers. One synthetic datagram per port used the same multicast group
and br0 route with local loop enabled and TTL zero. Only the receiver
on UDP 21249 became readable. UDP 31249 had no delivery. No packet data
was read. The control exited 0 and released all sockets and locks. This
reproduces the transport failure outside the guests. Only the real
smoke can establish that correcting the link suffices for node startup.

**Fresh qualification, completed.** Keep the same reviewed
`e02a187` verifier and workload. Change only `local.multicastPort` to
21249 in the network settings. Verify the three TCP forwards separately
and recheck UDP 21249. Reacquire its OSVM per-user lock nonblocking in
the registered driver before launch. Keep it through the real stop and
resume and until the final owned guests have exited. Keep the driver's
teardown lock independent and retain normal K claims and bind checks.
A conflict stops preparation. The control reserved no future access.

Use a fresh private campaign and exact config digest, plan, capacity
receipt, service, guest identities and image. The changed input is
attested. Reuse valid rooted dependencies, never the failed campaign,
its identity or its guest disks. Keep the single-job and kernel checks,
live capacity gates and prior monitoring limits. Require real node
refresh, attested member reads, lease checks, ordinary stop with complete
exit, then same-artifact resume with new run ID and preserved trust,
credentials, disks and sentinels. Retain the completed receipt and
separately prove ordinary final shutdown and claim release. On failure,
stop advancing and classify the new stage before any further attempt.
Managed-page OSVM teardown remains independent.

The corrected-port campaign passed all 54 assertions at 19:16:40 UTC.
Final exit, registration retirement and guard release were independently
checked. See [the receipts and exact run references](state.md).

### K, distinguish managed KVM shutdown stages

**One diagnostic completed by implementer0.** All 17 KVM examples
passed before node1 stop timed out on both hosted `d74ee2f` and local
`e02a187`. The latter's exact fixture
`44233avi8vs6bfi80w8z68qqbdf91y1d-os-test-kb-kvm.json.drv` has one
script worker. Its machine order stops node1 before services, so the
normal runner has not yet shut down the NFS server at node1 stop.
The final read-only ISO example sent TERM to nested QEMU and unmounted.
It did not demonstrate process exit. Whether NFS contributed to the
timeout remains open.

At OS `ecec859f`, `TestEvaluator#do_run` stops each guest after
`after_test_run`. `Machine#stop` executes `poweroff -f` before waiting
for the reaper. The timeout occurred in the virtio serial shell's
`output_read`. `Shell#read_output` binds a new reply buffer per read,
while `read_command_result` can already have consumed earlier frames.
Zero final buffer bytes cannot establish whether the guest entered
poweroff. The observed QEMU remained live to +870 seconds. Forced
fallback, reap and destruction completed, leaving graceful stop unproved.

- The agreed limit was one local `kb/kvm#nfs-locking` run on exact
  `e02a187`, with the same evaluated fixture, native runner, guarded
  fixed ports, fresh resource check, kernel cache and monitoring. Keep
  the two assertions and normal stop. Use an isolated, untracked
  attachment scoped to this successful test's node1 instance in the
  existing hook. Leave both repositories, test bodies, VM definitions
  and services guest untouched.
- Route a fixed entry marker and the existing poweroff command's output
  to the independent ttyS0 console. Preserve single invocation, original
  arguments and status, shell framing, timeout, reaper and fallback.
  Failure to open the serial path must still permit the stock command
  exactly once. Check the attachment with a private PTY and failure
  stubs before use. Keep guest logs private. Report only fixed stages,
  timing, outcomes and cleanup evidence.
- The OS halt script runs pre-run hooks, then `osctl shutdown --force`,
  then pre-system hooks and `runit-init 0`. Distinguish pool/container
  locks, export and container stop, unregistration, the CLI's shutdown
  marker wait after lost daemon contact, and subsequent runit/kernel
  messages. An absent marker alone is inconclusive. Attribute a stall
  only to the last demonstrated boundary.
- Stop after this discriminator. A pass under serial redirection can
  reflect buffering or timing, and a single script omits the other
  containers and their ordering. Require full unmodified KVM teardown
  for acceptance. Escalate an isolated upstream failure with its exact
  boundary. No provider change, deadline extension, extra shutdown
  invocation or alteration to E/P follows from this diagnostic.

**Decision after `ce134d0f-9991-4f16-8aa1-7a41d07a4e7b`.** Both NFS
examples passed in the focused run. With output redirected to ttyS0,
the guest reported a single container stop, pool export, handoff to
runit and kernel power-down. The shell returned success in 8.48 seconds.
Both outer VMs exited normally. This closes the authorized diagnostic.

The two full runs took 2,601.72 and 4,369.48 seconds including the
900-second failure. Both reached NFS last after different preceding
orders. Each provisioned six containers on one tank, including two
last observed running nested libvirt guests and a storage subdataset.
The focused run removed those other workloads and changed the output
path. It also stayed below the pool's default four parallel stops.
`AutoStop::Plan` announces each container before stopping it, so even
the final progress count cannot identify completed or stalled tasks.
The exact KVM test body is unchanged from the KB base at `80dcb979`.

The selected node's coreutils 9.12 `base64 -w 76` received synthetic
input through local pipes. At 428 bytes (the historical full shutdown
output size) and 4,096 bytes the encoded pipe remained unreadable with
the writer open. Both decoded exactly after EOF. A 65,536-byte control
streamed before EOF. A passive reader on the existing single virtio
shell therefore cannot reliably expose a short, incomplete shutdown.

**Remaining qualification blocker.** Full managed `kb/kvm#*` shutdown
has no passing stock result on the selected OS. Evidence ends during
node1's poweroff reply, before reaper wait, with no stage 3 observed.
Neither a guest shutdown defect nor lost command transport is isolated.
Retain this exact boundary for the upstream OSVM and guest owners.
Do not repeat a subset or the page matrix. A redirected full run would
cost another full parent and still change a variable under diagnosis.
If the owning investigation resumes, preserve all five scripts, collect
independent guest shutdown and daemon progress alongside shell framing
in the same attempt, and require a passing full unmodified run for
acceptance. No K fixture or provider change is supported by this result.
Guix's isolated five-example pass and the launcher smoke stand separately.

## Downstream consumers, independently releasable

Use one owner per row with G3–G5 as applicable. Preserve each repository's
unqualified vpsAdmin URL and `vpsadmin` → `vpsadminos` → `nixpkgs`
follows graph. No upstream change is required. The nested staging URL is
already correct. Nix can regenerate its lock in the **consumer** with
`nix flake update vpsadmin/vpsadminos`, the path explicitly documented
in vpsf-status's `tests/README.md`. This selects the published OS
`ecec859f124a3ceb6df0eced42f7d9993f5a54d5` and 26.11 package set.
Verify exact resolved identities and follows afterward without overrides.
Do not update just the package set under the previous OS.

- T, F, I and W import the provider's cluster or services fixtures. Their
  old providers predate the Vinyl Cache, PHP-FPM and node bundle fixes.
  Use the current published provider
  `a2c7a56fdefe35cee716f757d49258659380b62d` via targeted
  `nix flake update vpsadmin` and **then** the scoped nested update above.
  The parent alone resets the OS to 26.05. Prefer one reviewed final lock
  commit for this pair and record both deltas, preserving T's subject.
  Check the selected range including API and fixture changes. Qualify
  frozen node bundles and the actual integration service modules on
  T/F, service fixtures on I/W, plus kernel cache identity before VM jobs.
  Keep the existing graph. T alone needs a consumer-owned selector as
  detailed below. Stop if newer tips change the contract.
- N only uses the provider's Ruby 3.4 template tooling. Keep its exact
  locked parent `9fc0648acc`. Update only its nested staging OS as above.
  Verify the template library actually resolves the new package set.
- Keep generated lock updates separate from compatibility edits and G.
  F/I guards follow the package-set leaf. Preserve strict comparisons.
  The controlled release change is distinct from forward-only automation.

**T only, scheduled parent refresh.** On candidate `d6e8bb8`, a normal
`vpsadmin` refresh, even to the same parent SHA, reselects its standalone
OS `d1ef52fb`. The two histories diverge at `f2b3b982`, with three
commits unique to the former and 42 unique to `ecec859f`. Confctl rejects
divergence. A behind-only skip cannot handle this. In an isolated offline
Nix probe, explicitly naming the same staging URL also reverted the OS.
An exact nested override kept all locked identities and changed only
`vpsadminos.original` in the generated lock.

For T add `vpsadmin.inputs.vpsadminos.url` in `flake.nix` with
`github:vpsfreecz/vpsadminos/ecec859f124a3ceb6df0eced42f7d9993f5a54d5`.
Regenerate the corresponding lock edge and keep the provider update
commit isolated. Retain the root follows, parent URL, schedule, helper
and strict guard. Explain in README that the consumer pins the tested
OS separately. Remove the override only when upstream selects a compatible
equal or descendant OS and the entire graph and workflow can advance.
Prove a no-change guarded parent refresh on a clean disposable copy,
strict comparison, unchanged source identities, and normal T checks.
Do not bypass divergence, rewrite the scheduled target or change a
provider. This exception is limited to the consumer whose automation
refreshes the parent.

[Nixpkgs 26.11 release notes](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/doc/release-notes/rl-2611.section.md#x86_64-darwin-26.11)
drop `x86_64-darwin`. T and F both export packages and shells there.
Keep only those existing Intel Mac exports on an explicitly named 26.05
compatibility input, tracking the last supported series. Leave the primary
input on the existing follows path for both Linux systems and Apple Silicon.
Use the same package-set selection for packages and shells, no new platform
outputs or test runner on macOS. Explain the time-limited upstream support
in each README. Force all package and shell derivation paths on all four
platforms. Evaluation alone does not establish a native Darwin build.
Do not globally replace the Nix input or silently drop a system.

| Package | Files and checks |
| --- | --- |
| T, terraform-provider-vpsadmin | Own root lock, flake and platform note, plus G3. Respect isolated `flake: vpsadmin <old9> -> <new9>` commit. Verify Go 1.26, `make test`, `make test-get-token`, package and helper outputs, default and examples shells and VM discovery. After review use `make test-integration` or CI workflows case. No Terraform state, schema, examples, SDK, token operations or real applies. |
| F, vpsf-status | Own root lock, flake and platform note, plus G4. Use `make hooks`, `go test ./...`, `make i18n-health`, `nix build .#vpsf-status` and post-review status-page integration. Preserve metrics, JSON and asset layout. No production service or monitoring. Report exact head to the lead. |
| I, vpsfree-irc-bot | Own root lock and flake, plus G5. Nixpkgs 26.11's aliases explicitly throw for `ruby_3_3`. Select `ruby_3_4` in both shell and bundlerEnv, verify native extension loading, both Linux systems, package, RSpec and RuboCop. Keep locked gems and gemset aligned, change only demonstrated dependencies. Post-review CI covers irc-basic, irc-github-webhook and vpsadmin-events with fixtures. Never connect to live IRC. |
| W, web | Own root lock. Evaluate both Linux outputs, run the validator-tests check and build vpsfree-web. Exercise the web integration case after review. Keep PHP dependencies and content intact. |
| N, vpsfree-notification-templates | Own root lock. The provider implements `lib.notificationTemplates.mkFlake`, including all packages, checks, apps and shells. Validate `nix run .#check`, `nix flake check` and the default package. No template edits or delivery. Use the canonical name once. |

### W, F, T and I, VM readiness after the provider refresh

The W failure at `ce2ad89` and the same checks in F `e39eeb7`,
T `b7a3635` and I `266ddf9` wait for the obsolete `API description`
text in a GET of the documentation page. Port only the existing
[upstream readiness method](https://github.com/vpsfreecz/vpsadmin/blob/a2c7a56fdefe35cee716f757d49258659380b62d/tests/runner/extensions/vpsadmin_services.rb#L204-L231).
K already uses it. Keep each project's own extension and suite.

- W, F and T owners change only `wait_for_vpsadmin_api` in
  `tests/runner/extensions/vpsadmin_services.rb`.
- I owns that method in `tests/runner/extensions/irc_bot.rb` and the
  second, independent call in `tests/suite/vpsadmin-events.nix`.
  The service machine gets the helper through its tag. The IRC machine
  does not. Reuse the same predicate by passing the probe machine to
  the helper, defaulting to the service machine. Preserve the 600-second
  service wait and the separate 120-second request **from IRC** after
  its addresses are ready. Keep startup order and network checks.

Use the existing in-guest curl with `--silent --fail-with-body --request
OPTIONS --header "Accept: application/json"` and the quoted endpoint
`http://api.vpsadmin.test/?describe=versions`. Parse the output using
the runner's existing Ruby JSON library. Require a JSON object with
`status == true`, an object `response`, a `versions` array and a nonempty
string `default` in that array. Keep one deadline, the remaining timeout
on each command, retry delay and failure on expiry. Retry malformed JSON
and unexpected response shapes within the deadline. Propagate actual
runner failures. Do not accept HTML, an HTTP status alone, a fixed
version, or an arbitrary nonempty response.

Keep the pins, production code, protocols, workloads and all subsequent
assertions intact. Run syntax checks and exercise the real helper with
bounded synthetic responses for malformed data, wrong shape or status,
missing or unlisted default, valid recovery and timeout. Check command,
machine and deadline forwarding. For I also parse and evaluate the
fixture. Retain prior failing run evidence and inspect adjacent checks
before reruns. After review select one corrected VM execution per
affected suite (`web`, `status-page`, `workflows`, `vpsadmin-events`).
Account for existing runs and their evidence with the lead before
another push triggers costly jobs. Keep unrelated passing evidence
within its original scope. No runtime, service or runner redesign.

The bounded scan found five stale gates in those four projects.
Upstream `8225229aa` replaced the same predicate. F's separate GET
collects failure diagnostics only. W's registration mail assertions
still match the provider's `request_create_user` templates. F and I
already supply the expected advisory revision and mitigated status
times. T's runner chain states still match the selected provider.
These comparisons support limiting the fix to readiness. The later
behavioral assertions still need VM execution.

### I, Ruby compatibility in the logger spec

In `spec/vpsfree/irc/bot/html_logger_spec.rb` change only
`waiting_for_lock?` to compare `location.base_label == 'synchronize'`.
Ruby 3.4 reports `Thread::Mutex#synchronize` in the display label.
The method name still identifies the blocked frame on the sleeping
second worker. Keep the two workers, copy and chmod event order, joins,
five-second limits, failure propagation, file checks and cleanup. Leave
the production mutex and logger untouched.

Compare blocked frames under the previous and selected Ruby. In the
project's warmed `nix develop` shell run `bundle check`, load the bot
library and native extensions without starting a client, then run
`bundle exec rspec spec/vpsfree/irc/bot/html_logger_spec.rb`, full
`bundle exec rspec` and `bundle exec rubocop`. Confirm the package
also uses the selected Ruby and can load its runtime extensions.
Distinguish development bundle checks from packaged behavior. Reserve
network cases for the existing disposable VM fixtures. No live IRC.

### U, vpsadmin-webui

Update the root NixOS release and the existing exact vpsAdmin reference
to `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38`, the first integrated
structured PHP-FPM fix used by the legacy coexistence test. Verify the
selected module and references. Keep `vpsadmin.inputs.nixpkgs.follows`
on the root. Regenerate only `nixpkgs` and `vpsadmin`. This consumer
imports the PHP module from source and uses its own NixOS VM. The unused
nested OS in the provider lock does not supply this consumer's package
set. Record the inherited nested revision without overriding it. No SDK,
UI or production site pin change.
Own `flake.nix`, `flake.lock`, required dated English `docs/work-log/`
entry and `WORK_LOG.md` pointer. Preserve history and existing release logs.
Use current main and a new `dev/...` branch. Check open PRs, identity and
hooks per local instructions. Lead coordinates the required separate PR
and any external communications. Apply REQ-068 and REQ-069.

Follow the Node 24 shell, npm ci, typecheck, test, build and relevant audit
commands. Check `module-eval.passthru.results` and no-build flake check with
IFD disabled as documented in `docs/design/NIXOS_SERVICE.md`. Build both
artifacts and provenance, source/package contents. After review run the
nixos-webui VM including legacy coexistence and session preservation.
Confirm synthetic-only verification. No preview, deployment, actual accounts
or changes to the site configuration's UI selector.

**U, Node 24 toolchain alignment.** The 26.11 shell provides Node
24.22.3 and npm 11.19.1. The previous exact pair fails `npm run env:locked`.
Align `.node-version` and `.nvmrc` to 24.22.3 and only the expected npm
value and corresponding comment in `scripts/check-locked-toolchain.mjs`
to 11.19.1 with the matching Node version. Preserve the exact comparison
and failure path. The lead supplies current wording for `README.md`,
`docs/design/DEVELOPMENT.md` and the repeatable-checks paragraph of
`docs/design/VERIFICATION.md`. Keep historical results, prior work logs
and the synthetic 24.21.0 fixture in `scripts/check-package-contents.test.mjs`.
No package manifests, npm locks, workflows, SDK, UI or engines edits.
CI reads the marker via setup-node. Before publication verify upstream
bundles the matching npm with this Node distribution. Record actual
versions in a fresh locked shell, verify `npm run env:locked` passes
and the mismatched pair still fails, run `npm run audit:design-docs`
and retain U's normal checks. No independent npm replacement. Recover
the marker/checker pair and release selection together.

## E and P, workspace composition

**E, extension.** One owner in `vpsfree-dev-workspace` at `17a05f25385a`.
The root Linux upgrade and devcluster fixture pair can start now. Own
`flake.nix`, targeted generated `flake.lock`, matching fallback in
`dev-clusters/vpsadmin/flake.nix` and only necessary fixture compatibility
fixes. Select `ecec859f124a` for `devcluster-vpsadminos` and the existing
integrated provider `a2c7a56fdefe` with explicit OS follows for the
fixtures. Keep standalone cluster flakes' staging selector, existing status
and UI follows, exact real launcher worktree overrides and separate KB
ownership. Do not edit the installed provider or cluster state. Keep inactive
storage fixtures' requirement for a compatible API override. Standalone
extension composition also needs **D** at `dev-workspace` and **K** at
`kb-runtime` after publication. The older extension runtime `832d9f1a6a`
was 618 commits behind the initial workspace selection. Review its contract
delta and new upstream tool inputs separately. Do not inherit a live
migration, runtime activation or credential change.

Run focused Ruby and source checks, evaluate package, compatibility,
provider, metadata, namespace and host-path contracts. Exercise
`nix run .#devcluster-check` with its disposable configuration and locked
runners, including both network modes. After review run normal flake checks
and the host-migration VM if the upstream host contract changed. Exercise
retained services only against an appropriate disposable fixture after
review if its contract changed. Require exact runtime/tool and complete
cluster input receipts. Restore previous source, lock and fixture inputs
together. Retain prior compatible package generations and existing receipts.

**E, test-only legacy migration boundary.** Extend E only to
`test/migration_test.rb` for the shared authority corpus check. The
extension's previous runtime `832d9f1a` supplies three valid and seven
invalid records. The initial workspace selection `200bc3dd`, refreshed
selection `afbdcbe4` and D correction `f52e2d03` add the same valid, ready schema 4
`runtime-authority-valid-worker-binding.json` with active thread and
binding revision. Their corpus and runtime contract match each other.
The namespace helper accepts exact ready schema 1 with legacy fields.
The stop-and-recreate route in `docs/namespace-migration.md` requires
absent authorities and tmux socket before forward and reverse operations.

Keep full manifest, duplicate, inventory and invalid-record assertions.
For the named valid worker-binding fixture verify its ready state,
schema 4 and worker-binding fields, then assert the legacy helper raises
its validation error. Do not ignore the record or reject an entire class
without classification. Continue accepting ready schema 1 fixtures and
rejecting pending and invalid records. Unknown valid schemas must fail
the test for explicit review. Check both the old and current fixture
inventories against the test, then run the ordinary sanitized migration
and package checks using the current corpus. No production parser,
authority, journal, tmux, migration, profile or host changes. This test
does not require a runtime downgrade. P keeps its explicit runtime
because of the CZ host contract. Keep separate post-review host smoke
coverage for a changed host-state compatibility contract.

**E, portable KB snapshot.** At `e87adb5` the only synthetic process
receipt writer, `test/support/kb_snapshot_fixture.rb`, omits the schema.
Add only `'schema' => 1` to that receipt. The previous K runner
`ce2c8cd9` actually wrote version 1 with all four launch identifiers,
the full runner identity, children and completion flag. The old reader
did not check the version. The unversioned test record never represented
the old writer. Keep the existing live synthetic runner and incomplete
flag, and all public dispatch, readiness, inventory, adoption, failure,
lease and nonmutation assertions.

K `91d349c8`, already in the upstream default before the port, introduced
the strict reader and schema 2 writer. The selected `e0b6bed` retains
both explicit versions. Run `test/kb_portable_test.rb` and
`test/kb_public_dispatch_test.rb` with the exact packaged K metadata,
selected D source and isolated Ruby environment. Check the current
writer shape against K's existing `ProcessReceiptTest` coverage. A
focused synthetic check may use the same four identifiers, schema 2,
`control`, empty `descendants`, `complete: false` and null
`tracking_error`. Keep legacy fields out of that record. No additional
test matrix, reader fallback, metadata change or production edit.

The retained-state constraint is real. Current K reads valid schema 1
with its original full identity and exit requirements. Never upgrade a
receipt in place, treat an incomplete exit as complete, accept mixed
fields or infer capture readiness from compatible management. Older
controllers cannot manage schema 2 runs. Finish each run with its owning
source before any controller downgrade and retain recovery evidence for
unresolved runs. See K's `cluster/runtime-contract.md`. This is a source
and test update only, with no cluster or package transition.

**D and E refresh.** The follow-up SSH check of all 35 canonical
defaults found three changed heads since the inventory. They are the
workspace, CZ configuration and generic runtime described here.
Published D `f52e2d03` and generic master
`afbdcbe4` diverge from `200bc3dd`. The four new default commits
affect archive preparation, recovery and portal behavior. They change
none of D's five paths, runtime inputs, authority corpus or host contract.
E's standalone 26.11 pin is distinct from the host selection below.
Keep published D evidence tied to its exact head. When refreshing D
onto the current default, verify patch equivalence, the combined
application and affected recovery checks, and publish before selecting
the replacement in E. The existing published D revision still satisfies
E's standalone dependency. Retain its exact published source for as long
as it is selected. Keep one logical update in E. A changed E revision
requires its own P lock and composition checks.

**P, workspace.** Wait for E's published revision and Y's clean Git
handoff. Own only the extension URL in `flake.nix` and generated
`flake.lock` in the workspace feature worktree. A fresh canonical SSH
check found shared and published workspace master both at
`c88847dbaa06dfc8ebeba45c7da328698a87d201` and read-only CZ master at
`7aaa0058287321a4115fa5651eedfd3e42349af0`. Preserve the explicit
`vpsfree-dev-workspace/dev-workspace` override matching CZ's
`devWorkspace` at `afbdcbe46d9246ea16ace99ab5ca1b2f739e1e4b`,
`sha256-OyVcmL6F2GTJk4JpvJCvSBPiUXqeZgtLfsBM5TuvTHM=`. This supersedes
the initial `200bc3dd` selection. Among 120 workspace and 170 CZ input
paths only the runtime itself advanced in each graph. All 16 resolved
runtime paths match between the two consumers.
The host-matched runtime retains `nixos-26.05` at `a5cc6f2c37`.
Preserve this edge until the host owner updates CZ. The workspace root
follows E's 26.11 nixpkgs. It passes that package set through the
extension to `dev-workspace.lib.mkPackage`. Keep the explicit override
and verify its complete subtree separately from E's standalone D
selection. Exercise the resulting mixed composition with the existing
Pi SDK, Node and model assertions.

**Workspace branch boundary.** Recheck both published defaults and
the local committed workspace master at the exclusive Git window.
Y `103e4a8c` was the sole feature commit since `34ac80c1`. Its owner
replayed only that commit as `ba047ecb` on published `c88847db`.
The intervening 15 tracking commits are already upstream. The only
other change is the runtime selection in the two flake files. Check
Y's range-diff, retain its routing, skill and checks, then compare the
complete Y and P series against current published master. Expect only
`AGENTS.md`, `skills/update-nixos-release/SKILL.md`,
`test/agent_instructions_test.rb`, `flake.nix` and `flake.lock`.
The separate K note correction can add only the named October note
if the lead includes that correction in the workspace feature series.
Keep unpushed tracking changes out of the feature ancestry. If shared
master advances locally again, reconcile its publication with the lead
before final rebase and review. Never publish shared master through this
feature. Protect an existing published feature ref with its exact lease
when rewriting. Repeat comparison capture after a head change.

Use scoped `nix flake update vpsfree-dev-workspace`. Compare both semantic
manifests. Preserve root follows, nested runtime identity, all unchanged
siblings, Pi and model/provider contracts. Confirm the pre-existing
extension delta from `eabf68d87b` to `17a05f2538` covers the cache option
selection. Leave maintenance inputs alone. Evaluate the package, Y's
composition checks and `test/deployment_contract_test.rb`. Run
`bin/check-dev-workspace-deployment --workspace-root PATH
--configuration-root PATH` against a read-only export of CZ's current
default. The checker compares the GitHub identity and portal site.
Independently verify the NAR hash and descendant graph. If either
default advances, preserve the newest verified matching pair. Report
an actual mismatch before finalizing P. After review run full
package and composition checks. Restore previous extension and lock as
a pair to recover. No switch, installation, host edit or deployment.

## Y, reusable workspace skill, ready independently

One owner may start now in the **coordination workspace feature worktree**.
Complete Y's edits, tests, commit and branch publication with exclusive
Git access before handing a clean tree and exact SHA to P. P then owns the
next exclusive window on the same branch. No concurrent index, hook, Git or
flake edits. If P started first, reverse the handoff order. Recheck both
sets of assertions at the combined SHA. The lead retains shared tracking.

- Own `skills/update-nixos-release/SKILL.md`, the concise route in
  `AGENTS.md`, the skills mapping and composition assertions in
  `flake.nix`, plus `test/agent_instructions_test.rb` for routing.
  Use the bundled skill-creator guidance. Keep standard auto-discovery and
  short YAML name/description for vpsFree workspace NixOS or nixpkgs
  release upgrades and ports. No extra script, bundled manual, new runtime
  dependency, change to inputs, lock, profile or installed skill directories.
  The existing AGENTS file has 19 bytes of headroom under 16 KiB. Tighten
  nearby wording without losing meaning or test coverage to fit the route.
- Capture the durable decisions. Inventory the requested scope including
  real remotes, aliases and prior integrated work. Follow input edges from
  each root through overrides, source-only imports, tool/CI pins and
  channel/role precedence. Confirm refs and exact revisions against upstream
  release metadata such as `lib/.version`. Separate stable targets from
  moving tracks, state, history, compatibility and immutable kernel inputs.
  Check platform support and ABI before retiring any path. Use the owning
  project's port guide and updater first, including its documented release
  ref switch when a channel update cannot cross refs. Regenerate focused
  locks, compare effective versions and hashes, publish providers before
  exact consumer pins and preserve intended host/runtime pairing.
- Point to the workspace's routed procedures and owning repo guides by
  workspace or project path. Include durable links to all four guides
  from the packaged skill, with current names and default branches.
  [vpsAdmin](https://github.com/vpsfreecz/vpsadmin/blob/master/PORTING.md),
  [vpsAdminOS](https://github.com/vpsfreecz/vpsadminos/blob/staging/PORTING.md),
  [CZ](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/master/docs/operations/porting.md)
  and [ORG](https://github.com/vpsfreecz/vpsadminos-org-configuration/blob/master/PORTING.md)
  own the release procedures. Confirm paths against Git at the selected
  revisions. Scope future work to the requested projects.
  Preserve separate qualification of staging and production, old/new
  userspace, kernel, persisted state, rollback and mixed services. Require
  relevant focused evaluations and package/fixture checks, record exceptions
  and verification gaps, distinguish publication from integration and
  activation. Exclude current version numbers, SHAs and rollout receipts.
- Extend `previous.extensions.skills` alongside `update-codex`. In
  `pi-runtime-composition` check both catalog entries and the actual new
  `share/codex/skills/update-nixos-release/SKILL.md` against its source.
  Check the AGENTS route resolves to the tracked skill. Run skill-creator's
  `scripts/quick_validate.py`, Ruby instructions tests, link and size
  checks, Nix parse and candidate derivation evaluation. Walk through a
  ref-less consumer and a channel switch, and verify an unrelated ordinary
  package update falls outside scope. After review build the candidate
  composition and agent-instructions checks. Record SHA and packaged file
  evidence. Recovery is a source revert. No profile switch or activation.

## Shared kernel preflight for F, T, W, K, I and E

This is x86_64-linux metadata evidence for the 14 December candidates.
Each owner still verifies the actual plan from their selected source.
The [kernel CI job](https://github.com/vpsfreecz/vpsadminos/actions/runs/49031889499/job/150817691625)
checked out `606b161262f37582f61c52b2ba318cd79f4a90d4`, built
`ci-toplevel-kernel-6_12_121-r1` and completed the cache copy and profile
steps. For `workflow_run`, `kernels.yml` selects the detected staging
revision. Check the actual checkout in the log.

I evaluated that OS revision, `ce7d6e43d068bd82191413b4c3bcb5adeeb01343`
and consumer `ecec859f124a3ceb6df0eced42f7d9993f5a54d5` with
`nix --offline eval --read-only --impure --option allow-import-from-derivation false --json --expr`.
Use `builtins.getFlake "github:vpsfreecz/vpsadminos/<rev>"` and
`lib.vpsadminosSystem` with `os/configs/qemu.nix`, `boot.kernelVersion`
6.12.121, `boot.kernelBuildRevision` 1, builtin ZFS enabled and live
patches disabled, matching `nix/flake/packages.nix`. The CI module adds
references to the toplevel. Compare `config.boot.kernelPackage`,
`kernelForBuiltinsConfig`, their dev outputs and configuration files,
`zfsBuiltinPkg` and `zfsUserPackage`. All matched across the three
revisions despite the stable nixpkgs input changing from `66c57d83`
to `ff8c1669`. The OS catalog `os/packages/linux/catalog/6.12.121.nix`
retains recipe v1, builder nixpkgs `3c1b4aef12`, Linux `06c6191d10` and
ZFS `481845fca6` with `zfs235-free-account.patch`.

The test framework's two-machine projection confirmed separate boot
paths and string contexts. Compare the exact kernel store prefix before
`/bzImage` and its evaluating derivation. The same Linux version occurs
in three distinct derivations here.

- F and T service guests, F status, W and I fixtures, K services and E
  service and DNS guests use NixOS test defaults. The OS framework's
  `tests/configs/nixos/base.nix` selects `linuxPackages_6_12`.
- Check vpsAdminOS nodes on F, T, K and E against the builtin ZFS
  kernel, including K's tank fixtures. Check the actual machine list
  for each suite.
- The image builder is separate. Nixpkgs `vmTools.runInLinuxVM` uses
  `linux` by default. I verified the OS test framework's package import
  gives the stock 6.18.67 derivation and modules for that alias. K's
  inner guest in `tests/suite/kb/kvm-guest.nix` uses the same default.
  E's owner also confirmed it for the separate host-migration VM.

For a suite exported by `mkTests`, inspect only boot paths and reference
names. Set `suite` to the actual test attribute in Bash and use the exact
local candidate with its inputs already available.

```bash
set -o pipefail
nix --offline eval --read-only --no-write-lock-file --option allow-import-from-derivation false \
  --json ".#tests.x86_64-linux.$suite" \
  --apply 't: { json = t.text; refs = builtins.attrNames (builtins.getContext t.text); }' |
  jq -e '{machines: (.json | fromjson | .machines | map_values({spin,kernel})),
       drv: [.refs[] | select(test("/[a-z0-9]{32}-linux-[0-9].*drv$"))]}'
```

For K use `runtimePlan.machines` with the verifier's explicit inputs
and `builtins.getContext` on each kernel string. For E use the actual
`cluster-config` and smoke overrides from `test/devcluster_nix_smoke.rb`.
Retain any import-from-derivation refusal and identify the exact input.
A read of an already valid source under disabled builds and substitutions
is separate evidence. A generic projection cannot establish a consumer
match.

The following paths are relative to `/nix/store/`. The `.drv` rows
identify local evaluations. Every other row passed both metadata and
signature checks at the listed endpoint.

```text
https://cache.vpsadminos.org
8amzwnc6r27qs0zjlp3sbhhdbxwn3ddd-linux-6.12.121.drv
byqc6hi9hq658fvdhxlgin4z42j8hb7s-linux-6.12.121
psh9hmhkpc565rzgvj3xzny01yx6x7hz-linux-6.12.121-dev
13r1sv4pfj3j4gk8s1040k31inyxw114-linux-config-6.12.121
v5kcww6m2nalvrnhssk53ypz0zk0nka7-linux-6.12.121.drv
9qm11b6hv546gsp3rdcw3l88x95vxvlr-linux-6.12.121
p9v8q2mcrglgkp1wqn2bkdz77mlc1r46-linux-6.12.121-dev
ljs5mc6m14qc77hgz80307fjsj4gw73z-linux-config-6.12.121
n45xfhswg49ynjfgyfgjc0b3v489pwdf-zfs-builtin-2.3-vpsadminos-6.12.121.drv
zliq89s7pwwav2771ygiba8phvshrafp-zfs-builtin-2.3-vpsadminos-6.12.121
35kk8mq6sy36ag7wkvrqabz30h1awrx0-zfs-user-2.3-vpsadminos.drv
clbi3z1kxiw7xj5vcaiq587v534d7y7a-zfs-user-2.3-vpsadminos

https://cache.nixos.org
1i5icr3njhl61p80310dllnyqksp6wzb-linux-6.12.121.drv
kbsmqi9hbji5k2c6bqhvbmyhh2116fla-linux-6.12.121
273c7vigki0z9965rih9nadmq4lq47sa-linux-6.12.121-modules
mnf0qmfjhd8z1pgd5w7rlpqljw93m9ks-linux-6.18.67.drv
11lfb72yd5l6kwdsab5v761yh2rvlf8f-linux-6.18.67
c945cdm5c9kk80a72yf8gyh75cf5alhn-linux-6.18.67-modules
```

For each endpoint I used the following commands with the corresponding
absolute output paths as positional arguments. Both exited 0 for eight
OS outputs and four stock Linux outputs.

```sh
nix path-info --store "$cache" --json --option narinfo-cache-negative-ttl 0 \
  --option narinfo-cache-positive-ttl 0 "$@"
nix store verify --no-contents --sigs-needed 1 --store "$cache" "$@"
```

The stock cache advertises earlier derivers `xaj2zfh0` and `53k9lxap`
for identical output paths. Compare evaluated producer and consumer
derivations separately from signed cache outputs. Metadata alone leaves
payload availability, recursive closure, runner configuration and VM
behavior untested. Stop on unexplained differences or an unexpected
local kernel build. This check built and deployed nothing.

## Baseline inventory, 14 December 2026

The 37 bare clone names plus the workspace resolve to **35 distinct Git
sources**. Canonical SSH remote HEAD symrefs and object IDs at audit time
are below. The workspace is `aither64/vpsfree-cz-workspace`. Its working
master `ad03703e78f407dfdb89bf17082c46a32d38daf8` had the same active
source as the remote baseline. Sixteen sources have implementation
packages, four are read-only by user direction and fifteen have no
applicable stable release update. The aliases `workspace-services-os`,
`vpsadmin-kb-captures` and `vpsfree-mail-templates` resolve respectively
to workspace, vpsfree-kb-contracts and vpsfree-notification-templates.
Count each once. The dated defaults are real upstream defaults. Verify
fresh upstream before starting or refreshing a branch.

The scan parsed 28 tracked locks across 26 distinct sources, including
the Confctl example and the dated Pi bridge. It inspected 119 GitHub
nixpkgs nodes, 43 distinct revisions and 30 nodes originally selecting
`nixos-26.05`. The latter count includes repeated, historical and excluded
edges. For all revisions the upstream content of `lib/.version`
determines the release family. The 43 distinct revisions report 21 on
26.05, 19 on 26.11 and three on 27.05. The root `.version` is a symlink.
The scan followed the root's actual input paths, including follows arrays,
root overrides, source imports and original selectors. The short chains
below are **provider → OS → nixpkgs** unless labeled otherwise.
Package letters refer to the briefs above. These are pre-change snapshots.

| Project | Remote branch | Remote HEAD | Effective input and scope |
| --- | --- | --- | --- |
| blog | `main` | `87e0667eb542b62a48a6ccedf9c50622698e5354` | B. Direct `f3a73bcf5d`. |
| clankerdev | `main` | `156a7c043e543b5f4a51fc962d16e31bd6eaa00f` | No release dependency. |
| codex | `main` | `8703d32bd0ea5cf26768859a3dd476df906ba053` | Moving `nixos-unstable` at `bfc1b8a457`. No stable input. |
| codex-web | `master` | `aac93d0a3eaaa08b8fde5c9ecb8c051f53d238d2` | C. Direct `6aefcda940`. D imports source only. |
| confctl | `master` | `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` | Already 26.11 via OS `9f346619aa` → `66c57d8321`. Example stays unstable `a82ccc39b3`. |
| dev-workspace | `master` | `200bc3ddca3bc5706d9cbd59d07787a10898f9e6` | D. Root `a5cc6f2c37`, Pi's Darwin input excluded. |
| dokuwiki-plugin-vpsadmindoc | `master` | `f198173ed15dfa1fe124311fe45ae3c54914e7d3` | Unstable `e7a3ca8092`. |
| haveapi | `master` | `ce4ffa85fa147cd20d13b4d5e60ad6628f0445c0` | G1 CI only. Root unstable `c555305170`. |
| haveapi-client-php | `master` | `7dce7f17b51133145e57adbda8ebd7a006d10d29` | No release dependency. |
| linux | `vpsadminos-6.12` | `9ccd5d6597a6ddbe5b44fb885ddf96e4dbc332dd` | Kernel source reference. No active package-set selector. |
| ruby-lxc | `vpsfree` | `df19e1f287da338324db4dee6a2bac8340fc1154` | No release dependency. Source input to OS. |
| security-advisories | `2026-07-13-security-advisory-automation` | `5edb29b36cde83750663d6810120209932f192be` | R. Direct `569d578509`. |
| snajpagent | `master` | `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` | Already 26.11 `dd3cfcafd3`. Intel Mac toolchain `b6018f87da` is a separate 25.11 fallback. |
| ssh-exporter | `master` | `c1b481a68e00d90802aeb36730c68a19f3c17711` | No release dependency. |
| syslog-exporter | `master` | `4fc468357bfe1c6b4adfecda5b6642222d14298c` | L. Unlabelled exact `718f670e84` is 26.05. |
| terraform-provider-vpsadmin | `master` | `94cd1790b98272e68128ade64237bdf740bad684` | T, G3. `c45b205fc7` → `e9d55bada4` → `94c3211b0e`. |
| vpsadmin | `master` | `a2c7a56fdefe35cee716f757d49258659380b62d` | Excluded. Standalone OS `d1ef52fbac` → `3c1b4aef12`. Module checks already 26.11. |
| vpsadmin-go-client | `master` | `30ecb10f342b3504d74a9624608ac6cc67b4e363` | No release dependency. |
| vpsadmin-rust-client | `main` | `301d3ab1f5c1663aee64e95cec75c5360fd1ace2` | Unstable `fe13242281`. |
| vpsadmin-typescript-client | `main` | `957b5992a077823f3ae3f6b4315e25f26a9d49e9` | Unstable `3ec636362e`. |
| vpsadmin-webui | `main` | `7d5866a24e15d63e01f216edc7326cbb277ecb9f` | U. Root `5e2305d577`, `a65a4dfeb9` → `97045e5a5f` → `5e2305d577`. |
| vpsadminos | `staging` | `ecec859f124a3ceb6df0eced42f7d9993f5a54d5` | Excluded. Host and stable guests `ff8c1669a9`. Old guard G2 remains. |
| vpsadminos-org-configuration | `master` | `90712909d84aa386fc6411225c67202be9320922` | Excluded. Root `ff8c1669a9`, OS `9f346619aa`, already 26.11. |
| vpsf-status | `master` | `d126a1464ae5420d0ed22ca80fe67e0bf06f9dfe` | F, G4. `3f9b68adb9` → `650170d699` → `d80303f819`. |
| vpsfree-client | `master` | `56357098b914e19d3a0f2ed34896e5dbbd802e21` | No release dependency. |
| vpsfree-cz-configuration | `master` | `5241d35281dabe0314a8dd66c43a4d23f85e3094` | Excluded. Stable `66c57d8321`, staging and production both `64ac961a07`. See tracks below. |
| vpsfree-dev-workspace | `master` | `17a05f25385a49b62007db87c1a0313e8f2b5613` | E. Root `d58a46e3bc`. Standalone runtime, KB and cluster pins below. |
| vpsfree-irc-bot | `master` | `869c6004d95a03bff902fb8297d06876e1f4ec1a` | I, G5. `3f9b68adb9` → `67fcc17372` → `3c1b4aef12`. |
| vpsfree-kb-contracts | `master` | `80dcb9796fe94d11136646cc951420aba860178b` | K. `8df386afd5` → `6bdf458fd9` → `5dfba62361`. Separate tools unstable. |
| vpsfree-maintenance-tasks | `master` | `ff42a5ae6e865b1b61952610726d6989fb94f6fa` | Historical messages cite upstream commits. No active selector. |
| vpsfree-notification-templates | `master` | `fae2038d6dedfb94ebfe22bbc31fc483eca1d640` | N. `9fc0648acc` → `8e44a51244` → `a9e6d84f9c`. |
| vpsfree-sms-gateway | `2026-06-15-vpsadmin-events` | `af7b3fafb780c849ae03e31712128ecb0749ec0b` | S. Direct `e8210c6499`. |
| web | `master` | `7fec3e3ccc5a1aa41bad7f06f83d01fa6cd15fe9` | W. `3f9b68adb9` → `837baf0405` → `ee48b147c1`. |
| workspace | `master` | `34ac80c1a0d515b1cdd233ba084b94042f0085a2` | Y then P. Follows extension `eabf68d87b` → `d58a46e3bc`. Host runtime retained. |
| zfs | `vpsadminos-release-next` | `481845fca6ae3f61ca2262c1a5693a58ae364650` | OpenZFS source reference. No active package-set selector. |

A bounded check of tracked names and content covered Nix, shell, workflow,
CI image, code, documentation, JSON, YAML and other manifests. It included
channel URLs, flake refs, exact tarball/archive URLs, source JSON, niv,
npins, fetchers and fixed revision fields. No additional active stable
26.05 owners surfaced. This covers the named defaults and tracked source.
Local profiles, secrets, generated runtime state, deployed machines,
arbitrary branches and non-workspace dependencies' own releases were
outside the audit. Dated work, archive and notes are separate references.
Previously published feature heads do not establish deployment status.

### Release and ownership evidence

Upstream advertised the NixOS channel `nixos-26.11` at `ff8c1669a9`,
the distinct `nixpkgs-26.11` at `58e53358af`, `nixos-26.11-small`
at `0f42dccda3` and `release-26.11` at `72cb5afb02`. The latter
three are different release or evaluation tracks. Use the existing
NixOS family. There was no matching `nixpkgs-26.11-darwin` branch.
`nixpkgs-26.05-darwin` remains available at `9338f65de9`. Intel Mac
support ended in 26.11. The Darwin compatibility edge in Pi is
`c19db427a1`. Its owner is upstream Pi. Preserve that input and the
separate unstable Node toolchain. Check T and F independently against
the last supported Darwin packages.

`nixos-unstable` can report 26.05 in old snapshots, including codex,
Confctl's example and impermanence's `e4bae1bd10`. Other moving
snapshots report 26.11 or 27.05. None of these selectors designates a
stable release update. The two exact, ref-less nixpkgs sources in the
default locks are syslog-exporter's 26.05 input and vpsAdmin's
`nixpkgsModuleChecks` at `ddb397fda8` on 26.11. The old CI guard
tool's own historical lock separately selects `8b8c811c7c` from
`nixos-26.05`. The new Confctl head includes `d8ab7d4` for guarded
updates, `8125a88` for netboot nginx and the OS update at `a5f0d8a`.

At inventory time E's own runtime at `832d9f1a6a` and P's explicit runtime
at `200bc3ddca` each selected `a5cc6f2c37`. The later workspace and CZ
refresh to `afbdcbe4` retained that leaf. Those are separate from E's
root `d58a46e3bc`. The composed and standalone cluster fixture graphs
use OS `15802517e2` → `21a67dc470`, with provider `5c76e32904`
following that OS. The separate KB edge is
`ce2c8cd935` → `939159f27b` → `6bdf458fd9` → `5dfba62361`.
The two development cluster subflakes have no tracked locks. The OS
defaults to staging. Installed launchers can override it with a session
worktree or canonical staging and use the session provider worktree.
A source fixture pin does not retarget an existing cluster.

For documentation, update the active toolchain and guard instructions
identified in L and G, new platform notes in T/F, the dated work log in U
and reusable procedure in Y. Preserve Confctl's illustrative 25.11 to
26.05 example, historical documentation, guest release names, test
evidence, persisted `system.stateVersion` and the matching CZ WebUI
instructions. Preserve `maintenance/2026-11-24-pi-discard` as a fixed
recovery bridge against workspace `b095ac05`. Avoid version churn in
unrelated guides, templates and site content.

### Read-only ports and rollout tracks

The four excluded defaults were rechecked by SSH at the inventory heads.
The [active OS port](../2026-12-01-vpsadminos-nixpkgs-2611/state.md)
and [earlier preparation](../../archive/2026-11-22-vpsadminos-nixpkgs-2611/state.md)
are references. Git ancestry at these heads establishes the following.

- vpsAdminOS staging contains the actual port
  `606b161262f37582f61c52b2ba318cd79f4a90d4` and additive templates
  `e6528c634bbec20bc66bb9e93c6ee9a05eac5bb1`. The original December
  ref `df7fcee24` diverges by 7/81 commits. The November preview
  `7d58228a6` diverges by 8/135. Neither preview is the integrated
  port head. Staging's version and both stable Linux inputs are 26.11.
- The [kernel toolchain work](../../archive/2026-12-05-kernel-build-toolchains/state.md)
  including `907e5c082` and `1e7e7bfa9` separates kernel producers from
  current userspace. Keep `os/packages/linux/catalog` at `3c1b4aef12`
  for 6.12.113, .120 and .121, `64ac961a07` for 6.12.117 through .119
  and 6.18.49, and `d2ed99647a` for 6.12.48. They preserve ABI,
  cached outputs, module and livepatch identity. Keep historical guest
  and persistence fixtures at `9aa1957a97` and additive compatibility
  modules. A release edit there would invalidate their purpose.
- vpsAdmin master contains `14766f292` and `1fe3b39d7`. Its standalone
  OS still reports 26.05. It separately qualifies 26.11 module options
  and supports downstream overrides. Leave those pins, manifests, tests
  and release procedures in their owner's hands.
- The [ORG upgrade](../../archive/2026-12-13-nixos-26-11-upgrade/state.md)
  at `6a001901` precedes its integrated guide `90712909`. Its
  `os-staging` role deliberately retains `9f346619aa` via `c4972cad`
  and follows the root 26.11 package set. Confctl's own copy of this OS
  uses `66c57d8321`. Neither requires a newer OS solely for this release.
- CZ contains `c13c4d03`, its guide at `be6f933d` and Home Manager
  26.11. `nixos-stable` and `os-staging` use 26.11. Services use
  `a2c7a56fde` on stable with the staging OS. Web is source-only.
  Templates and WebUI use the service provider. Status follows stable
  directly and its older test-only OS edge `650170d699` → `ac588ef1c9`
  does not select the service package. The `dev-workspace` role sets the
  runtime boundary in P. Leave channel ownership intact.
- **Known CZ staging mismatch at `5241d352`.** The separate
  [OS port investigation](../2026-12-01-vpsadminos-nixpkgs-2611/state.md)
  reports four failing system and rollback evaluations for
  `stg/node1` and `stg/node2`. Staging maps OS `9f346619aa` on
  26.11 to `nixpkgsStaging` at `64ac961a07` on 26.05, which lacks
  `nix.daemon.enable`. This is a read-only overlap reported by that
  owner. This audit verified the inputs and did not rerun their builds.
- Production is a distinct 26.05 combination of `64ac961a07`,
  `f2b3b9820d` and `ddfc1510b3`. Its eleven direct users are
  brq/node5–6, pgnd/node1, prg/node19–25 and prg/backuper2. Do not
  promote any production channel based on staging changes. Old boot,
  livepatch, modules, node bundles, control sockets, rollback and mixed
  machine behavior remain the owning rollout's qualification concerns.

### Remaining dependencies and limits

E at `3cf2ea9` selects published D correction `f52e2d03` and published
K `e0b6bed`. P needs the verified published E revision and Y's exclusive
handoff. K's direct verifier correction and its fresh smoke are independent
of those pins within the boundary above. K and the VM consumers use
already published upstream providers.
No other in-scope release depends on a new upstream port. G3–G5 share
their respective consumer windows. Retained P runtime, upstream Pi,
Intel Mac exceptions, out-of-scope channels, old OS builders and test
fixtures are deliberate residuals. Record the final graph and any other
exceptions at the exact reviewed heads. This inventory records design
evidence. Implementation, review, CI and publication results belong in
[state.md](state.md). No runtime installation, integration or deployment
is included.
