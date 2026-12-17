# Moving active NixOS and nixpkgs inputs to 26.11

## Scope clarification

The user has already handled vpsAdmin, vpsAdminOS and both configurations
and their porting guides. Limit their release ports to read-only checks.
**A, G2, Z1, Z2 and Z3 are withdrawn.** No new pins, generated files,
commits or channel changes for those ports. The only vpsAdminOS site
configuration here is vpsadminos-org-configuration. Treat that as the
requested vpsadminos-configuration. Keep the composed runtime aligned
with the current host contract.

On resumption the user separately authorized investigation of the
[osctld shutdown blocker](#osctld-shutdown-investigation) and a targeted
fix if supported by evidence. This leaves the release ports closed.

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

Upgrade active 26.05 source selectors under project control. As requested,
keep the direct 26.05 Intel Mac fallback only in terraform-provider-vpsadmin
and remove Intel Mac support from vpsf-status. Otherwise preserve input
names, follows graph, owner, fetch type, stable/unstable split, platform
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

**Before the full diagnostic.** Full managed `kb/kvm#*` shutdown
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

### K, one full KVM shutdown diagnostic

**Completed by implementer0.** The focused attempt is closed. With all
prior runs joined, the brief allowed one local parent to determine
how far guest shutdown gets under the six-container workload. The
focused run proved the serial output path with just one container.
A smaller subset loses part of the shared pool state, and the pipe
control above rules out reliable early progress from a host tap.
Reproducing the exact local failure order with the same serial hook
justified one diagnostic outside the page matrix. Prior full runs took
43–73 minutes. The stock qualification requirement above still applies.

- Use fresh private attempt state and new untracked files under this
  session's `evidence/`. Preserve the prior harness, logs and roots.
  Repeat the offline identity and empty realization plan checks in
  `K-49369858354-attempt-1/verify-kvm-sideband.sh` for K `e02a187`,
  OS `ecec859f`, the same runner, locator, source input and KVM
  derivation above. Verify the fixture output SHA-256
  `7d84c59e2e210aa8129a4e2420c8369f74abf698ed3ab15f9502fcdc81db4458`.
  Recheck valid rooted outputs, KVM, CPU, RAM, shm, full workload
  disk capacity and TCP 10022/10443/10122. Keep the exclusive OSVM
  UDP 10000 guard through cleanup and the native resource reservations.
  Stop before launch on mismatch, contention or any proposed build.
- Use `test --fresh --jobs 1 --state-dir "$state_dir" 'kb/kvm#*'`.
  Match local failure `de89a6b0` in order, with **platform-defaults →
  storage → libvirt → networking → nfs-locking**. Both native
  `--test-order` modes shuffle scripts within a parent. Only one of
  120 permutations reproduces this order. In the process-local Ruby
  attachment, wrap protected `TestRunner::Executor#fill_queue`, call
  `super` once and validate the sole pending row before workers start.
  Require `kb/kvm`, those five names exactly once, one FIFO script
  worker, one effective attempt per script and ordinary success
  expectations. Reorder only that row's existing script objects in
  place. Preserve the runner's selection, examples in defined order,
  scheduler, state locks, resources, result handling and randomness
  elsewhere. Never patch global shuffle or edit either repository.
- Reuse the proven `after_test_run` hook only on success of all five
  ordered scripts, for node1 alone. Keep the fixed entry marker and
  redirect the single original `poweroff -f` invocation to ttyS0 with
  its status and serial-open fallback intact. Preserve virtio shell
  framing, 900-second deadline, services running until node1 stop,
  native reaper, forced fallback and destruction. No extra guest
  commands or timing changes.
- Before launch, check syntax and exercise the pinned queue without
  guests. Verify exact order and object identities, reject missing,
  duplicate, unexpected or multiple-parent inputs and check that
  unsuccessful tests leave shutdown untouched. Check the PTY and
  unavailable-console cases for single invocation and status. Bind
  the checked attachment by digest. Use the normal native monitor
  for one attempt only, with no retry on any outcome.

Record actual dispatch and completion order, the 2/2/2/9/2 example
results, container context, marker and last confirmed guest stage,
shell phase/status, elapsed time, runner exit and both QEMU exits.
Verify native cleanup, ports and lock release and reconcile owned roots.
Keep raw logs private. Missing entry or an earlier failure leaves the
shutdown question open. A stall after entry narrows the boundary to
the last demonstrated phase. A stop announcement alone cannot identify
a stuck container. Kernel power-down with a missing shell reply directs
attention to reply delivery or teardown. Normal exits demonstrate only
that the full workload can stop under redirection. Forced cleanup
remains a failure. Report and stop after this parent. No source fix,
provider change, deployment or further run follows from this brief.

**Result and remaining blocker.** Operation
`c944a816-5d44-4f4c-ad44-70d94da106b9` used the exact fixture and order
above. All 17 examples passed. The runner exited 1 after the shutdown
timeout. Both QEMUs required TERM, were reaped and destroyed. The
diagnostic is closed.

Node1's console recorded entry, pool and container lock acquisition,
export **starting** on the single pool `tank`, then all six stop
announcements from `tank:6` through `tank:1`. No subsequent state-wait,
daemon disconnect, unregistration, pre-system or runit stage 3 message
appeared. At 893.02 seconds the shell consumed the matching outer
status 124 frame (`replies_consumed`). In `osvm/lib/osvm/shell.rb`,
`execute_command` reserves five seconds for the protocol and two for
kill escalation from the 900-second budget. The guest timeout fired
and its reply reached the host before any reaper wait. The earlier
stock runs retain their own `output_read` results.

At OS `ecec859f`, `Commands::Self::Shutdown` calls
`Commands::Pool::Export` for the one pool. This run got past
`pool.begin_stop`, including the autostart drain. In
`osctld/lib/osctld/auto_stop/plan.rb` each worker announces its
container **before** `do_stop_ct`. With the default limit of four,
dispatching all six requires at least two earlier tasks to have
returned or unwound. Even an exception frees a slot. The count cannot
identify which stops succeeded. Lines 49–81 in
`osctld/lib/osctld/commands/pool/export.rb` wait for the stop executor,
check container states and call `pool.all_stop` (executor and hint
updater joins) before announcing unregistration. Nothing retained
distinguishes those waits or identifies a blocked container.

**Owner dependency.** The vpsAdminOS osctld shutdown owner needs
per-container stop and exit-cleanup outcomes plus executor, state
check and join progress at this boundary. The relevant shutdown paths
are unchanged at `4150aa5a`. The KVM test and fixture sources are
unchanged from `80dcb979`. The final NFS TERM and unmount, other nested
guests and storage mount establish no fixture fault. Pre-stopping
containers would remove the failing workload. This concluded the KB
diagnostic without a fixture change, longer deadline or OS repin.

### osctld shutdown investigation

**Completed by implementer0 in `6ef7d405`.** See the
[forced-stop findings and next check](#osctld-forced-stop-discriminator).
The brief below covers the original private observer, preflight, one monitored diagnostic
and evidence under a new ignored, untracked session `evidence/` directory
and fresh private runner state. Preserve all earlier files and roots.
The user permits an evidence-backed shutdown correction. No particular
production edit is supported yet. Keep project files unchanged for this
diagnostic. No service restart, host changes, port work or deployment.

**What is missing.** The original console and shell hashes match
`evidence/K-49369858354-attempt-1/kvm-full-sideband-terminal.txt`.
The guest disks are gone. The realized daemon's relevant Ruby files
match `ecec859f` and the same paths are unchanged at staging `2d722392`.
The shutdown owner releases the admission mutex for the operation.
Autostop workers use the already acquired container locks via
`manipulation_lock: 'ignore'`. No lock cycle is established. The
60-second exit promise alone cannot account for 893 seconds. The
helper response/read and reap, cleanup, executor drain and joins need
actual wait evidence. `osctl debug threads ls` reports registered
`ThreadReaper` clients and exit handlers. The executor creates its
own unregistered threads. The guest's lock registry is off.

**Single diagnostic change.** Use the installed test framework's
absolute external `VPSADMINOS_CONFIG` path. Its module sets only
`runit.services.osctld.environment.RUBYOPT` to require a small
store-backed Ruby observer. Limit it to the packaged node1 daemon's
`--no-supervisor` invocation, remove the diagnostic option there before
child inheritance and install only after the packaged classes load.
Check the supervisor-to-main exec path. Bundler 2.7.2 can cache the
preload before the child executes it. Remove only the observer's own
token from the child's live and saved Ruby options and verify ordinary
and unbundled helpers inherit no probe. No global method tracing during
the workload. Emit one fixed ready token on ttyS0 so a missing observer
is visible early. Arm once in the actual `execute_shutdown` owner,
after the successful workload, and disarm on return or unwind.

- Use transparent method wrappers for the minimum stage evidence.
  Associate each `AutoStop::Plan#do_stop_ct` worker with its container,
  distinguish `Commands::Container::Stop#execute` success/error from
  completion of the later autostart clear, and record
  `Container::StopHandler#run` entry, actual
  `Container::RunConfiguration#fulfil_exit` and handler return/error
  separately. A stopped state alone does not prove cleanup. Bound
  `Pool#autostop_and_wait` and `Pool#all_stop` with entry and outcome
  markers. The gap between them contains the state check. Preserve
  method visibility, arguments, blocks, original result, exceptions
  and every call exactly once.
- While shutdown remains pending, take at most three monotonic
  snapshots, for example at +45, +420 and +780 seconds. Include
  the shutdown caller, stop workers, relevant post-stop and exit
  handlers, executor and hint updater. Use `Thread.list` and bounded
  source-relative frames with location, status and thread ID. Retain
  the innermost wait and the first owning call sites. Where a worker
  awaits a helper, correlate native TID and direct child state/wait
  channel if available. Include the helper response `readline` at
  `container_control/frontend.rb:177` as well as process waits. A pipe
  read alone cannot identify the child operation. Avoid new daemon
  clients and lock acquisition in the sampler.
- Use short, bounded nonblocking serial records with elapsed times,
  synthetic IDs and fixed fields. No raw syslog, command arguments,
  exception messages, credentials or tenant data. Keep evidence private.
  Guard by daemon PID, contain observer errors and preserve stock
  shutdown even if the sink fails. Never wait for a sampler on the
  shutdown path. A missing sample is a coverage gap.

**Checks before the expensive run.** With the exact Ruby 3.4.13
binstub and gem environment, verify syntax and loading without daemon
startup. Exercise workload-inactive, supervisor, child and owner guards,
successful and raising calls, a deliberately blocked synthetic worker
and a failed sink. Check the observed ID, wait site, timing bounds and
unchanged results and errors. Reuse the previous queue and PTY controls
for unchanged code, retesting changed guards. Verify digests and prior
joins before creating any new resources.

Repeat the stock offline preflight from `verify-kvm-full-sideband.sh`
above. Separately evaluate the instrumented JSON using the installed
`evaluate-tests.nix` in the same environment as the runner. Compare the
actual plan and JSON to the stock hash above. Allow only the probe,
node1 service and dependent userspace outputs, including its toplevel,
squashfs and fixture JSON. Verify unchanged daemon package, kernel,
initrd, ZFS, services guest, disk definitions, runner, boot parameters,
resources and test bodies. Check registered roots and exact cached
outputs. Inspect the dry plan before a bounded userspace build and root
the result. Stop for unexpected kernel/module or other unrelated builds.
Require an empty launch plan and verify the actual selected JSON.
The first connected dry plan included eight changed derivations, two
existing validators and 252.1 KiB of substitutes. Only node1's toplevel
and squashfs differed in the JSON. Recheck against the final observer.

**One attempt.** Reuse the full-order harness and node1 serial hook
from `c944a816` in new files with exact hashes and fresh paths. Preserve
the same K `e02a187` and OS `ecec859f`, five scripts in the recorded
order, 17 examples, six containers, worker limits, 900-second deadline,
service ordering, reaping and fallback. Recheck capacity and guard
ports as above. Budget 43–73 minutes plus measured preparation. Record
the last positive per-container and shutdown stages and repeated wait
locations. Stop after one result, including non-reproduction or a failed
probe. Prove runner and both guest exits, native destruction, lock and
port release. Preserve uncertain resources for exact recovery.

**Decision after evidence.** Return the first supported wait chain and
a minimal regression case to the lead and architect. Distinguish an
outstanding stop, asynchronous exit cleanup, missing worker completion,
state verification and either join. A blocked frame alone proves no
cycle. Require a demonstrated mechanism and a failing focused control
before selecting a correction. For a supported change, use the relevant
`osctld/spec/osctld` suites for shutdown, auto-stop, container stop,
exit handler and executor under the repository's `nix develop .#rspec`
environment. Follow the osctld native extension setup in
`.github/workflows/scripts/run-rspec-all.sh`. Preserve cancellation,
identity, lock ownership, cleanup, error reporting and live-state
compatibility. No API, persisted format
or rollout change is planned. Remove the private config and attachment
by leaving them unset in a fresh attempt. After checks and review,
qualify the exact corrected provider with the full stock
`kb/kvm#*` parent, ordinary scheduler, no diagnostic settings, all 17
examples and both graceful guest exits. A redirected run or forced
cleanup cannot qualify it. Record the actual script order and any
remaining gap in reproducing the failing sequence.

### osctld forced-stop discriminator

**Completed by implementer0 in `03ee0bfd`.** See the
[PID namespace findings and next check](#osctld-pid-namespace-drain).

**Finding at the full workload.** On K `e02a187` and OS `ecec859f`,
`6ef7d405` passed all five scripts and 17 examples. The private
fixture SHA-256 was
`78a771fcfebcbb15ab8868a50c584a10b6167d1b95a11c34b6bda36ac2874675`.
The console SHA-256 was
`ff1911750006953d49ad88eadf782905fbd00020f5146091019e641e5bfb7b98`.
Containers 6 (NFS), 3 (libvirt without a domain), 1 (defaults) and 2
(storage) fulfilled exit and returned through auto-stop in under 15
seconds. The two pending workers belonged to 4 (NAT) and 5 (routed),
the containers with running libvirt domains at the last workload checks.

| Elapsed | Evidence for both workers |
| --- | --- |
| 45 s | The parent awaited the graceful reply at `container_control/frontend.rb:177` from `container_control/commands/stop.rb:39`. The children were in `do_sys_poll`. |
| 420 and 780 s | The same workers awaited new children at `frontend.rb:321` via `stop.rb:56,81`. The forced helpers retained their identities across both samples in `unix_stream_read_generic`. |

The frontend reaped both graceful helpers after unsuccessful results.
The workers passed the freeze wait and both cancellation call sites.
They had yet to receive forced results. The pool was waiting for
these workers. Neither a stuck graceful response, the later exit promise
nor a pool join explains the late samples. The shell consumed guest
status 124 at 893.02 seconds. The runner exited 1. Both outer QEMUs
required TERM and were reaped and destroyed.

**Unresolved call.** The normal shutdown path passes the notice to both
runners on fallback. When that message is present the forced runner calls
`ct_wall` before `do_kill`. Attach can wait on Unix sockets. Its flags
request only personality setup, so the freeze alone does not establish
that an attach child was frozen. The other candidate is
`lxc_ct.stop`. In vpsfreecz/lxc `267e7844`, `src/lxc/commands.c`
lines 1105–1165, the client waits for socket closure. The monitor sends
the stop signal and on cgroup v2 calls `__cgroup_unfreeze(..., -1)`.
`src/lxc/cgroups/cgfsng.c` lines 4434–4477 can wait indefinitely for
a `cgroup.events` notification. A wait channel cannot tell those
operations apart or prove a missed notification.

**Released brief for implementer0, subject to lead allocation.** Keep all new
control, observer, runner and evidence files in a fresh ignored,
untracked session directory and use fresh private attempt state.
Preserve the previous probe, receipts and roots. Reconcile previous
resources before reuse. No project edits or automatic retries.

1. Reuse `evidence/K-osctld-shutdown/` packaged controls with daemon
   creation and host cleanup intercepted. Drive the real stop frontend
   with a running synthetic container, normal message and a failing
   graceful result. Stub privileged and guest actions. Keep the actual
   `fork_runner`, response pipe and runner dispatch. Separately block
   the notice attach and native stop substitutes briefly on controlled
   local sockets, release them and prove both labels, correct order,
   child reap, original results and errors, and label restoration.
   Check absent notice, successful graceful and shutdown-only paths,
   unavailable observation and no activation on other calls. Bound
   the control and collect its own children. This proves classification
   and the second notice without attributing the guest stall.
2. Keep the previous arm, environment cleanup and parent-only sampler.
   Only during the matching inherited `:kill` call in the direct fork
   child, save and restore its own `/proc/thread-self/comm` in
   `ensure`. Use fixed labels of at most 15 bytes for `ct_wall`,
   its attach and the actual LXC stop call. Preserve visibility,
   arguments, blocks, outcomes and one invocation each. Linux
   `06c6191d`, `fs/proc/base.c`, allows this same-thread-group write
   after switching user. Keep all observer errors harmless. No added
   inherited descriptors, ptrace, signals or control requests.
3. At the existing bounded samples match each child to the active
   worker by parent, TID child list and process start identity. Emit
   only recognized labels, wait class and prior fixed fields. Correlate
   the actual payload's freeze request, frozen/populated bits, monitor
   and init state/wait, and any attach child. Use the existing freeze
   argument and the daemon's cgroup view, without new daemon locks. Where
   available report whether the matching monitor holds this payload's
   `cgroup.events` open with an event wait. Bound reads and output.
   Ambiguity or inaccessible data means unknown. Keep names, paths,
   arguments, socket data and raw guest logs out of the report.
4. If the controls distinguish both waits, the smallest faithful
   guest check uses the pinned runner once at the same pins with
   `test --fresh --jobs 1 --state-dir "$state_dir" 'kb/kvm#networking'`.
   It creates both Debian containers, starts both named domains and
   runs all nine examples. Verify the actual new ID mapping and
   last known guest states. A direct `--kill -m` on a toy
   container omits the graceful failure, repeated notice and live
   domains. The reduced workload omits the other four containers.
   Confirm the actual graceful-to-forced transition and freeze barrier
   before comparing stalls. A clean subset leaves the full case open.
5. Drop the queue override. Verify sole-script selection, successful
   node1-only arming, PTY and fallback controls. Repeat the previous
   signed plan, stock fixture comparison, roots, capacity and port
   guards. Allow only the probe and dependent node1 userspace and
   fixture changes. Keep Linux 6.12.121, ZFS, initrd, daemon package,
   services guest, resources and test bodies identical. Require an
   empty launch plan. Preserve the stock notice, 300-second default,
   single poweroff, 900-second budget and native cleanup. Budget 2–5
   minutes preparation and roughly 30–45 minutes monitored, including
   cluster start and a possible teardown timeout. The networking script
   took 19.8–21 minutes on an already running cluster.
   Stop after one result. Preserve hashes and stage evidence, prove
   runner and both guest exits, destruction and lock/port release, and
   retain uncertain resources for exact recovery.

**Decision gate.** A repeated notice/attach label localizes a wait
before the kill. A repeated native stop label requires monitor, init
and freezer evidence to identify what prevents completion. Neither
alone authorizes a correction. Require a failing focused regression on
the actual demonstrated dependency, a passing corrected control and
a negative control covering the other branch. In
`osctld/spec/osctld/container_control/commands/stop_spec.rb`, combine
a failed graceful attempt with a notice and verify the actual forced
dispatch. A wall fix must still notify the graceful path and allow
exactly one forced stop. A native stop fix needs the observed monitor
or init condition in its regression and must work without a message too.
Preserve timely ordinary
notifications, shutdown-only refusal, explicit kill and timeout
fallback, owned cancellation and thaw on failure, monitor progress,
helper reap, real exit cleanup and error propagation. Never count a
lost reply or a forced guest teardown as successful shutdown. Apply
the native checks and review above, then require a fresh, unmodified
full `kb/kvm#*` on the exact corrected provider, all 17 examples and
ordinary exits of both guests. No deployment or port changes.

### osctld PID namespace drain

Both censuses are complete. See the [observer correction](#osctld-census-after-an-empty-child-list)
and [forced-stop fix](#osctld-forced-stop-notice-ownership).

**Result.** In `03ee0bfd` on K `e02a187` and OS `ecec859f`, the single
`kb/kvm#networking` script passed all nine examples. Container 1 ran the
NAT domain and 2 the routed domain. Both restarted their domains and
passed the final workload assertions. Their state during shutdown was
unsampled. The private receipt is
`evidence/K-osctld-forced-stop/terminal-03ee0bfd.txt`. The fixture and
node1 console SHA-256 values are
`3bd461d3ece76b32a717648d6cd65f46d19542780d77b5697855c27a3201bf7b` and
`24e2ce0238097df5f334218355c87b38aa7911dc5376e9212b7b94e7163a2d3b`.

Both workers awaited graceful replies at 45 seconds. Both freeze
barriers returned near 304 seconds. At 420 and 780 seconds each worker
was waiting at `frontend.rb:321` on the same forced child across samples.
Both children were in `kb-lxc-stop` and `unix_stream_read_generic`.
This places them past the second notice. Both monitors were sleeping in
`do_epoll_wait` with no matching events descriptor seen. Both payloads
reported freeze, frozen and populated all zero. Both matched init tasks
were in state `I` at `zap_pid_ns_processes`. No stop completion followed.
The shell received 124 at 893.04 seconds. The runner exited 1 after
2,648 seconds. Both outer QEMUs required TERM, were reaped and destroyed.
The owner verified process exit and lock and port release. No surviving
record identifies the remaining tasks. The evidence supports neither a
notice change nor a monitor unfreeze workaround.

**Kernel boundary.** On Linux 6.12.121 `06c6191d104083b0d667f12bc3b7e9df20f2c397`,
`kernel/pid_namespace.c:170–255` disables allocation, signals remaining
tasks and repeats `kernel_wait4(-1, ..., __WALL, ...)` to `-ECHILD`.
The observed idle sleep is the subsequent count wait. The target is
one PID for a leader or two for a nonleader reaper. The earlier wait
is interruptible (`kernel/exit.c:1699–1706`). Exit drops cgroup population
after address space, files and task work but before `exit_notify` reaches
this wait (`kernel/exit.c:619,942–967`, `kernel/cgroup/cgroup.c:6883–6894`).
Zero population is consistent with unreaped zombies. It weighs against
a task still executing in KVM in that measured subtree.

`kernel/exit.c:125–139` and `kernel/pid.c:133–164,346–367` distinguish
PID allocation from object lifetime. A surviving PID, TGID, process
group or session attachment can keep a number allocated. Once detached,
`free_pid` decrements the count, wakes at two or one, and removes the
entry before the deferred RCU put. An open namespace or PID handle or
that deferred put alone cannot explain this wait. The source accounts
for exiting tasks and zombies whose parents are outside the namespace.
Neither the counter nor a lost wakeup is observable in the prior log.

**Released diagnostic brief for implementer0, subject to lead allocation.**
Use a fresh ignored, untracked session evidence directory and private
attempt state. Reuse the previous controls, observer and launch checks.
Only extend the existing parent sampler and its tests. Preserve the
previous inputs, state, roots and receipts. No project, kernel, cgroup,
host policy, service, pin or rollout changes. No guest intervention.

1. At the two existing late samples, follow each matched forced stop,
   monitor and init. Verify that procfs and the observer use the same
   PID view. Open the active `/proc/<init>/ns/pid` briefly. Verify the
   monitor relationship, start ticks and init ↔ 1 round trip. Active
   membership survives loss of `nsproxy` (`kernel/pid_namespace.c:332–365`).
   On this x86-64 kernel, `NS_GET_PID_IN_PIDNS` and
   `NS_GET_PID_FROM_PIDNS` take an integer TID and return the translated
   TID (`0x8004b708` and `0x8004b706`, `fs/nsfs.c:217–261`).
   `kernel/pid.c:485–495` compares namespace identity at the target
   depth, including descendants. The pinned Ruby self-only check passed
   on the development host. Confirm both directions on the guest.
2. Walk numeric proc entries inside node1 across cgroups. Translate
   first, then inspect each matching group and its `task` TIDs, including
   init's group. Check membership and start identity around reads.
   Record a compact count and stable rows for non-init tasks. Include
   state, exiting flag, bounded role class, wait channel, payload
   relationship, real parent and tracer relationship. Use the verified
   init depth for the `NSpid`, `NStgid`, `NSpgid` and `NSsid` columns.
   Deduplicate positive IDs across those columns including init. This
   is a visible projection only. A group can survive its leader and
   attachments outside the visible set can escape this projection.
3. Prioritize a persistent non-init sleeper, a zombie's remaining
   threads, and any directly implicated external parent or tracer.
   Where possible match the child to its owning parent TID using the
   exact child list, and correlate a daemon TID with its Ruby wait.
   Close namespace descriptors before optional stack reads. Retain
   only bounded kernel symbols from matched tasks and owners, with
   start checks and explicit unavailable results. The boot config has
   stack support. Access still depends on `fs/proc/base.c:458–505`.
   Emit the census before stacks, in short private nonblocking serial
   records. Cap entries, elapsed work, bytes and rows. Count omissions,
   races and truncation. Preserve the existing failure isolation and
   shutdown timing. No host task scan, namespace entry in the guest,
   tracing, raw names, command lines, addresses, stack text or new
   child processes in the observer.
4. First exercise the same code under packaged Ruby in a disposable
   local user, mount and PID namespace with matching private procfs,
   bounded time and guaranteed collection of owned children. Prove a
   live nonleader thread, descendant translation, sibling exclusion
   despite equal local IDs and a parent-held zombie. A parent outside
   the target can create init and another child there, let the child
   exit, then let init exit while withholding the child's wait briefly.
   Verify the matched zombie and outside parent, reap the child and
   verify init can finish. This demonstrates a mechanism only. Check
   deduplication including a leaderless group, blocked or malformed
   stack reads, PID races, caps, failed sink and unchanged original
   controls. Do not spend a VM run on an unproven classifier.
5. After lead acceptance use at most one monitored attempt of the same
   networking command and attachment above. Repeat stock JSON and
   source comparisons, signed plan, userspace-only build allowance,
   roots, empty launch plan, capacity and port checks. Keep identical
   kernel, initrd, modules, guests except node1 probe dependencies,
   runner and workload. Preserve the successful-workload guard, single
   poweroff, notice, graceful fallback, 900-second budget and native
   cleanup. Allow a few minutes for preparation and about 45 minutes
   for the attempt. Inspect the retained console even if the wrapper
   only shows entry. Report exact hashes, task and owner correlations,
   coverage, outcome and all joins, destruction and releases. Preserve
   uncertain resources for exact recovery. Stop after one result.

**Fix gate.** Require the same residual identity or dependency in repeated
samples. For an outside-parent zombie, exclude surviving group threads
and establish the responsible wait path. Reproduce the omitted reap
and prove the owning correction drains it while preserving other
children, original errors, cancellation and exit cleanup. For a live
task require its actual blocking frames and a focused regression of
that dependency. A KVM workload alone does not implicate KVM teardown.
If only init remains visible, report coverage and the outstanding need
for actual `pid_allocated`, target and PID attachment evidence before
proposing a kernel issue. No automatic repeat, timeout change, fixture
pre-stop, monitor bypass or kernel rebuild. A correction needs a
separate evidence-backed brief, failing and passing controls, applicable
native checks and review, then the full unmodified `kb/kvm#*` acceptance
above with all 17 examples and both ordinary guest exits.

### osctld census after an empty child list

**First census terminal result.** The exact `evidence/K-osctld-pid-drain/`
fixture on K `e02a187` and OS `ecec859f` had SHA-256
`e1a7b6023ca5418ddaa2d1828025d6f96bd0c6ffb0cc4a9a7bbeb4d1466271b2`.
The node1 console SHA-256 was
`36f60c2e5048b20595edc089e625afa208ca8a8858eaaa534c22a8b13db42680`.
All nine networking examples passed in 1,471.38 seconds. Shutdown
consumed the framed 124 reply after 893.02 seconds. The runner exited
1 after 2,419.26 seconds. Both outer QEMUs required TERM, exited with
status 0 and were destroyed.

At 420 and 780 seconds the worker, forced helper, monitor and init
identities matched across samples for each container. Both helpers
remained in native LXC stop, both monitors in `do_epoll_wait` and both
inits in `I/zap_pid_ns_processes`. All payload bits were zero. Each
census counted two translated thread groups, two tasks and two distinct
projected numbers, with no row omissions, races, truncation or caps.
The scanner had checked each row's namespace translation, parent and
start ticks. This supports an additional visible task in each namespace
at both times. All four final views reported `raced` and one unreadable
entry. No task or owner row survived to establish the extra task's
identity, continuity, state, parent or blocking operation.

**Reproduced observer error.** Linux `06c6191d`,
`fs/proc/array.c:721–787`, emits zero bytes for a thread with no
children. Ruby 3.4.13 `io.c:3976` returns `nil` for that bounded read.
The original `Scan#bounded` called `bytesize` on it while checking
the outside parent's threads. The enclosing error handler marked
the entire view raced before rechecking the anchor. The isolated
control reproduced the exact suppression with a nonleader owner
between two threads with empty child lists. This explains how the
signature arises. The guest recorded no exception type or owner.

**Corrected probe released for implementer0 subject to lead acceptance.**
One corrected `kb/kvm#networking` attempt is the smallest demonstrated
workload that can recover those identities. The disposable control can
validate the observer but cannot identify the original guest's parent.
The previous guest no longer exists. Preserve all earlier evidence.

- Use the private `evidence/K-osctld-pid-drain-eof/` packet and fresh
  state. Treat a successful empty read as zero bytes. Keep missing,
  denied, truncated and capped inputs distinguishable. Isolate optional
  owner errors and retain the mandatory final monitor, init and namespace
  checks. Report a fixed owner class and separate process and thread
  start ticks. Do not rely on optional stack access.
- Require the original failure and corrected positive control on the
  same topology, including outside owner TID, stable reaper, held zombie,
  owner wait status 37 and all joins. Check a failed owner lookup preserves
  verified rows and an exhausted budget still reports partial coverage.
  Retain sibling, descendant, group, error, packaged fork and PTY checks.
- Before launch reconcile the failed attempt's exits and reservations,
  freeze and verify packet hashes, compare the actual JSON and signed
  plan, and repeat the previous capacity, root, port and empty launch
  checks. Allow only the probe and dependent node1 userspace changes.
  Preserve the same kernel, scripts, attachment, timings, native
  fallback and resource ownership. Budget about 40–45 minutes plus
  preparation. Stop after one monitored result and prove all releases.
- Compare both late samples against the forced helper, monitor and daemon
  by identity. Require a stable task, its actual state and owning wait or
  blocking frames before selecting a correction. For a zombie confirm
  absence of other group threads, the outside parent and the direct
  child relationship. Counts or role labels alone cannot assign blame.
  An incomplete census leaves the cause open. The preceding fix and
  unmodified full-suite acceptance gates stand. No production change,
  deployment or additional retry is released.

### osctld forced-stop notice ownership

**Corrected census.** The `evidence/K-osctld-pid-drain-eof/` attempt used
K `e02a187`, OS `ecec859f`, Linux `6.12.121` and fixture SHA-256
`8f8b1e3cc49169eacd5eddfad029f2a1a1f560f754455c876d7d52680efdf24d`.
The console SHA-256 was
`0cd31181cbb6fea0915fbf942d55da893e842b0b111d42b1a041c952a4589ee4`.
All nine networking examples passed in 1,526.18 seconds. The shell
consumed the framed 124 after 893.03 seconds. The parent failed after
2,472.28 seconds. The runner exited 1. Both outer QEMUs required TERM,
exited 0 and were destroyed. The operation has joined.

At 420 and 780 seconds the same tasks were present. All four views
matched with no omissions, races, read errors or caps. Each namespace
had init and one other single-threaded task. These are node1 PID/start
ticks, with the zombie's PID inside its container in parentheses.

| Container | Init | Outside stop helper and owning TID | Zombie |
| --- | --- | --- | --- |
| 1 | 3365/43056 | 23694/179474 | 23698/179478 (9069) |
| 2 | 11548/90483 | 23677/179452 | 23681/179456 (8117) |

Each untraced zombie was outside the payload. Its PPid and the parent's
thread child list matched the helper marked `kb-lxc-stop`, blocked in
`unix_stream_recvmsg`. Both monitors slept in epoll, both payloads were
unfrozen and empty, and both inits waited in `I/zap_pid_ns_processes`.

**Why shutdown cannot complete.** On OS `ecec859f`,
`osctld/lib/osctld/container_control/commands/stop.rb:29–56,90–99,127–131`
passes the same notice to the graceful runner and the fallback. The new
fallback process uses `fork_runner`, reserved for work outside the
container (`frontend.rb:31–40,241–246,283–323`). Its only attach is the
second `ct_wall` before native stop.

- In LXC `267e7844`, `src/lxc/attach.c:1650,1693,1714`, a transient
  process selects the container namespaces and clones with `CLONE_PARENT`.
  Linux `06c6191d`, `kernel/fork.c:2561–2568`, assigns the attached task
  directly to the transient's parent, the outside helper.
- A successful PID handoff leads to an exact wait. On negative attach,
  ruby-lxc `004bf35e`, `ext/lxc/lxc.c:767–784`, exposes no child PID.
  `runner.rb:95–109` returns failure, which the optional wall ignores.
  LXC documents lost handoff at `attach.c:1748–1758`. Even after receiving
  the PID, cleanup switches to it only after a successful transient wait
  at lines 1832–1851 and 1916–1917. The census proves parentage. The
  actual attach error remains unknown. Leave liblxc and ruby-lxc intact.
- STOP creates no child. It waits for the monitor socket to close
  (`lxccontainer.c:1162–1174`, `commands.c:1105–1165`). The monitor
  needs init exit (`start.c:421–425,651–663,2186–2199`). Init needs
  the outside zombie reaped (`kernel/pid_namespace.c:226–255`).
  Its owner is waiting for STOP and the daemon is waiting for its reply.

**Focused correction released to implementer0 under lead allocation.**
Use the existing vpsAdminOS worktree on `2026-12-14-nixpkgs-26-11-upgrade`
at `ecec859f124a3ceb6df0eced42f7d9993f5a54d5` for the regression and
the isolated correction. Keep the failing spec evidence on that exact source.
Own only `osctld/lib/osctld/container_control/commands/stop.rb`
and `osctld/spec/osctld/container_control/commands/stop_spec.rb`.
Preserve earlier evidence. No other project, kernel, runner, public
command or fixture changes.

1. Extract the raw message from the local options. Put a formatted notice
   only in the running graceful `:stop` or `:shutdown` exec runner's options.
   Do not send a second notice on fallback. No `fork_runner` gets a message.
2. Preserve `--kill --message` for both `ct stop` and `ct restart`
   (`osctl.8.md:936–940,969–978`). For a running container with an explicit
   kill notice, invoke `ContainerControl::Commands::Wall.run!` once with
   raw text and its normal banner under the existing operation lock.
   Complete this before forced teardown. Its own exec runner uses a leaf
   inside the payload and must exit and be reaped before freeze. Skip
   for absent notices and non-running, freezing or frozen containers.
   Handle the optional wall's `ContainerControl::Error` locally. Keep
   native stop and cancellation errors outside that rescue.
3. Preserve capture, parent thaw, payload freeze, abort, frozen wait,
   second abort, one external kill, reply and exact helper reap. Always
   thaw in the existing ensure and prune only on success. Preserve
   shutdown-only failure, setup diagnostics, exit promises and timeouts.
   No wait-any, signal policy change, guessed-PID cleanup or global reaper.

**Regression evidence accepted for the two-file fix.** The new spec on
unchanged `ecec859f` failed exactly at `stop_spec.rb:134` with seed 30708.
The graceful call had the expected notice. The external `:kill` also
received that notice alongside `timeout: 60`. See
`evidence/K-osctld-notice-fix/red-rspec.log`.

The retained `evidence/K-osctld-pid-drain-eof/` controls cover the two
mechanisms independently. In `forced-control.log` one real forked helper
called the simulated attach and STOP in sequence, with the original pipe,
reap and thaw. In `census-control-final.log` the outside owner's wait
released the actual namespace init from `zap_pid_ns_processes` on host
Linux 6.18.57. The reaper showed `S` there and `I` in the 6.12.121 guest.
The guest's `terminal-receipt.txt` ties both mechanisms together for
both containers at both late samples.

This evidence supersedes the proposed combined synthetic control.
No such control ran. Injecting a negative attach return would assume
an unobserved LXC error path. The correction removes the extra attach
from the stop helper regardless of how the child PID was lost. Keep
the existing controls as baseline evidence. Guest qualification below
remains mandatory.

**Checks and acceptance.**

- Require the same failing example to pass on the fix, with one graceful
  banner, unchanged timeout and one message-free fallback. Cover direct
  kill notice ordering and failure, no notice, non-running state, graceful
  success, shutdown-only refusal and stop failure with thaw and no pruning.
  Preserve exact child waits and unrelated child statuses.
  Use `nix develop .#rspec` and the osctld native setup in
  `.github/workflows/scripts/run-rspec-all.sh` for the stop, wall, runner,
  frontend, lifecycle and shutdown specs, then the complete daemon suite.
  Check syntax, changed-file RuboCop, `git diff --check` and required
  hooks. Keep one logical fix with its
  specs. Report exact base, head, patch, commands, results, remaining
  limitations and no migrations. Obtain mandatory independent review
  of the committed change after quick checks and before VM tests.
- K `e02a187` pins the old OS. For focused qualification use an isolated
  test composition selecting only the corrected OS on that base through
  `vpsadmin/vpsadminos`. Verify the runner's actual resolved source,
  installed daemon bytes and fixture JSON. Keep the original Nixpkgs,
  LXC, ruby-lxc, kernel `byqc6hi9…` (6.12.121), modules, initrd, services
  and test bodies. Check the graph and signed build plan before building,
  root needed outputs and require an empty launch plan. Recheck capacity,
  ports, previous releases and fresh test state. Stop unexpected kernel
  work. Cached staging `038600925` selects 6.12.122. Coordinate any
  rebase or consumer pin with the lead separately. Never silently change
  the control, stage a KB pin or qualify an unchanged old daemon.
- Under lead coordination run one monitored `kb/kvm#networking` on
  the corrected provider. Require all nine examples, both domains
  exercised and normal shutdown (allow 30–45 minutes). Stop on failure.
  A test-only source selection proves only that composition. Final
  acceptance requires the same reviewed provider and a fresh
  unmodified `kb/kvm#*` parent, ordinary scheduler, five
  scripts, 17 examples and both normal guest exits. Record actual order
  and runner outcome. Allow 43–73 minutes plus measured preparation.
  No observer, custom ordering, serial hook, pre-stop, changed deadlines
  or forced cleanup for acceptance. Prove reaping, destruction and
  release of reservations even on failure. No automatic retry.

The full parent depends on the focused pass and separate lead dispatch
below. Integration and deployment remain outside this brief.
There is no persisted state, CLI, protocol or mixed-node migration.
Reverting the daemon with its matching helpers restores prior behavior
and the shutdown risk. An already blocked helper needs its existing
operation's recovery procedure. New code cannot repair it in place.

#### Focused KVM provider and runner source

Accept the single provider selection in
`evidence/K-corrected-provider-networking/` for focused qualification.
The private wrapper retains K `e02a1879fc339124be27aecb5b87c5f15e1fe05d`
and selects reviewed OS
`37d43a5a48cdc2a89d032d688e965b2707c45672` through both OS aliases.
The stock and candidate graphs share 7,842 of 7,860 derivations. The
18 replacements cover osctld, version metadata, node1 userspace and
the fixture. Require exactly four changed fixture JSON values.

- Only node1's toplevel and squashfs change among boot artifacts. Keep
  both kernel and initrd pairs, services image, system and configuration,
  all scripts, test metadata, guest appliance and runtime settings fixed.
- Both `machines.*.sharedFileSystems.vpsadminos` values move together
  from `q80wsi8c…` to `v2w3raj5…`. K's `tests/suite/kb/kvm.nix` passes
  the provider source once. Its `cluster/nix/test.nix` exports the same
  tree to both machines. The bytes visible at `/mnt/vpsadminos` change
  on services too. The two changed files are the daemon stop command and
  its spec. Neither services setup nor the networking script reads them
  there. Use only the immutable store tree. The virtiofs mount declares
  `nofail`, with no explicit `ro` option. Splitting the sources would
  change the fixture contract.

**Private packaging and preflight belong to implementer0.**
Preserve the frozen selection, prior evidence and all roots. The runner's
embedded `gp828b8a…` was valid on recheck and shares the locked
`ff8c1669…` Nixpkgs NAR with `plv709pf…`. No source recovery is needed.
The stock locator points at K with the old OS. The two-file selector
`s6iqa0rh…` and its `hk266mdir…` locator omit K's services extension.
Neither qualifies the corrected provider. Use the separate immutable
snapshot `l49jd937m6b8xqm5xlr19p571qxq1gr8-source` with exactly three
regular files.

1. Copy the frozen `selection/flake.nix` and `selection/flake.lock`
   byte for byte. Preserve every input and the existing provider override.
2. Copy the sole original `tests/runner/extensions/vpsadmin_services.rb`
   from `a4z9dvbz…` at that same path. Compare the inventory and bytes
   with the originals, including SHA-256
   `5f4b4f97cef1eeb7b8f1ad838254d641af31510d7e395588a79d2b49af23cd00`.

Use the existing inner package `qxyk7ra9…/bin/test-runner` with
`TEST_RUNNER_REPO_ROOT` set to the new snapshot. The outer `s2ximqdv…`
wrapper hardcodes stock K. No Ruby preload, replacement hook, test config
or observer. Check the packaged CLI's normal extension discovery twice
on one instance. Require one machine-class subscriber, tagged services
resolving to `KbVpsadminServicesMachine` with API helpers and untagged
node1 retaining `OsVm::VpsadminosMachine`. Listing alone misses this.

Bind the snapshot NAR from `runner-source-metadata.json` to locator
`6jiiqaax…` and expected output `mc7wr072…`. Require the runner's
resolver to select that snapshot, the same provider identities,
`h3yxdd9z5fqminm8zdlzx6ir75a09smz-os-test-kb-kvm.json.drv`, JSON SHA-256
`2f1aa99be2c076856154ee72cb356bd0ecf09d4ec73b6df6d039b2197281aa1b`,
the same recursive comparison and unchanged fixture dry plan under equal
cache conditions. Account for already available paths by exact identity.
Only the separate local source-link derivation may change in the combined
plan. Stop on unexplained drift or missing inputs.

**Preparation passed.** The signed plan used `6jiiqaax…` in place of
the discarded `hk266mdir…` locator and required no kernel work. Separate
roots protect locator `mc7wr072…` and fixture `jm4q58cd…`. Native `ls`
returned only `kb/kvm#networking`. The realized JSON, installed daemon
and service configuration matched the reviewed packet. The offline
launch plan was empty. K retains vpsf-status `29853c36…`.

**The lead accepted the exact-provider CI gate for this attempt.**
vpsAdminOS workflow `49609875523/1` on `37d43a5a…` concluded **failure**.
Job `152859924214`, artifact `16943007098`, ran 299 scripts across 107
parents. 106 parents had the expected success. The sole mismatch was
an unexpected success of `incus/arch#latest`. The script installed
cowsql 1.15.10-1 and Incus 7.7.0-1, ran the nested container and stopped
normally. QEMU exited 0 without a signal and the runner destroyed the VM.
The inherited expectation covered a SQLite WAL failure in cowsql 1.15.9-1.
Staging commit `fb66b3bf7` independently removed that marker after the
1.15.9-2 fix. The osctld patch changed neither the test nor its expectation.
See `evidence/OS-49609875523-attempt-1/`. This disposition supersedes the
requirement for a green workflow only for the frozen qualification below.

**Release one monitored networking attempt under lead coordination.**
Use implementer0's frozen `run-corrected-networking.sh`, SHA-256
`acca27e4de702bf32e2c1125328e050fa37e45d4cddda2f93dfbd0cbd14a95a0`,
on K `e02a187…`, OS `37d43a5a…` and Linux 6.12.121. Keep all pins.
Do not rebase or substitute staging `a3ddc6dd…`. Recheck identities,
roots, empty offline plan, fresh state, capacity and ports. Hold the UDP
10000 lock through teardown. Require all nine examples, both domains,
the exact config, successful runner and log capture, and both normal
guest exits. Reconcile reaping, destruction and reservations on every
outcome. Park on drift or failure and preserve the roots. No retry.
The separate unmodified 17-example full parent remains required.

#### Full managed-page KVM acceptance

**Released to implementer0, conditional on focused success.**
Leave `d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8` fenced until the lead
reconciles its submission. Absence of state or an acknowledgement gives
no permission to relaunch. Proceed only after the lead accepts the exact
focused nine-example pass, normal teardown, terminal join and release of
its resources. The lead dispatches one separate monitored full attempt.
Allow 43–73 minutes plus preflight. This estimate sets no new deadline.

**Reuse the frozen composition.** The locator and fixture above resolve
the whole `kb/kvm` parent. Selection filters scripts at runtime. The
realized `jm4q58cd…` contains all five scripts, identical to stock K
`e02a187…` including their metadata. The four JSON differences above
are the complete allowed delta. This qualifies K with reviewed OS
`37d43a5a…` on Linux 6.12.121 only. K's published lock still selects
`ecec859f…`. Keep the three-file `l49jd937…` snapshot. Its two flake
files select the provider and its sole extra file permits ordinary
discovery of the byte-identical K services extension. None of the five
scripts needs another runner file from K. Use the stock inner runner
and environment above. No rebase, new pin, provider change or rebuild.

**Owner and preflight.** Use new private files under
`evidence/K-corrected-provider-full/` and an absent, short, private
attempt directory under `/tmp` with its own runtime directory. Preserve
the focused packet. Adapt only its host checks, paths, selector and
result verification. Record the command, launcher hash and operation ID.

- Verify registered protection and store validity for the runner
  `s2ximqdv…` including `qxyk7ra9…`, source IFD `2pryd751…`, locator
  `mc7wr072…` with its snapshot and fixture `jm4q58cd…`. Check the
  exact source, extension, locator and fixture derivations, JSON and
  installed `stop.rb` hashes against the focused packet. Require an empty
  offline plan with local jobs, builders, substitution and fallback
  disabled. Park on missing paths, identity drift or proposed work.
- The wildcard evaluates all test metadata. Native `ls 'kb/kvm#*'`
  must return exactly the five paths below once each. Match parent
  `kb/kvm`, empty test arguments, tag `kb-runtime`, label `kbPage=kvm`,
  one worker, one effective attempt per script and expected success.

  | Script under `kb/kvm#` | Required examples |
  | --- | ---: |
  | `libvirt` | 2 |
  | `networking` | 9 |
  | `nfs-locking` | 2 |
  | `platform-defaults` | 2 |
  | `storage` | 2 |

- Recheck read/write KVM access, at least 8 CPUs, 16 GiB available RAM,
  16 GiB free in `/dev/shm` and 80 GiB free on the shared store and
  state device. These are the prior single-parent admission thresholds.
  Keep both 4-vCPU, 4096 MiB machines and all disk sizes. Check TCP
  10022, 10122, 10443 and UDP 10000 free before and after acquiring the
  exclusive per-user OSVM lock for UDP 10000 under `/var/tmp`. Hold it
  through native teardown. Preserve the runner's suite lock and native
  port reservations. Stop on contention.

**One ordinary parent.** Invoke the same packaged `test-runner` once with
`test --fresh --jobs 1 --state-dir "$state" 'kb/kvm#*'`. Use the default
scheduler and record its actual shuffled order. Share one machine pair
across the scripts. No forced order, seed, Ruby preload, runner patch,
observer, serial redirect, guest override, manual pre-stop or teardown
change. Preserve in-script polling and command retries, stock virtio
shell, node1 `poweroff -f`, services `poweroff`, 900-second default,
native shell margins and reaper waits. No parent or script retry.

**Acceptance and recovery.** Require the actual suite `config.json` link
to the exact fixture and both logged boot tuples to match it. Verify all
five named successes, 17 distinct passing examples by script, no skipped
or pending results, one `expected_success` parent, runner and log capture
status 0 and a successful terminal monitor join. For each machine require
normal stop, reaped `qemu_exit` status 0, cleanup `SIGNAL: NONE` and
destroy. A shutdown timeout, kernel failure or forced QEMU signal fails
acceptance even if QEMU exits 0.
Reconcile both PID/start identities, runner and virtiofsd exits, removed
managed disks and sockets, released locks and clear ports on every outcome.
If incomplete or uncertain, retain ownership and report the exact gap.
Keep private logs, config link, hashes, statuses and roots for diagnosis.
Do not rerun, replace an uncertain operation or clean up evidence.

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

**Intel Mac support.** [Nixpkgs 26.11 drops `x86_64-darwin`](https://github.com/NixOS/nixpkgs/blob/ff8c1669a92f2e940794464130164ea73ed8c9a6/doc/release-notes/rl-2611.section.md#x86_64-darwin-26.11).
T and F use the existing 26.11 follows path for `x86_64-linux`,
`aarch64-linux` and `aarch64-darwin`.

- **T, terraform-provider-vpsadmin** retains `x86_64-darwin` on
  `nixpkgsIntelDarwin` from the last supported `nixpkgs-26.05-darwin`
  series. Keep the README support window. Check the provider, `get-token`,
  default package and both default and examples shells on all four systems.
- **F, vpsf-status** drops Intel Mac support. Remove `x86_64-darwin` from
  `systems`. Delete the `nixpkgs-26-05-darwin` input, its `outputs` argument
  and `packageSetFor`. Import the followed `nixpkgs` for packages and shells.
  Verify that the regenerated lock removes only the compatibility root
  edge and node, preserving the provider graph. Require exactly the three
  systems above in `packages`, `devShells` and `apps`, including removal of
  the empty Intel app set. List the supported systems in the README.

Force package and shell derivation paths for each supported system. Keep
the test runner, tests and test metadata on `x86_64-linux` only. Evaluation
alone does not establish a native Darwin build.

| Package | Files and checks |
| --- | --- |
| T, terraform-provider-vpsadmin | Own root lock, flake and platform note, plus G3. Respect isolated `flake: vpsadmin <old9> -> <new9>` commit. Verify Go 1.26, `make test`, `make test-get-token`, package and helper outputs, default and examples shells and VM discovery. After review use `make test-integration` or CI workflows case. No Terraform state, schema, examples, SDK, token operations or real applies. |
| F, vpsf-status | Own root lock, flake and README system list, plus G4. Use `make hooks`, `go test ./...`, `make i18n-health`, `nix build .#vpsf-status` and post-review status-page integration. Preserve metrics, JSON and asset layout. No production service or monitoring. Report exact head to the lead. |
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
Only T retains a direct `nixpkgs-26.05-darwin` input for Intel Macs,
locked at `9338f65de96e9bbec48f5ca71bdffd197cc3becc`. Verify that F
has neither the compatibility input nor an Intel Mac output. Upstream
Pi owns its own Darwin edge at `c19db427a1`. Preserve that edge and its
separate unstable Node toolchain.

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
identified in L and G, T's Intel Mac support window, F's three supported
systems, the dated work log in U and reusable procedure in Y. Preserve
Confctl's illustrative 25.11 to 26.05 example, historical documentation,
guest release names, test evidence, persisted `system.stateVersion` and
the matching CZ WebUI instructions. Preserve
`maintenance/2026-11-24-pi-discard` as a fixed recovery bridge against
workspace `b095ac05`. Avoid version churn in unrelated guides, templates
and site content.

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
their respective consumer windows. Retain P's matched runtime, upstream
Pi inputs, T's Intel Mac fallback, out-of-scope channels, old OS builders
and test fixtures. F retains no Intel Mac output or compatibility input.
Record the final graph and any other exceptions at the exact reviewed
heads. This inventory records design evidence. Implementation, review,
CI and publication results belong in [state.md](state.md). No runtime
installation, integration or deployment is included.

## Monitor recovery dependency — Revive Retry after a lost response

**Confirmed Important.** At read-only `dev-workspace` revision
`9dc522b121c16903d6d42ccde3c704246579f80f`, the server allocates a journal
ID before a journal exists. `journalExpected` records observed journal
progress. A failed receipt can therefore retry with the same two IDs and
the flag omitted. The server persists the attempt and starts work before
sending HTTP 202 (`portal/internal/web/server.go` lines 3515–3529, 3729–3747,
3983–4033 and 4072–4076, `operation_state_test.go` lines 1176–1246).
`static/app.js` lines 5434–5450 skip status recovery on that old receipt.
In the mocked browser, all four omitted/false cases below showed “Revive
failed” with zero status reads even after active session details arrived.
Both true controls reloaded once. The existing lost-response test drops
the initial Revive reply and exercises Retry only with a normal reply.

**Ready for lead allocation.** The D owner (`implementer2`) can prepare
a two-file patch against that exact revision in a private source copy
under this session's `evidence/`. Return the patch, digest and check results
to the lead. Only the recovery branch owner incorporates it. Leave peer
files and refs, this session's published D branch and all pins untouched.

**Browser contract.** Limit edits to `portal/internal/web/static/app.js`
and `portal/internal/web/read_cycle_browser_test.cjs`. In `retryRevive`,
retain the nonempty `receiptId` and `journalId` actually submitted. On
transport or response-body failure call `adoptLifecycleAfterRequestFailure`
with both IDs regardless of the previous `journalExpected`. Preserve
pre-submission errors, `target_changed` confirmation and refusal when an
expected journal is missing. Require Revive and both matching IDs for
new pre-journal adoption. Keep existing accepted-journal recovery rules
for replacement receipts. Use the existing status read, receipt-bound
polling and completion reload. No background work while idle, backend
change, API change or migration is needed.

**Focused acceptance.** Start with a matching failed receipt. Test both
status sequences with `journalExpected` omitted and explicitly false. Cover
a transport failure and an unreadable 202 body. Count two status GETs for
running → complete and one for already complete. Require exactly one Retry
POST with both IDs, one in-place reload, no resubmission and no redirect.
For a foreign kind, different journal, missing or different receipt, or
unchanged failed or paused receipt, assert no adoption, poll or navigation.
Keep the true controls. Show the regression failing on the original and
passing on the patch. From `portal/` with the flake's Node, run
`node --check internal/web/static/app.js` and
`node --test internal/web/read_cycle_browser_test.cjs`.

**Hold.** Keep the recovery branch, dependent pins and rollout on hold
until the owner implements and verifies the fix, supplies corrected history
and matching pin revisions, and the affected lanes pass independent
re-review. The separate cancellation finding and fenced K operation retain
their own gates. This brief authorizes no runtime or lifecycle action.

## Native monitor handoff after registration — released to implementer0

The earlier browser and cancellation fixes shipped in the separate
recovery rollout. This new user-authorized correction owns only the
native monitor handoff. **Keep `91ae98d1-3853-488c-b6cb-9307f0d94958`
fenced.** No live status reconciliation, cancellation, retry, replacement,
source command, KVM or deployment is part of implementation.

**Base and ownership.** Use the exact deployed generic `dev-workspace`
`27fb1af10869f7a4fb6aa174530854ba8447b34e` with its existing `codex-web`
`ce42c501ad6ac5736a17dc2416166840ead115ad`. Profile 382 and the operation
both select `/nix/store/4lbq3vvddj2v4mk3v47c0gzfivw38qss-dev-workspace-0.2.0`.
The package derivation's `7nyp06m9…-source` NAR matches the workspace lock.
Use a distinct session-owned worktree named `dev-workspace-monitor` and
branch `2026-12-14-nixpkgs-26-11-upgrade-monitor` from that base. Preserve
the independent D port at `f52e2d03`, peer refs, E/P and all live state.
Implementer0 owns both parts, focused tests and review evidence. Consult
implementer1 for the read-only timeline and architect0 for design.

**Diagnosis.** The exact project and thread exist. The utility rollout
records the bootstrap marker at 10:25:52.729 UTC on 16 December, recovery
activated both threads at .811, the operation saved `submitting` at .816,
and warm settings applied at .839. No matching SQLite submission, queue
entry, assignment turn, source receipt or event was found. The native
thread shut down about a minute later without an active turn. The binding
has eight managed conversations including the exact lead and no utility.
The helper discarded the underlying error. Confirm the deterministic
refusal below in a fixture before changing code.

- Under `portal/`, `cmd/workspace-portal/monitor.go` lines 333–387 wires
  the embedded SDK client. It still has `internal/workspacecodex/client.go`
  lines 61–85's lifecycle callback. In the pinned SDK, `codex/client.go`
  lines 5579–5603 and 4831–4843 update settings and resume before recording
  the send. `codex/lifecycle.go` lines 36–49 calls that callback before RPC.
  The utility has no conversation lineage. On binding schemas 3/4,
  `client.go` lines 786–789 and 875–904 require retained team policy
  (`cmd/workspace-portal/main.go` lines 132–169) and a current conversation.
  A standalone watcher cannot satisfy either check. Existing native tests
  clear the workspace name and use schema 1 with no catalog
  (`monitor_native_integration_test.go` lines 1440–1463).
- `internal/monitoroperation/launch.go` lines 146–184 saves intent before
  the send. On error `monitor.go` lines 204–208 returns a registered
  snapshot via `recovery.go` lines 120–133. Inventory only projects fields.
  `store.go` line 601 and `delivery.go` line 210 skip receiptless operations.
  By-ID `service.go` lines 485–493 can reconcile, but `recovery.go` lines
  19–38 still projects a proven unsubmitted preparation as launching.

### 1. Admit only the operation's own utility

In `internal/monitoroperation/{launch,types}.go` and
`cmd/workspace-portal/monitor.go`, pass the locked operation's exact
assignment to a narrow `internal/workspacecodex/client.go` entry point.
Use a private call-scoped purpose as for registered member creation, with
no import back into monitoroperation. Keep the existing SDK keyed send,
options, ledger and receipt validation. Validate before the SDK can write
warm settings and again at its single `thread/resume` callback. Accept
omitted SDK cwd only after verifying native metadata. Bind the exact
workspace/session cwd, root, incarnation, current lead, socket and original
epoch, ready authority and current binding revision, effective lead provider,
project, unforked utility, bootstrap, activation, policy and message. Reject
changed, held, canceled, retired or ambiguous targets. Keep maintenance,
lifecycle and provider-transition checks. Use the already locked identity
without reacquiring its locks. Keep the utility outside the roster.

Check `thread/start` as well. The generic callback can override the
requested provider with the session default (`client.go` lines 826–837).
Carry the same effective owner provider through exact creation if they
differ and verify it on resume. Never grant a generic resume, watch,
fork, team retry or provider fallback by cwd, project name or ID alone.
Leave normal lead/member admission, legacy sessions, Pi and CI unchanged.

### 2. Make handoff failures recoverable without resending

Own `internal/monitoroperation/{launch,service,recovery,store,delivery}.go`
and the existing worker composition in `internal/web/monitor.go`. Keep the
runtime → team → operation lock order. Re-read under lock and save only
durable evidence. Return a bounded stage and reason in existing
`Launch.Detail` on a registered failure. Never expose raw RPC output.

- For project, creation, bootstrap or activation errors preserve the
  saved request, attempted bits and all known identities. Recover only the
  original project/thread and verify the exact marker. No second thread,
  injection or implicit send. A missing or ambiguous identity after an
  attempted create, unverified bootstrap or failed proof stays explicitly
  uncertain and holds capacity. Preserve unchanged explicit same-ID
  recovery of nonterminal preparations where already supported.
- For a failed assignment, reconcile the original thread, action, message,
  envelope and options under the same lock. Only exact new-turn acceptance
  can persist `running` and project `launched`. Reject queued, steered or
  conflicting replies. A proven negative (including a verified unwritten
  SDK refusal) becomes `unsubmitted` with actionable detail and phase
  `registered`, never perpetual `launching`. Preserve the owner's choice
  to cancel that preparation. Timeout, missing process, idle thread or
  absent history alone never proves non-submission.
- Keep genuinely uncertain submissions fenced. Include unresolved
  `submitting` records in the existing bounded observation pass, even
  after cancellation, to recover later proof without by-ID polling.
  Share the existing cold reconciliation path. No new timers, scans,
  automatic send, bootstrap, activation or command. Preserve pass budgets,
  advance cursors and avoid rewriting unchanged uncertainty. Stop scheduling
  settled preparations. An accepted turn rejoins ordinary terminal
  observation and immutable event delivery. Keep unresolved effects fenced.
- Persist exact-owner cancellation before reconciliation. Only confirmed
  unsent, revoked preparations with creation accounted for release their
  slot via the existing `canceled-unsent` rule. `cancelled_before_launch`
  proves source suppression, even when native acceptance remains unknown.
  Keep unknown and accepted turns charged until resolved or terminated.
  Retain `source.go` lines 55–104's shared lock and digest-bound intent
  before process creation. Delayed or duplicate launchers cannot start
  after revocation or a prior attempt. Never interrupt a running command.
  Preserve independent quiescence, evidence, retirement and downgrade
  checks, owner-scoped missing-ID fences and older direct-command records.
  No new store, schema, policy version or migration.

### Verification and rollout boundary

1. In isolated fixtures, show red then green through the configured SDK,
   with schema 4, a distinct active lead, a catalog, active recovery and
   an unbound utility. Assert settings then refusal before turn/ledger on
   the base, then exactly one accepted assignment. Cover schema 3, legacy,
   lead provider override, stale proof, wrong purpose and ordinary denial.
   Use `internal/workspacecodex/client_test.go` and
   `cmd/workspace-portal/{monitor,codex_provider_monitor}_test.go`.
2. In `internal/monitoroperation/{recovery,operation,work_selection,delivery}_test.go`
   and `internal/web/monitor_scheduling_test.go`, exercise lost create,
   bootstrap, definite no-write, delayed acceptance, cancellation before
   and after acceptance, reopen, exact retry, foreign caller, failed save
   and capacity. Mirror CLI fallback, reopen, expose the gated receipt,
   run one ordinary pass **before** by-ID status and check inventory.
   Assert one project/thread/bootstrap/send where applicable and zero
   or one harmless append, never two. Check settled work costs. From
   `portal/` use flake Go, `go test -mod=readonly` on the affected packages
   with focused selectors, isolated provider state and tagged compile.
   Check formatting and diff. Update handoff semantics in
   `docs/{dev-sessions,workspace-portal}.md` and the monitor skill.
3. After commits, quick checks and independent review, verify the package
   check and managed candidate with its pinned native binary. Extend
   `cmd/workspace-portal/monitor_native_integration_test.go`'s
   `TestNativeMonitorOperation` (`live_switch_integration`) with a real
   marked fixture, disposable daemon, synthetic provider and sentinel.
   Exercise first-send loss before acknowledgement, normal completion,
   cancel and delayed delivery through MCP. Retain the existing suite.
   Report base/head, catalog, package paths, counts and exact results.
4. **Superseded by the [deployment and recovery brief](#monitor-handoff-deployment-and-original-operation-recovery).**
   Preserve the original registration across the authorized compatible
   transition. The lead reconciles it only after the fixed helper serves.
   Stop on a transition refusal. No pre-switch cancellation or KVM launch.

## Monitor handoff review remediation — released to implementer0

This addendum governs the three findings on `27fb1af1..72e8f7dd` and
supersedes the corresponding recovery and timing assumptions above.
Implementer0 owns the correction, tests, documentation and review evidence
in the same `dev-workspace-monitor` worktree. Start with the reviewed
`72e8f7ddab3792c9a0f318f7b14daf30b5be152a` and retain SDK `ce42c501`,
the existing wire and storage formats, selection indexes and launch protocol.
Keep `91ae98d1-3853-488c-b6cb-9307f0d94958` untouched. Use isolated data
only. This releases remediation and quick checks. Package, native and live
gates above remain closed pending review of the corrected range.

### Recover the original receipt across the schema-4 routing difference

On the predecessor, `portal/internal/monitoroperation/authority.go` lines
141–155 saved the effective lead provider. The generic creation callback
in `internal/workspacecodex/client.go` lines 826–837 could instead select
the session override or workspace default. The predecessor's `launch.go`
lines 135–168 validated the utility and persisted bootstrap and activation
before assignment without requiring those providers to match. The reviewed
head reuses the new execution predicate at lines 223–225 and 303–307,
blocking even a cold lookup of that original message.

- In `portal/internal/monitoroperation/launch.go`, separate cold receipt
  identity from execution admission. Keep strict provider checks for new
  creation, discovery, retry, activation and resume, including
  `internal/workspacecodex/monitor.go`. No provider fallback or rebinding.
  A receiptless `StartSource` must still prove strict provider identity.
- Share the proof between by-ID status, cancel, resolution and passive
  observation. Require the original socket's ledger, saved owner and
  activation epoch, both attempt bits, exact named project and ID, saved
  unforked utility ID, session cwd and materialized project membership.
  For a schema-4 submitting record with differing nonempty providers,
  require the exact derived marker and `VerifyHeadlessBootstrap` on that
  thread before consulting the ledger. The SDK checks unique rollout
  identity and marker. The old record lacks a separate creation-provider
  field. Today's default cannot reconstruct it. Restrict this exception to
  that positively identified retained utility. Keep the ordinary matching
  path's durable bootstrap proof and avoid repeated rollout scans there.
- Use the raw SDK's `ReconcileSendWithOptions` on the saved thread,
  envelope, message ID, `monitor-launch:<id>` and options. No roster
  routing or new policy. A successful authoritative unwritten result can
  persist `unsubmitted`. Only durable owner revocation plus accounted
  creation and no unresolved effects can free that slot. Exact new-turn
  acceptance saves the original receipt and stays charged through normal
  terminal observation, including after cancellation. Unknown, contradictory,
  queued, steered, mismatched or unavailable proof stays fenced. Never
  convert a provider refusal or empty history into a negative receipt.

### Account for creation before releasing capacity

The reviewed `launch.go` lines 132–151 save a returned ID and intended
marker before reading metadata. Lines 271–273 and 282–300 can bypass that
proof on cold recovery. `service.go` lines 525–545 save revocation first,
then `pi_operation.go` lines 281–291 and `store.go` lines 391–402 use the
resulting state for capacity. Keep the early ID as a recovery handle.

- Every path from attempted creation to a proven unsent state must first
  account for the original utility. Read the exact project and cold thread
  metadata, including for a saved ID or a uniquely rediscovered candidate.
  Check ID, cwd, native origin, no fork, expected managed provider and
  project. Before bootstrap only, accept omitted project metadata solely
  with positive fresh, unmaterialized proof as in `lifecycle.go` lines
  135–159 and SDK `HeadlessThreadMaterialized`. Missing proof capability,
  read errors, ambiguous listing and conflicts retain the fence. Once
  bootstrap was attempted, require its exact marker for uncertain bootstrap.
  Never replace the saved ID, inject again or infer success from marker text
  stored before injection.
- Persist cancellation even when proof fails. Keep the unverified candidate
  in `creating`, unresolved in inventory and charged across reopen. Audit
  the unsent fast path and `service.go` lines 581–589 so an ID by itself
  cannot certify ownership or release. A later exact owner status/cancel
  may complete proof and persist `canceled-unsent`. Preserve the existing
  no-create, previously proven unsent and independently resolved cases.
  Leave retirement's fresh idle proof and the source lock intact. No new
  recurring scan of preparations.

### Bound the passive lookup through cancellation and cleanup

`internal/web/monitor.go` lines 152–202 and 315–323 and
`internal/monitoroperation/delivery.go` lines 204–240 hold generation,
runtime, team and operation admission during observation. SDK
`codex/client.go` lines 5461–5486 and 5498–5516 can read two transactions
and persist recovered acceptance. `codex/submission_database.go` lines
71–102 start separate background ten-second waits. Passing an item context
only to the outer SDK call cannot bound these waits. A detached call could
still update the SDK ledger after admission ends.

1. Give passive receiptless `submitting` observation a narrow synchronous
   proof function in `internal/monitoroperation/{types,launch,delivery}.go`.
   It takes the item context and an immutable copy of the exact evidence
   inputs. Its only valid results are a matching new-turn receipt, explicit
   verified unwritten, or uncertainty. Share the cold proof and locked
   result validation with the foreground path. Keep the transaction, all
   monitor writes and the final decision in the parent. Never pass a
   mutable transaction or a send-capable interface to a background task.
2. With this pin, isolate just that passive proof in one private invocation
   of the same portal executable. Wire it in `cmd/workspace-portal/{main,monitor}.go`
   and `internal/web/monitor.go` through the trusted server composition
   (`internal/web/server.go` for the injected function if needed). Reuse
   `newTransitionClient` and `withSubmissionStorage` from `main.go` lines
   61–99 with the configured workspace, state root and original socket.
   Use its observer-only embedded SDK and the original migration fences.
   No alternate database, direct SQL interpretation, public API, shell,
   source execution, nested admission or lock inheritance. Pass bounded
   private input by pipe. Require one strict bounded result bound to the
   request and a clean exit. Missing fields or a zero value never mean
   unwritten. Keep assignment contents out of argv, diagnostics and logs.
3. Keep the normal lock order and freshly locked selection check. Run
   serially using the remaining item context, with cancellation wired to
   terminate and synchronously reap only the owned proof process. Reserve
   time inside the item for cleanup. Join and close pipes before releasing
   admission. On expiry, shutdown, malformed output, failed save or uncertain
   exit, discard the result and retain durable uncertainty. Recheck context
   before applying even a successful negative and before terminal work.
   Recover any already committed SDK acceptance through a later fresh lookup.
   No late callback, concurrent duplicate, unjoined worker or second budget.
4. Preserve independent 20-second delivery and observation budgets, at
   most 16 visits per lane, five seconds per item clipped to the remaining
   batch, cursor advance before waiting and the cancellable two-second
   post-pass pause. Continue to the next item when budget remains. Keep CI
   separate. No helper on accepted, settled or idle records. Record the
   additional child, RPC and rollout costs per unresolved visit.

### Required red and green evidence

- In `internal/monitoroperation/{operation,recovery,capacity}_test.go`
  and `internal/workspacecodex/monitor_handoff_test.go`, reopen a genuine
  predecessor-shaped schema-4 submitting record with a distinct lead,
  lead override and session/default utility provider. Exercise owner and
  passive recovery independently before any repairing read. Assert exact
  ledger arguments, unwritten then revoked release, delayed acceptance
  after cancellation, and retained uncertainty on wrong project, thread,
  marker, socket, key, options or receipt. Count zero native writes,
  settings, activations, sends and source attempts during recovery. Retain
  strict routing for new assignments and receiptless source reconciliation.
- Stop the fixture after ID persistence with metadata hidden or conflicting
  and bootstrap unattempted. Cancel, reopen and prove durable suppression,
  unresolved identity and `ErrCapacity` for a different ID at limit one.
  Reveal the exact metadata, repeat cold status, reopen and prove release
  only then. Cover missing project with and without fresh proof, failed
  persistence and lost bootstrap. Count one original creation and no
  further creation, bootstrap, activation, send or source for that ID.
- Extend `internal/web/{monitor_scheduling,monitor}_test.go` and
  `cmd/workspace-portal/monitor_test.go`. Gate operation A inside real
  cold SDK acquisition using the fixture's SQLite initialization
  `.lock` before first open (`codex/submission_migration.go` lines 115–138).
  Synchronize entry with a barrier. Keep it held past a short item deadline
  with budget for B. Require A's helper joined, admission locks reacquirable,
  A unchanged and charged, B observed in that pass and prior delivery
  preserved. Also cover parent cancellation, exhausted batch and cursor
  resumption, late false/nil and malformed results, then release contention
  and recover the original receipt once. Use ordering and counts, with a
  watchdog only for hangs. Retain settled small/large cost checks.
- Correct `docs/{dev-sessions,workspace-portal}.md`, the monitor skill,
  observation comments and review packet. Describe cold compatibility,
  conditional same-ID retry under current authority, revocation versus
  capacity, delayed proof and bounded attempts without promising next-pass
  settlement. Repeat the preceding quick checks plus focused race checks
  on contention and cancellation. Supply the complete corrected range,
  fixture results and costs for independent re-review before longer checks.

**Source authorization after acceptance.** The operation lock's fresh read
decides which path applies. With no saved receipt, the launcher cannot use
the predecessor exception. With the exact original new-turn receipt already
durable, whether initially acknowledged or recovered by cold proof, retain
the original single command authorization without another provider check.
Recovery itself never invokes the source. Keep the CLI socket epoch check
and `source.go` lines 58–104 unchanged in meaning. Require the exact utility
caller, frozen local launcher and no cancellation, termination, disposition,
events or previous source attempt. Persist digest-bound intent before start.
In `recovery_test.go`, distinguish receiptless mismatch refusal from an
independently saved acceptance followed by one allowed fixture invocation.
Check duplicate refusal and zero invocations when revocation wins the lock.

## Revoked schema-4 bootstrap before submission — released to implementer0

The remaining review finding concerns `27fb1af1..36292fab`. On the base,
`portal/internal/monitoroperation/launch.go` lines 135–175 save the utility,
then `bootstrapping` before injection. A lost reply or failed activation
can leave a real marker there. The base saves `ActivatedEpoch` and
`submitting` together before any assignment lookup or send. A frozen
message ID and envelope already exist at reservation. Neither proves
submission intent. On `36292fab` lines 295–298 the strict provider check
can reject this old utility before lines 313–321 verify the marker.

**Only change cold disposal in `Service.reconcileLaunch` in `launch.go`.**
Keep the original locks and require the exact owner's already persisted
`CanceledAt` as in `service.go` lines 516–546. Disposition alone is
insufficient. Permit differing nonempty historical utility and lead
providers solely for a native owner with `RuntimeSchema == 4`, state
`bootstrapping`, both attempts recorded, the original project, thread
and marker already saved before this call, empty `ActivatedEpoch` and no
receipt, termination, event or contradictory effect evidence. No discovery,
replacement or reconstruction of missing identity can qualify.

Reuse the socket and exact named project checks. Exclude root and lead IDs.
Use `matchesUtilityIdentity` for the saved thread, cwd, native origin and
absence of a fork. Require exact materialized project membership.
Compare the saved marker with `bootstrapMarker(*op)`, then require positive
`VerifyHeadlessBootstrap` on that exact tuple. Reuse the existing verification
once. Only a successful durable `canceled-unsent` transition may uncharge
the slot under the existing capacity rules. Preserve revocation and the
charge on missing, foreign, ambiguous, expired or failed proof or save.
Keep retirement's independent idle proof. No SDK receipt lookup, passive
helper, native write, activation, dispatch or source effect for this state.
Keep `matchesLaunchThread`, discovery, all execution including retry and
resume, receiptless source reconciliation and the separate `submitting`
receipt path unchanged.

**Regression and review.** In `recovery_test.go`, reuse the predecessor
fixture shape at lines 15–45, setting `bootstrapping` and empty `ActivatedEpoch`
before the first reservation. Use a test-local verifier for exact arguments
if needed. Show red on `36292fabdf734fbaa0c3eef3f6e11b51f0114c47` with
the real provider mismatch, reopen and owner cancel. Expect a durable
revocation stuck in `bootstrapping` with zero marker checks. Green must
verify once, reopen as `canceled-unsent` and release capacity. At limit one
use `Store.reserve` alone for a distinct fixture ID to demonstrate refusal
before proof and admission after it without starting another thread.
Missing or conflicting markers, foreign identity and a non-revoked mismatch
must remain charged. Check delayed exact proof after cancellation, strict
retry refusal and zero ledger, creation, injection, activation, send and
source counts throughout. Re-run focused predecessor, bootstrap, capacity
and source tests plus the existing quick checks and diff check. Fold into
the same single commit over `27fb1af1` with SDK `ce42c501`. Return the
corrected range for re-review. Package, native verification, rollout,
operation `91ae98d1` and KVM remain on hold.

## Monitor handoff deployment and original operation recovery

**Planning only. Hold activation and KVM.** This replaces step 4 of the
[earlier plan](#verification-and-rollout-boundary). Preserve the unresolved operation
through normal transition admission. Only the exact lead can reconcile it
**after** a compatible fix is serving. A refusal at admission stops the
plan. It gives no authority to alter records, cancel early or restart
Codex. This brief authorizes no release, machine action, lifecycle action
or default-branch integration.

### Evidence and release gates

1. Preserve the single reviewed change
   `0b64af4681febe88d39007cbdad6372ec4249bdc` over
   `27fb1af10869f7a4fb6aa174530854ba8447b34e` in
   `dev-workspace-monitor`, tree `a87d65bd3385468b2d7f644863ccde21c17632e0`,
   SDK `ce42c501ad6ac5736a17dc2416166840ead115ad`. Under
   `evidence/dev-workspace-monitor-handoff/verification/` the package check
   on `a8qs2d48…-source` passed (exit 0, `f8vy3zpg…`). The managed fixture
   `i34xi212…` uses profile 382's catalog. The first native attempt exited
   1 before tests because cgo lacked GCC. The corrected startup control
   listed one suite and ran zero cases. Require the complete cgo-enabled
   `TestNativeMonitorOperation` receipt with all 18 distinct subtests
   including the four managed cases, parent pass, zero build, test and
   capture exits, joined process group, no remaining processes or sockets
   and scratch removed. Preserve every attempt and the test-only overlay.
   Neither test output is an installable site selection.
2. **Do not deploy the reviewed commit directly, even on a green suite.**
   The registration used profile 382 at
   `/nix/store/4lbq3vvddj2v4mk3v47c0gzfivw38qss-dev-workspace-0.2.0`,
   workspace `5bb3a9421482354184e68c639375fbf6b235371d` on the old base.
   The observed profile 383 contains 119 runtime commits absent from the
   candidate. The histories diverge 1/119 at `27fb1af1`. Reverting that
   selection discards deployed features and risks losing the reader for
   existing managed state. Aitherdev also has another owner's held claim
   `dd686f9d-b6d0-4396-88bb-d554e45656e6`. Never borrow it or change its
   resources. Refresh all selections and ownership before any release.

**Observed baseline on December 16.** Capture a fresh matching map from
the selected derivation, immutable sources, locks, running units and
actual Confctl generation. Stop on drift and have the lead requalify it.

- Profile 383 selects
  `/nix/store/7q3m509d9zygmzfa3yy1xmp27j38nysq-dev-workspace-0.2.0`
  (drv `jmdshmhn…`, workspace source `k21s9w9f…`). Workspace
  `f31ae80a507af7a469b3fb1aa14279ea5ee17baf` matches lock SHA-256
  `7dac97a01a1adf2fd55c9b8f5abaab300856ebcbedcb155c859a3d3d9ff06591`.
  Both locks select `aither64/dev-workspace`
  `582bfde1c132aee9333466712bd6f3bca0143a0a`
  (`sha256-A3gVp99I+Lbg/IECLs4ouhsF+GCq0Dens90wuSdGWFU=`) and
  `codex-web` SDK `2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb`.
- Preserve extension `vpsfreecz/dev-workspace`
  `eabf68d87b6a5b966306577697df735627602094`
  (`sha256-djys+vqrcXIsiVBE1VyoHQsz5tuw9nV8pffcVjV+QzI=`).
  The app overrides the nested snajpagent with `vpsfreecz/snajpagent`
  `a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc`. The host lock keeps
  `snajpa/snajpagent` at `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`.
  Preserve that distinction, all follows, Pi, providers and site policy.
- Running system and system profile 383 select
  `4qzhnl7670qd2m7jps60cqzvbcmsfw58-nixos-system-aitherdev-26.11.20261211.66c57d8`,
  Confctl generation `2026-12-16--12-45-40`, configuration
  `81dbecf3b3c20de3c6c8c42f8b857d2452dbcbd2`. The disabled selection
  `66717d39` lacks the live fixed-read declaration. Preserve schema 3,
  enabled host helper, Team authority, `codex-lb` with `gatewayTurns = "read"`,
  the existing paired records and compatible recovery generation. No
  provisioning, writer permission, gateway or service-policy changes.
- Require managed schema-6 catalog digest
  `150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a`,
  identical catalog and watcher bytes across 382, 383 and the candidate
  (watcher SHA-256 `ed696cf21c9e68f634f35edfa0072d5005db394464615159fbad59835ae4c8bf`,
  GPT-6 Luna/low, full access, limit one). Keep live switch policy 5,
  reporting 4, monitor operation and observer schemas and policies 1.
  Require coordination SHA-256
  `ab272485ae97a62d3fb59ad67d530272dd6db790061e082b51f27a808326e42e`.
  Compare machine identity, registrations and retained
  lifecycle, cluster, service and helper contracts before selection.
- Codex 0.177.3 wrapper `ysb5ayhlyp60jd4yjdagcsnpdm4fa6i1` runs the
  same native bytes as suite binary `0riicvdn…/bin/codex`, SHA-256
  `a7a026cc54e2270db709f2e2f4420eb62c3e2fc3000c077b3044127e49abcfd8`.
  The registration names launch package `f8ikypcvssr627jaf5fg9gdh4c38idwp`.
  Preserve it independently of both user profiles.

### Conditional preparation and ownership

**After both green receipts**, the lead may separately release implementer0
to carry the single fix forward on the verified deployed lineage or an
integrated successor containing it. Preserve the reviewed head as evidence.
Use dedicated registered initiative feature worktrees. Leave the 26.11
branches, shared master, peer worktrees and private rollout refs alone.
Wait for an available supported baseline if the deployed lineage is
still private or moving. No substitution of a disabled configuration.
Compare the range and shared edits in `monitoroperation/source.go`,
`cmd/workspace-portal/main.go`, `internal/web/server.go` and docs. Keep
Pi's `ValidateRetainedSourceReceipt`, strict receiptless source admission,
cold predecessor proof, all migration and retained-state contracts.
The SDK and package inputs changed. Repeat affected quick checks,
independent mandatory review, package and managed native verification on
the actual successor. Bind all results to the new commit, tree, SDK,
catalog, native and fixture. No branch or pin work follows automatically.

1. Publish the reviewed generic feature by SSH and verify its exact remote
   SHA. Require its `Check` push jobs `fast` and `creation` and any other
   applicable required jobs green at that SHA. Record run and attempt.
   Dispatch-only jobs do not run on push. Follow the verification policy
   for long work without consuming or recycling the unresolved slot.
2. With separate authority for the site pins, select that published SHA
   in the workspace's direct nested URL and run
   `nix flake update vpsfree-dev-workspace/dev-workspace`. Use the
   configuration's existing channel and role with
   `confctl inputs channel set --commit dev-workspace devWorkspace REVISION`.
   Inspect both generated lock diffs, full transitive inputs and follows.
   Require the same GitHub owner, repository, revision **and NAR**.
   Run the final workspace's
   `bin/check-dev-workspace-deployment --workspace-root ABS_WORKSPACE --configuration-root ABS_CONFIGURATION`
   against both clean committed checkouts. The `f31ae80a` checker accepts
   the separate runtime attribute and checks portal identity and revision.
   Check the NAR and fixed-read declaration independently. Preserve the
   generated Confctl history. Review, publish and verify both exact remote
   feature heads. Recheck workflow triggers. At this baseline workspace
   has no workflow and configuration has only a scheduled/manual update.
3. Before claiming Aitherdev, verify dry plans and cache coverage.
   Stop on unrelated work or unexpected local kernel builds. Build the
   clean composed workspace `.#default` without overrides or test overlays.
   Verify `deployment-contract`, `agent-team-policy`,
   `provider-fallback-composition`, `pi-runtime-composition`,
   `cluster-provider-composition` and the installed
   portal, helper, skill, package metadata and contract. Evaluate the pinned
   host and compare its exact outputs with the running fixed-read system.
   For a changed system, build and copy the intended generation through
   `confctl build cz.vpsfree/machines/aitherdev` and the site's copy path.
   Verify all generation inputs, toplevel, boot and auto-rollback helper.
   Use independent session-owned ignored GC links and prove store validity
   and registered protection with `nix-store --query --roots`. Cover tested
   and prepared outputs, 382, 383, the daemon's launch package, native,
   source and receipt dependencies, current and recovery systems and the
   exact candidate. Keep every consumer and pending recovery rooted.
   Leave other owners' links and generations untouched.

### Authorized cutover and recovery

**Lead only, with explicit machine and action approval.** Refresh installed
coordination and transition guides, authority, actual generations, sources,
physical ownership, ongoing jobs, journals and recovery paths. Use a fresh
schema-2 machine-only request from this session's registered configuration
head, adapter `confctl`, repository `vpsfree-cz-configuration`, selector
`cz.vpsfree/machines/aitherdev`. Check the canonical repository/name
identity and its `machine:vpsfree:aitherdev` bridge. Waiting conveys no
ownership. Require own `held` claim via `claim-status` and run
`verify-machine` for the intended committed batch. No merge claim.

1. If the host output is identical, record proof and skip system activation.
   Otherwise use the approved site procedure first, dry-activate and switch
   the exact prepared generation without reboot and with auto-rollback.
   Verify both system links, intended next boot, Confctl health, helper,
   templates, read-only declaration and original records before proceeding.
   A failed or partial activation stops profile selection. Reconcile live
   and published state through the same Confctl recovery and compatible
   fixed-read generation. Never roll back past the required reader.
2. As `aither` (UID 1000), use the selected installed
   `workspace-host switch --source ABS_WORKSPACE` with this held
   `DEV_WORKSPACE_CLAIM_ID`, `DEV_SESSION_SLUG=2026-12-14-nixpkgs-26-11-upgrade`
   and `DEV_SESSION_WORKSPACE=/home/aither/workspace/ai/vpsfree.cz`.
   Only the user profile delivers the app. Require ordinary compatible
   admission through preparation, exclusive revalidation and activation.
   Preserve native arguments, registration, storage, goals, provider,
   retained monitors and all live work. Stop before any maintenance,
   pause, interruption, native replacement or incompatible transition.
   No candidate override, manual link change or bypass.
3. Verify the selected profile, router, portal and saved reader serve the
   exact built output after the expected portal and router restarts.
   Prove policy-5 dispatch through the selected profile on an actual
   supported call. The original launch marker stays in place. Compare
   Codex PID/start ticks (observed 963065/385597249),
   unit invocation, executable, socket device/inode (64769/18744488),
   epoch and registration SHA-256
   `d8233c03bad4dcb7057a4b8cb4e82c011766728eb8641ee638f37a3beacbdfcd`.
   Require tmux and active work continuity, provider and coordination
   health, private portal health, both HTTPS challenges, authenticated
   reconnect, saved reader and no pending switch or maintenance.
4. On refusal before selection, verify restoration of the original
   profile and services. After selection, preserve claim, journals and pending
   target. Retry the original supported switch or recover forward with a
   compatible reviewed successor. No profile downgrade, forced restart or
   record repair. Keep machine ownership until all effects and recovery
   are verified and the complete deployed lineage is proved merged into
   the expressly approved remote defaults. Only then release promptly
   and verify release. Recheck retained consumers before removing any
   owned temporary roots. Deployment grants no merge authority.

### Original-ID recovery after the verified switch

Only lead `01a27a11-8c24-7672-9245-118e9e172b04` under root
`01a27502-945a-7b03-9f43-f487ac5eda01` may proceed. Freeze the original
registration in `evidence/monitor-operation-stuck-launching-issue.md`
lines 14–60. Use the supported `monitor_operation` call
`{"action":"status","id":"91ae98d1-3853-488c-b6cb-9307f0d94958"}`.
Inventory alone cannot reconcile it. A passive pass may already have
saved proof. Read back the durable result. Do not retry `start`, create a
replacement, run the launcher, edit a record or use `resolve` to clear it.

1. Match native ownership, workspace and slug, schema-4 incarnation
   `3853102a0d091c5b6016687c3956e00a04f3f1d56ad6dbabdb8f499ba0e6415e`,
   retained provider and socket. Require original and activated epoch
   `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d:64769:18744488:1797253978:466741905`.
   Match the frozen 382 utility policy, project
   `01a27e63-10fe-7a20-8117-93933effe3f1` named `monitor <ID>`,
   standalone utility `01a27e63-1144-7ac1-9dad-57f14f30b8a6`, its session
   cwd, native origin, project membership, both attempts and exact marker.
   A historical provider mismatch requires positive bootstrap verification
   under the cold schema-4 exception. It grants no execution authority.
2. Require the exact request digest
   `0ab7c11c333d3c39e49accce8320e03ab5b8183f380fa2b70c94e5f580b51f75`,
   local invocation ID equal to operation ID, original K revision,
   cwd, argv, input identity and launcher SHA-256
   `acca27e4de702bf32e2c1125328e050fa37e45d4cddda2f93dfbd0cbd14a95a0`.
   The fixed `launch_receipt.go` must establish **unwritten** on the original
   ledger for that utility, message `957977cf563239ea080e5ed2a2874a40`,
   action `monitor-launch:<ID>`, envelope and options. Require saved
   `unsubmitted`, phase `registered`, diagnostic, `not_launched`, no
   receipt, event, source intent or effects. Missing files, idle time,
   a timeout or a summary cannot establish this. Stop on accepted,
   unknown, conflicting, missing or foreign evidence, including any
   unseen turn or changed owner. Keep the original operation fenced.
3. Only if the user's fix authority covers abandoning this proven unsent
   request may the lead issue `cancel` on that same ID. Otherwise hold
   for that decision. Re-read by ID after cancellation or a lost reply.
   Require durable `CanceledAt`, `canceled-unsent`,
   `cancelled_before_launch`, `not_launched` and unchanged identity.
   Cancellation does not interrupt work. Verify cold native quiescence
   independently across the exact thread, turns, queue, prompts, ledger
   and possible tools or child processes. Verify no source sidecar,
   run directory, output, runner, VM, listener, lock holder or reservation.
   Require accounted creation, no unresolved effects and
   `operationActive == false` under `pi_operation.go`. Preserve the utility
   and records. No synthetic termination, retirement or session action.

**One harmless canary, then a separate KVM decision.** Only after these
proofs and authorization, have the lead register one fresh local native
operation with equal new operation and invocation UUIDs. Use an empty
private session directory, absolute packaged shell and a hashed script
that appends the UUID and one newline to an absent marker and exits zero.
Freeze argv, cwd, input digest and deployed revision. Require one new
utility, the selected catalog and package, exact native assignment turn
receipt, one launcher execution, exactly one marker line, one passed
terminal report delivered to the lead, joined command and utility turn,
no surviving work and capacity restored. Reconcile a lost reply by that
ID. Stop on any uncertainty or duplicate. No manual command or second
canary.

KVM remains held until the lead separately verifies both operations and
all earlier ownership and resource receipts. Revalidate the
[focused packet](#focused-kvm-provider-and-runner-source), K `e02a1879`,
OS `37d43a5a`, Linux 6.12.121, protected runner, locator, fixture, empty
offline plan, clean state, CPU, space, memory, KVM, ports and exclusive
OSVM and suite locks. Only a separate release permits a fresh monitored
networking ID. Keep the one-attempt rule, normal teardown and focused
pass before the independent [full parent](#full-managed-page-kvm-acceptance).

### Managed native refusal and the next verification decision

**Correct the isolated fixture first. Keep deployment held.** The
`native-attempt-cgo` receipt under the verification directory above
ended at 12:39:29 UTC with exit 1, SID 1256393 joined and zero remaining
processes or sockets. All 14 retained cases passed. `managed-passed`
materialized the marked lead, then failed on `native-monitor-initial`.
Fail-fast left the other three managed cases unrun. Preserve the JSONL
(SHA-256 `11d56f9b1f6477c5cc2460dd7704a5ea3952e3c7c5113a3da84e8337a9a32b4d`),
original overlay and receipt. This is a valid refusal before the monitor
call. It gives no result for utility assignment or source execution.

**Why the generation check fired.** In the private
`monitor_native_integration_test.go`, lines 1070–1072 separate `f.state`
from the workspace. Lines 1397–1415 and 1597–1600 supply
`f.root/profile → host-generation` to MCP and the web server. That
directory contains the host adapter and a symlink to the candidate CLI.
It does not select a provider package for the in-process Go client at
1579. The failed send is at 1625–1627, before the launch assertions.

At `0b64af46`, under `portal/`, `cmd/workspace-portal/main.go` lines
80–108 and `internal/workspacecodex/client.go` lines 69–85 derive package
identity from the running executable, here the Go test binary.
`internal/workspacecodex/recovery.go` lines 48–55 select an explicit
client profile, then `DEV_WORKSPACES_PROFILE`, then `RecoveryRoot/profile`.
The isolated environment supplies neither override. No fixture created
`f.state/profile`. Even a link to the adapter alone would leave the
wrong package root. The marked resume in `client.go` lines 175–185 and
216–224 requires the resolved generation to equal the package root before
checking binding schema 4, fork policy 2, authority schema 4 and retained
policy. The host's 382 → 383 switch never enters that comparison.
`582bfde1` retains this check. A forward port alone would reproduce it.

**Smallest fixture change for implementer0, subject to lead release.**
Freeze a new test-only overlay and separate receipts. Keep production
code, old inputs, isolated native backend, provider binding, real MCP,
worker, assignment barrier, ledger and all existing assertions intact.

1. For marked cases create one private `f.state/profile` symlink directly
   to the exact managed candidate
   `/nix/store/i34xi2120hrx10d97wbmd8a750fa98s0-dev-workspace-0.2.0`.
   Independently resolve the packaged `bin/workspace-portal` reached
   through the existing adapter. Require its canonical parent package,
   the frozen output and the resolved private selection to agree. Require
   executable SHA-256
   `6e7c3e8f8c301693f22667a4cbffd14959db6d10453d64b5ac81ccb5575a6bcf`.
   Check the installed catalog, watcher and 4/2/4 plus 5/4 contracts.
   Keep the same link identity through each case and portal restart.
2. Follow `cmd/workspace-portal/goal_product_native_test.go` lines
   376–400, 675–676 and 818–820. At each marked client construction,
   assign the independently verified executable package to
   `client.PackageRoot`, the unresolved private symlink path to
   `client.HostProfile` and the private home to `client.CodexHome`.
   Load the same installed retry catalog. Keep the ordinary policy resolver.
   Give the web server that private profile. Keep the existing transport
   shim for `DevSession` and MCP dispatch only. Verify its selected binary
   matches the same candidate and pass the private provider profile into
   the packaged monitor CLI. Never run the host's actual session wrapper.
   No live profile, old generation, synthetic contract, self-derived
   equality, bare SDK send or weakening of provider or lifecycle checks.
3. Preserve the failed send as the missing-selection red control. In a
   separate disposable negative control, keep the same executable identity
   and point only its private selection at a different directory. Require
   the same generation refusal through the real marked send with no new
   accepted initial turn, operation, utility or command. Do not repair
   the selection within that failed operation. On the good path log the
   independent identities and require the original marked lead send,
   exact receipt and actual monitor call to succeed.

**Retry boundary.** Review the focused test and launcher diff, hashes,
formatting and tagged compile before a new attempt. Require unchanged
clean reviewed head and tree, green package receipt, valid rooted
candidate, exact source and native bytes, catalog and watcher equality
with the selected baseline, frozen cgo toolchain, empty offline build
plan, and fully joined previous attempts. With explicit lead release,
use fresh private scratch and one bounded corrected 18-case run with
the four marked cases first and fail-fast. No separate successful subset
or reuse of the prior 14 passes can qualify it. Require ordinary success,
one original assignment recovered passively after lost acknowledgement
without a status call or resend, cancellation with zero source launches,
and restart with one delivery. Verify exact owner/provider, project,
thread, message, receipt, source count, joins and the complete receipt
criteria above. Stop on any drift, refusal, missing evidence or failure.

This test-only correction does not change the reviewed runtime. Route
any product change back through focused red/green checks, commit and
mandatory review. A green isolated result qualifies only `0b64af46`.
The forward port still requires the separate release above, updated
fixture revision and independently selected successor package, review
of the final range and fresh package and full native passes. All pin,
machine, deployment, original-ID, canary and KVM gates remain closed.

### Same-session composition with the workspace slot occupied

**Decision for the monitor correction only.** This qualifies the
[consumer preparation steps](#conditional-preparation-and-ownership).
Use a private source snapshot for the app composition and a normal
registered feature for the configuration pin. There is no second
registrable workspace feature in this session. Keep the existing checkout,
index, branch `2026-12-14-nixpkgs-26-11-upgrade` at
`b5ef4d6bd2c0b2e471ec31207cc886100a3b7606` and manifest entry intact.
The selected `582bfde1` runtime's `libexec/dev-session` lines 3873–3879,
3895–3915 and 9443–9449 require the sole name and retained branch.
Removal retains the registration. `workspace-coordination.rb` lines
841–866 enforces the same identity. No alias, second clone, unregistered
worktree, manifest substitution, shared-master edit or lifecycle action.

**Source evidence.** The reviewed forward head is
`570ec81be95797eedb480834cf7c8cd70bf5d05a`, parent `582bfde1`.
Reconfirm its published feature ref and CI separately. At profile 383,
all 669 non-tracking files of workspace `f31ae80a507af7a469b3fb1aa14279ea5ee17baf`
matched `/nix/store/k21s9w9fv194j21i6dzm63y371qwaalf-source` by relative
path, Git blob and executable mode with no extras. Its `.gitattributes`
excludes `work/` and `archive/` from `git archive`. Preserve the exact
[profile and host map](#evidence-and-release-gates) above. A fresh
workspace default, the 26.11 feature and the peer's working directory
are all unsuitable substitutes.

**Implementer0 owns preparation upon lead release.** Verify the current
session and registered repositories, live selection and fresh SSH refs
before starting. Keep the runtime and both pin diffs separately
reviewable. Use the existing work and deployment scope. No 26.11 port
or unrelated input update is reopened.

1. For a private composition check, use a new empty directory outside
   every Git checkout, under this session's exclusive custody. Set
   `W=/home/aither/workspace/ai/vpsfree.cz`, `S=2026-12-14-nixpkgs-26-11-upgrade`,
   `A` to that absolute directory, `WS` to the verified full workspace
   SHA and `R` to the verified full forward SHA. With pipe failure
   propagation, use
   `git -C "$W" archive --format=tar "$WS" | tar -xf - -C "$A"`.
   Require no Git metadata or tracking and compare the complete input
   inventory with the selected source. Only in this copy replace the one
   direct nested generic URL's revision with `$R`, then run
   `(cd "$A" && nix flake update vpsfree-dev-workspace/dev-workspace)`.
   Preserve the nested snajpagent override and extension. Require only
   `flake.nix` and the generated `flake.lock` to differ. Check the semantic
   graph, including both snajpagent selections, SDK, follows and NARs.
   Record the base, two-file patch, hashes and resulting immutable source
   NAR. Keep evidence outside the source and root the reviewed input and
   outputs under this session before relying on them.
2. **Distinguish a missing ref from a missing commit.** In
   `$W/repos/vpsfree-cz-configuration.git` the local object
   `C=81dbecf3b3c20de3c6c8c42f8b857d2452dbcbd2` exists. Verify with
   `git --git-dir="$W/repos/vpsfree-cz-configuration.git" show -s --format='%H %T %P' "$C"`
   and `worktree list --porcelain` on that repository. Its tree is
   `f9eb58b1d88d0b502bd278636b5d6b393bb2e342`, parent
   `66717d39ad19624e9ddb69992641179b56ee9702`. It is the detached
   fixed-read generation `2026-12-16--12-45-40`, with no containing
   branch at inspection. The parent is disabled. Only
   `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix`
   changes, to blob `51156020c4b171548b4ac1fa2bf7e8d7aaf9dece` enabling
   the existing runtime with `gatewayTurns = "read"`. Both locks have
   SHA-256 `fc128466cbb29ee69cbd2350bb9a5df56e7686de70cfd328405e07d8339d2294`.
   Cached configuration master `b80909de` lacks the declaration.
3. For the **publishable pin**, select a freshly verified published base
   `B` containing the supported site lineage. The exact published parent
   above suffices for preparing the isolated channel diff if still
   available. Preserve the private fixed-read difference separately.
   Prefer an already published matching fixed-read revision or verified
   successor if available. Inspect every differing input and host effect
   before accepting a new base. Never push the detached generation as
   history, copy a peer checkout or silently deploy the disabled parent.
   Check the chosen branch is new and the registration vacant. Then use
   `dev-session worktree add "$S" vpsfree-cz-configuration --as-is --branch "$S-monitor-forward" --base "$B"`.
   Verify manifest, common directory, actual base and attached branch.
   In `H="$W/worktrees/$S/vpsfree-cz-configuration"`, use the repository
   shell and hooks. Verify the channel mapping and run
   `confctl inputs channel set --commit dev-workspace devWorkspace "$R"`.
   Preserve the generated commit. Review and verify publication of the
   pin alone under the prior publication gates. If a valid registration
   already exists, use only its exact retained identity after reconciliation.
4. Run `"$A/bin/check-dev-workspace-deployment" --workspace-root "$A" --configuration-root "$H"`
   and independently compare generic owner, repository, SHA and NAR.
   If based on the disabled parent, also compare a private, non-deployable
   export of that pinned head against `$C`. Restore only the exact
   fixed-read site blob in the export. Require the approved channel delta
   alone against `$C`. Run the checker again on this pair. Verify schema
   3, Team authority, read-only gateway and helper explicitly. The checker accepts both
   enabled and disabled declarations. It cannot certify this difference.
   A public parent pin alone is never the live generation. Before machine
   work require a freshly supported committed fixed-read selection or
   reviewed equivalent successor, aligned with the actual machine owner,
   original recovery state and registered configuration head. Hold if
   no such selection is available. Recheck all outputs after drift.

**Release boundary.** A generated source snapshot carries no new
workspace branch, registration, publication or merge proof. It can
establish the package and checker result without changing the registered
feature. The selected `workspace-coordination-host.rb` lines 11–25
fingerprint non-Git inputs. Ordinary `workspace-host` lines 647–660,
698–702, 740 and 772–774 recheck that identity and the machine claim.
The clean registered-head rule at `workspace-coordination-host.rb`
lines 376–382 belongs to the separate legacy candidate path. A typed
machine claim still resolves the **registered configuration branch**
through `workspace-machine-identity.rb` lines 155–171.

The [normal workflow](../../docs/agent-instructions/deployment.md#workspace-runtime-selection)
still owns a permanent workspace pin. If this exact recovery requires
an interim app snapshot, the lead must document the narrow
[administrative departure](../../docs/coordination.md#administrative-recovery),
its source and review evidence, explain it to the user and retain the
immutable reviewed source through recovery. Never count that snapshot
as a published feature. If ordinary workspace publication is required,
hold it for a supported registered selection containing the reviewed pin.
Retain the complete lineage and require independent equivalence or new
verification before eventual release. All machine, transition, deployment,
original-ID, canary and KVM gates above remain in force. This addendum
does not authorize executing the commands.

### Committed fixed-read successor for the monitor deployment

**Release to implementer0 for configuration preparation and checks.**
The lead assigns the work and retains machine and operation decisions.
This supersedes the missing committed selection in the
[same-session plan](#same-session-composition-with-the-workspace-slot-occupied).
The [composition packet](evidence/dev-workspace-monitor-handoff/publication-composition/composition-review-packet.md)
and [forward verification](state.md) cover the inputs, package, native
negative and 18 passing cases. Forward Check `49812519994/1` passed both
push jobs. Fresh SSH reads confirm generic master `0b64af46` contains the
monitor-only fix. Use the published forward runtime
`570ec81be95797eedb480834cf7c8cd70bf5d05a` on deployed `582bfde1` for
both consumers. The master merge grants no downstream integration.

**Ownership correction.** At coordination revisions 216747–216749
`workspace-host coordination status --json` showed 29 released legacy
Aitherdev reservations and a separate **held** typed claim
`dd686f9d-b6d0-4396-88bb-d554e45656e6` for
`2026-12-11-snajpagent-portal-integration`. Its Confctl binding covers the
same canonical repository and selector. The source revision `d750adbe`
does not partition the lock. Refresh claims, waiters, legacy reservations
and physical ownership before deployment. Never borrow or release that
claim. Independent feature work and offline verification can proceed.

**One new commit.** In this session's clean registered
`vpsfree-cz-configuration` checkout `H`, recheck the manifest, branch,
SSH origin and fresh heads. Require the following lineage.

- Published site base `66717d39ad19624e9ddb69992641179b56ee9702` is the
  parent of the published channel pin. Configuration master `b80909de`
  lacks the declaration. Keep the existing feature
  `2026-12-14-nixpkgs-26-11-upgrade-monitor-forward`. Require local and
  remote `58c08536ea0f5aef0f810841550175d0c804d77b` as the sole parent
  of the new commit. Preserve the generated Confctl commit and lock blob
  `7e012e362188ea1001bac2dbd8f81a87f738346e`. The repository separates
  input updates from site changes. No amend, replacement, rebase or repin.
- In `cluster/cz.vpsfree/machines/aitherdev/dev-workspace-site.nix`
  set `snajpagentRuntime.enable = true` and add
  `new.gatewayTurns = "read"` after `gatewayProvider`. Require mode
  `100644`, +2/−1 and blob `51156020c4b171548b4ac1fa2bf7e8d7aaf9dece`.
  Preserve the provider, Team descriptor, paths, names and aliases.
  Use the detached `81dbecf3b3c20de3c6c8c42f8b857d2452dbcbd2` only as
  a comparison. Never publish its history or use the peer's checkout.
- Require tree `b5ac307f4dbfafbf7e0be63694f848d19c8acdf0`. Independent
  in-memory Git tree projections agreed when replacing the site blob
  on `58c08536` and replacing only the lock on `81dbecf3`. Require two
  commits and two files from `66717d39`. Record the actual new SHA.
  In the repository Nix shell run Nixfmt, site evaluation and diff
  checks, commit with the configured hooks and check the final range.
  Run the checker below and obtain mandatory independent review of the
  final composition before long checks. Publish by ordinary fast-forward
  SSH push and verify the exact remote head, unchanged base and workflow
  triggers. Only scheduled/manual Daily update was present. Stop on drift.

**Prove both outputs before requesting a machine.** Use the rooted
`A=/nix/store/dchk0hrxfayw1q0p6j3kyfxwfpg4kcll-source`, NAR
`sha256-93YeYBxx0pD6umUU+y9bL/J6jFHRaJ+uhXznikN+uXw=`. The prior interim
snapshot disclosure, custody and publication limits apply. Keep the
registered 26.11 workspace untouched. Run
`"$A/bin/check-dev-workspace-deployment" --workspace-root "$A" --configuration-root "$H"`
on the clean new head. Check the effective generic selections separately,
including NAR `sha256-zOQd8bKpG6F+DNDPjjJR6bRQG2ZXl/Axl1ZjNCIcmhw=`,
SDK `2fb88e14`, extension `eabf68d8`, app snajpagent `a78fe113`, host
`a7c2d628` and every unchanged follow. The checker accepts disabled sites.

1. Check plans and cache coverage. Stop on unexpected kernel work.
   Build the exact workspace default with
   `nix build --no-link --print-out-paths "$A"` and the five
   [site checks](#conditional-preparation-and-ownership). Require one
   site package, qualified managed native, compatible retained readers,
   unchanged catalog, policy 5, registration plans and native invocation.
   Keep the test-only fixtures out of selection.
2. Run `confctl build cz.vpsfree/machines/aitherdev` in the configuration
   shell at that commit. Record the actual generation, inputs, toplevel,
   boot targets and rollback helper. Compare with generation
   `2026-12-16--12-45-40`, rollback `5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`.
   [Withdrawal](../2026-12-11-snajpagent-portal-integration/rollout.md#december-16-gateway-trial)
   restored the fixed reader as **system 385**. Both system links resolve
   to the earlier system 383 toplevel `4qzhnl76…`. User profile **383**
   remains `7q3m509d…`. Verify next boot separately. Retain the compatible
   fixed reader and both original provisioning records. Never select
   write system 384, a disabled system or an older reader for recovery.
3. Compare the candidate and installed root-owned mode 0444
   `/etc/dev-workspaces/snajpagent-new.json` byte for byte, SHA-256
   `f9d4dfc03b11f3efe6b67f27ba340c6c0ed984958697025637aefd94582e5688`.
   Require schema 3, `codex-lb`, read, no additional permissions and
   helper `fs0dl369cz4gsm48adnywb1qp7vi3bhs-workspace-snajpagent-host`.
   Check the helper's separate `share/dev-workspace/snajpagent-team-authority.json`
   against schema 1 plus the original four Team fields, SHA-256
   `d195cf17acd250aa7b66c3ce1a7fecdc572c52aa078d879072de40b50fbe5a1c`.
   Verify the entry, service template and effective sudo policy. No
   provisioning, gateway trial, permission expansion or helper invocation.
   Complete any needed copies. Verify independent registered roots for
   source, candidate, launch, recovery and rollback closures as above.

**Separate lead gate.** Only after explicit machine and action approval
use the [cutover procedure](#authorized-cutover-and-recovery) with a fresh
schema-2 machine-only request, this session's own `held` claim and
`verify-machine` at the new committed SHA. A waiting request grants no
access. If the system output and boot selection match, skip system
activation. Record the new build and actual running generation separately.
For a different output hold for the exact closure and service diff,
compatible rollback and approval. Before any declaration
replacement, require the original ingress and writer exclusion and
exclusive transition then authority locks. Use the approved generation
first through Confctl dry-activation and switch with auto-rollback and
no reboot. Recheck both system links, boot, health, declaration, helper
and records. Recover under the original exclusion to the verified fixed
reader on failure. Do not proceed on drift or a partial switch.

Only then use the selected `workspace-host switch --source "$A"` with the
claim and session environment above. Verify the serving package, portal,
router, saved reader, helper dispatch, native and tmux continuity, retained
history and withheld snajpagent New. Keep pending state for forward recovery.
Retain ownership through verified effects and full deployed-lineage
integration proof. The generic master merge alone cannot release it.

Only the original lead after verified service may follow
[original-ID recovery](#original-id-recovery-after-the-verified-switch)
for `91ae98d1-3853-488c-b6cb-9307f0d94958`. Require exact owner, epoch,
utility, request, authoritative unwritten ledger and zero source effects.
Stop on accepted, ambiguous or conflicting evidence. Cancel only with
authority for abandonment and prove durable `canceled-unsent`, native
quiescence and restored capacity. No resend, direct source or record edit.
One separately authorized harmless canary must pass before any independent
KVM release. This brief authorizes no claim, activation or live action.

### Confctl adapter identity in the paired build

**Permit paired verification. Hold deployment for realized proof.**
The fixed-read feature is now `b58f15f1b7ea958ffaa9acd129821392be5e3bef`
with the intended tree. Use the existing reviewed inputs and
[paired plan](evidence/dev-workspace-monitor-handoff/publication-composition/paired-verification/outputs.tsv).
This narrows only the coordination SHA requirement in
[Evidence and release gates](#evidence-and-release-gates). Profile 383
must still have `ab272485ae97a62d3fb59ad67d530272dd6db790061e082b51f27a808326e42e`.
The evaluated target `ik6crnj1…` must have
`a96387f8c0d981de8269eb1c6be3933ce2d1b4adb1acd769415189d4b7511058`.
These are distinct catalog digests. The single byte-range difference
is the tools store hash in `.adapters.confctl.command`. Keep protocol 1
and the exact suffix `/bin/workspace-confctl-adapter`.

**Cause.** Extension `eabf68d8` constructs the command in `flake.nix`
lines 110–120. Its `nix/organization-tools.nix` lines 90–109 copy
`libexec/workspace-coordination-command.rb` and
`portal/internal/session/runtime-contract.json` from the generic input.
Both files match byte for byte between `582bfde1` and `570ec81b`.
Referencing the changed source tree still changes the input-addressed
derivation and every wrapper that embeds its own output. The tool
itself was unbuilt at inspection. The following target hashes are
predictions from the source derivations and the installed tools archive.

| Identity | Profile 383 | Forward selection |
| --- | --- | --- |
| Tools derivation hash | `1wwq359nv80ba5dhlhaydc5bdcmxjdg4` | `dig553xc2s5nyf8azvmn5j0c96g4qg0l` |
| Tools output hash | `mp3d296i6slzpx8gkxskrvlz5zph8b45` | `asmag1fmw7f98dip6nk158kkxy9wv99p` |
| Tools NAR | `sha256-XCBbK2W/68+ymk++e7guXm09QU0ZGqr9Lnv2ABf+Ztw=` | `sha256-DPy5hVlwBGpz1IJ9YGJybTV+ZQxxcyj8vCgju6hyXYk=` |

**Implementer0 acceptance.** Use the exact `/nix/store/` prefixes above
with suffix `-vpsfree-dev-workspace-tools-0.1.0` and `.drv` for derivations.

1. Recheck both derivers, declared outputs and app dependencies against
   the plan. The full tools derivations compare equal after mapping only
   the two source roots `mhffvr3w…` → `47pim6aa…` in the input set and
   the two install lines, and the respective output identities. Sort
   only the input source set. All 19 input derivations, builder, flags,
   extension source, checks and other dependencies must match.
2. On the built pair verify store validity, registered roots, actual
   derivers and fresh `nix-store --dump` hashes against store metadata
   and the table. Both archives must be 790088 bytes. Predict the new
   archive in memory by replacing the exact old full tools root at the
   46 self references in the 13 old `bin/` wrappers. Require exact dump
   equality including entries, modes, links and contents. Require four
   such substitutions in the adapter wrapper, target SHA-256
   `b77c4bd2b30a3847f6498289f594982b7f11b0cd2574cba64bbb0020790d9d0f`.
   Both installed Ruby adapter bodies must retain SHA-256
   `442af39f726969c675870fff9d704007a7c7e099b2c67be4d9dd266fdb9cd2a7`.
   Require the same direct references and recursive requisites by path
   and NAR after excluding only each tools root, 18 and 194 respectively.
   Preserve self references. Reject missing or additional dependencies.
3. Require the exact evaluated descriptor bytes. Only the same tools
   prefix moves in `integration.json` at `recipes.workspace-pins.command`
   and in the two cluster and eight KB commands in `extensions.json`.
   Verify those executable links and the migration link. Four skill paths
   also move. Compare their subtrees. Documentation, update-codex and
   update-dev-workspace-codex must match. Only dev-session-monitor gains
   the reviewed five lines, target `SKILL.md` SHA-256
   `ce5a89a210f5bc03df271a430ac96ec89a7a3ff1de10e44c6b9a2267fc970512`.
   Keep package, agent teams, machine policy, aliases, claim, integration,
   coordination and runtime contracts byte-identical. Inspect the wider
   application closure against the reviewed changes separately.

**Live boundary.** Never normalize a live digest or reuse preparation
across generations. In `570ec81b`, `libexec/workspace-coordination.rb`
lines 753–810 and 1167–1171 keep the raw digest and immutable executable
checks. Lines 683–749 and `workspace-coordination-claims.rb` lines
129–205 and 468–500 enforce compatibility by rechecking policy, retained
artifacts and actual machine bindings. Preserve those checks and all
original journal identities. Refuse on any unexplained delta, stale
proof, missing executable, changed mapping or failed admission.

The planned system `k2nnvmga…` differs from `4qzhnl76…`. The equality
shortcut is unavailable. Require the [separate lead gate](#committed-fixed-read-successor-for-the-monitor-deployment),
actual system and service diff, own verified machine claim, approved
host sequence and unchanged fixed-read helper before profile selection.
Require the same physical and logical target through the selected
adapter before and after the switch. Prove policy-5 dispatch through
the new profile while the original rooted helper launch package,
registration bytes, Codex PID/start, socket and epoch stay intact.
Keep the [original recovery gates](#original-id-recovery-after-the-verified-switch).
No live action follows from the path comparison.

### Retained pilot blocks the 570ec81b switch

**Hold before machine handoff, host activation or profile selection.**
The adapter comparison cannot clear this independent gate. A read-only
check of the tracked pilot and its matching original archive confirmed a
schema-6 archived envelope, schema-1 drained record, matching stop target,
no cohort or completed resume, and a prepared receipt with
`Proof.DirectCovered = true`. Both the worker descriptor and stopped
journal name profile 383's app `7q3m509d…`. The planned `570ec81b` app
`ik6crnj1…` is different. Preserve system 385, profile 383, the archive,
original writer and journal evidence, paired state and all roots.

At `570ec81b`, `portal/cmd/workspace-portal/snajpagent_inventory_linux.go`
lines 141–175 require the fixed reader and matching native and managed
marker, then set `RecoveryApp` to **each reader's own app**.
`portal/internal/web/snajpagent_inventory_linux.go` lines 925–928 and
1152–1207 verify the original custody, native, root and drain. A different
app then requires both a nil cohort and **false** direct coverage. This
pilot fails that condition. Lines 129–150 return `unknown` on failed
inspection, without a recovery digest. The test in
`snajpagent_inventory_linux_test.go` lines 398–432 explicitly rejects
this different-app case for a resumable solo.
The launcher and both readers are identical in `582bfde1`, `f75c363e`
and `570ec81b`. An intermediate selection cannot change the archived app.
History uses the stopped journal separately. Reading it cannot establish
switch admission or preservation of Revive.

**Required sequence.** Do not try a live switch to prove the refusal.
First require a reviewed successor that preserves recovery of this
covered solo, including unchanged Revive eligibility. Direct coverage
is necessary but insufficient for Revive under `snajpagent_revive_linux.go`
lines 478–487. Prove the case
in isolation with distinct apps, retained original root and unchanged
native, coverage and journal. A cold-only fixture or a History-only
concession cannot qualify it. No archive edits, downgrade, Delete,
Revive, replay, reprovisioning or alternate reader invocation.

For a compatible successor only, the smallest pre-switch check is the
selected `workspace-host prepare --source ABS_REVIEWED_SOURCE --json`
after separate release and review of its effects. This calls the same
`prepare_profile` as switch and saves an artifact and root on success
(`libexec/workspace-coordination-host.rb` lines 474–485). It can build
and take locks. Require the exact prepared target and unchanged source
profile. Keep schema-3 read authority. In `libexec/workspace-host` lines 3496–3499,
3683–3729 and 3771–3819, selected and candidate readers must independently
return equal per-workspace maps under the same exclusive transition
lock with stable registry and profile. Require the pilot workspace's
`recovery`, `archive-drained` and matching 64-hex digest under lines
3932–3952. The launcher checks those values internally. The returned
artifact confers no activation authority. Any missing proof, timeout
or mismatch holds the transition.
Preserve the checks during actual preparation, exclusive revalidation,
selected activation and pending completion at lines 712, 765, 1447 and
971. All paired verification, ownership and original-operation gates
remain in force. This decision releases no implementation or live action.

### Released successor qualification for 0efb274d

This sequence supersedes the 570ec81b qualification and the preceding
Revive requirement only for the reviewed return-to-original-app contract.
Each numbered gate requires fresh evidence before the next. The lead
checks the independent review receipt and absence of open Blocking or
Important findings, assigns owners and releases each long check under
the monitor procedure. This brief authorizes planning only. No live
prepare, claim, switch, peer action, operation access or KVM launch.
Keep 91ae98d1 fenced. Preserve every prior receipt and root.

Use a fresh private evidence directory under `evidence/dev-workspace-monitor-handoff`.
Implementer0 owns source, package, native and subsequent pin composition.
In parallel implementer1 may prepare the disposable installed test and
implementer2 the paired plan and sudo controls in separate directories.
Reuse unchanged harness bytes only after comparing their inputs. Rebind
all revisions, manifests, paths, allowlists and expected outputs. Never
credit an earlier pass. Record exact commands, hashes, signed dry plans,
exit and join receipts. Root each immutable source, package, fixture,
both site apps and final host closure separately through review and
recovery. Stop on drift, missing evidence, unexpected builds including
a local kernel, timeout, failure or incomplete cleanup. Retain the first
failure and join owned work before a new decision. No automatic retry.

1. **Exact package.** Verify clean `dev-workspace-monitor-forward`
   branch `2026-12-14-nixpkgs-26-11-upgrade-monitor-forward` before and
   after. Bind R = `0efb274da437202bb45e4dfb5be41b0ba58bfd17`, tree
   `7f9d816540ef9ac900d59323a4f0f8961ad98ba6`, sole parent
   `570ec81be95797eedb480834cf7c8cd70bf5d05a`, SDK
   `2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb`. Archive the exact local
   Git flake by ref and rev without lock writes. Match Nix metadata,
   clean tracked bytes and modes, lock inputs and `nix hash path` NAR
   at every reuse. Record the derivation and output NAR separately.
   Adapt `forward-port/successor-verification/package-check.sh` and
   its phase wrapper. Run `nix build --print-build-logs` on the exact
   `#checks.x86_64-linux.package` with doCheck enabled. Require fresh
   SDK/protocol, full `go test -json -timeout=15m ./...`, browser and
   syntax checks. Apply `jq -Rn -f package-coverage.jq` to the complete
   log. Match all package starts and terminals against R (38 tested,
   one documented no-test). Require one run and pass each for
   `TestSchedulingWorkerSettledHistory` with small and large, and
   `TestArchivePreparationReusesQuiescentCheckWithinAdmission` with
   typed=true and typed=false. A cached output alone is insufficient.

2. **Managed pinned native.** Adapt the same directory's
   `managed-fixture.nix`, test-only overlay and `managed-native-suite.sh`.
   Bind the actual R portal, private HOME, CODEX_HOME and selected profile,
   profile-383 catalog SHA256
   `87b9e8f151ff2074ae4e55904e6886a347aa7e33b58ca32bf51d13c2225e9b6e`,
   retained watcher and policies, Go 1.26.6 with cgo and pinned Codex
   0.177.3 SHA256 `a7a026cc54e2270db709f2e2f4420eb62c3e2fc3000c077b3044127e49abcfd8`.
   Check the test base blob before overlaying the R selection and source.
   Run `go -C portal test -p=4 -mod=readonly -tags live_switch_integration -overlay "$overlay" -run '^TestNativeMonitor(MismatchedSelection|Operation)$' -failfast -count=1 -json ./cmd/workspace-portal`.
   Require generation mismatch refusal with zero operations, utilities
   and source effects first. Then require all 18 distinct cases and
   parent passes. Run the four marked cases first in order, managed-passed,
   managed-first-send-loss (passive recovery of one original, no resend),
   managed-cancel-unlaunched (zero launches), managed-restart (one delivery).
   Require zero pipeline exits and no surviving processes or sockets.

3. **Isolated installed custody.** Use a disposable projection of private
   workspace `f31ae80a507af7a469b3fb1aa14279ea5ee17baf` with only the
   nested generic runtime selected at the immutable R source. Build
   and root the actual site app. The generic managed fixture cannot
   qualify this gate. Require distinct apps, old profile 383
   `/nix/store/7q3m509d9zygmzfa3yy1xmp27j38nysq-dev-workspace-0.2.0`
   and candidate, extension `eabf68d87b6a5b966306577697df735627602094`,
   identical native `/nix/store/0q0sj3nf8h8pxm1nbkx90ra3shaibz3s-snajpagent-0.99.9-a78fe113/bin/snajpagent`,
   policy 5, transition FD 1 and schema-3 fixed read. Use one separately
   released isolated NixOS test with private registry, profiles, state
   and loopback provider, no real credentials or host writers. Reuse
   only sandbox and observation scaffolding. Bound the driver to 3600s.
   Create and archive a real solo New under the old app. Prove stopped
   schema 6, DirectCovered=true, original app root, journal, watermark
   and no active owner, team or successor. At each ordinary forward
   selection compare both installed readers under transition exclusion
   with stable registry/profile. Require identical recovery/archive-drained
   maps and 64-hex digest. Select R, verify protected History after
   restart and foreign Revive refusal before journal or effects. Select
   the rooted original app forward, verify History and successful original
   Revive preflight only. Preserve custody and coverage throughout.
   Select R again. Submit one disposable archived HTTP Delete. Await
   its persisted `delete` receipt in `complete` state and verify one
   cleanup. Before dismissal, POST once to
   `/api/sessions/<slug>/operation/retry` with that exact nonempty
   `receiptId` and `journalId`. Require HTTP 409 with
   `lifecycle operation is not retryable` (server.go lines 4287–4289).
   Recheck the same complete receipt, IDs, attempt, removal evidence
   and cleanup count. Require no new worker, journal or replay. A generic
   refusal or missing receipt fails. No CLI retry. Retain receipts and joins.
   No live archive, forced downgrade, policy override or copied record.

4. **Recompose and pair.** After separate publication release verify
   the exact feature R and green fast/creation CI. Regenerate a fresh
   private f31ae80a workspace with the sole nested URL change and
   `nix flake update vpsfree-dev-workspace/dev-workspace`. Require the
   same R NAR and identical isolated site app derivation and output.
   Any changed endpoint requires fresh custody proof. On clean config
   `b58f15f1b7ea958ffaa9acd129821392be5e3bef` use the normal
   `confctl inputs channel set --commit dev-workspace devWorkspace "$R"`.
   Require a generated lock-only successor, unchanged site blob
   `51156020c4b171548b4ac1fa2bf7e8d7aaf9dece`, review and exact feature
   publication. Run `"$A/bin/check-dev-workspace-deployment" --workspace-root "$A" --configuration-root "$H"`
   on the new workspace and configuration. Adapt the paired Git and
   UTF-8 wrappers under `publication-composition` with pinned tools
   and C.UTF-8. Rebuild the pair and five site checks against fresh
   plans. Apply lines 3212–3347 with regenerated candidate identities,
   closure and tool comparisons, empty settled offline plan and unchanged
   installed system 385, both system links, profile 383 and rollback roots.
   Retain rendered and installed sudoers byte checks. Replace the old
   one-line matcher with private `LC_ALL=C /run/wrappers/bin/sudo -n -ll`
   and `awk -v expected="$helper" -f forward-read-compose/check-sudo-long-list.awk`.
   Require one matching /etc/sudoers entry with root, !authenticate and
   exact command together. Separately match the exact scoped listing
   from `LC_ALL=C /run/wrappers/bin/sudo -n -l -- "$helper"`. Repeat
   positive and wrong-user, authentication and wrong-path controls.
   Compare scoped evidence before and after. Never execute the helper.
   Return the joined pair for a separate decision on live preparation.

## Released integration brief for the approved 26.11 set

The user's approval of the preceding inventory covers these 17 pairs.
Use the registered slug branch (`dev/<slug>` for WebUI). Exclude generic
monitor-forward `0efb274d`, configuration `b58f15f1` and the uncommitted
vpsAdmin lock evidence. Generic monitor `0b64af46` is already integrated.
No machine, lifecycle, live operation, KB publication or manual deployment
action follows. This supersedes the earlier rollout plan for this session.

SSH HEAD, default and feature reads on 16 December matched the registrations.
Seven published heads permit **FF**. Ten need a fresh rebase, four with
an apparently clean replay and six marked **overlap** with conflicting
hunks in a read-only comparison. All final merges are fast-forward only.

| Repository | Approved target | Feature | Target tip | Preparation |
| --- | --- | --- | --- | --- |
| vpsfreecz/vpsadminos | staging | 37d43a5a | 64e95f16 | rebase |
| vpsfreecz/vpsfree-kb-contracts | master | e02a1879 | 80dcb979 | FF, provider check below |
| aither64/codex-web | master | 539deca8 | ce42c501 | rebase |
| aither64/dev-workspace | master | f52e2d03 | 0b64af46 | rebase |
| vpsfreecz/dev-workspace (vpsfree-dev-workspace) | master | 3cf2ea93 | 17a05f25 | FF |
| aither64/vpsfree-cz-workspace (workspace) | master | b5ef4d6b | 5b33eed1 | overlap |
| vpsfreecz/blog | main | c35d6cc9 | 87e0667e | FF |
| vpsfreecz/security-advisories | 2026-07-13-security-advisory-automation | 957d1ee3 | 5edb29b3 | FF |
| vpsfreecz/vpsfree-sms-gateway | 2026-06-15-vpsadmin-events | af5bba33 | af7b3faf | FF |
| vpsfreecz/vpsfree-notification-templates | master | 3b2941ee | fae2038d | FF |
| vpsfreecz/web | master | b6dc90da | 7fec3e3c | FF |
| vpsfreecz/syslog-exporter | master | ac9617fe | df19ba04 | rebase |
| vpsfreecz/haveapi | master | d0d57f94 | deee9b5c | overlap |
| vpsfreecz/terraform-provider-vpsadmin | master | 74df1d16 | 6d63580a | overlap |
| vpsfreecz/vpsf-status | master | 3cf44412 | d2f85472 | overlap |
| vpsfreecz/vpsfree-irc-bot | master | 9fceb771 | d6228c6d | overlap |
| vpsfreecz/vpsadmin-webui | main | b7f33a90 | 15851b6a | overlap |

### Order and verification outside claims

Prepare independent groups concurrently under the assigned owners. Sequence
OS → KB contracts → extension → workspace, with codex-web then generic
runtime before the extension. Order does not change an immutable pin.

- **OS and KB.** Replay only the two-file notice fix. Check stop/wall,
  daemon specs, lint and hooks against staging's gem changes. Compare
  the changed Nixpkgs, 6.12.122 kernel and actual guest inputs. The
  9/9 and 17/17 passes prove only `37d43a5a` with 6.12.121. K's
  `e02a1879` still uses the failing `ecec859f`. Do not describe that
  combination as passing. Resolve this dependency with the lead before
  K integration. A corrected consumer selection must align the nested
  URL, generated lock, `contract/pages.yml` and all five action refs,
  with strict contract checks and affected managed suites including stock
  five-script KVM shutdown on changed inputs. No silent repin.
- **SDK, runtime and composition.** Recheck codex-web packaged Go/Node
  contracts, retain upstream SDK `ce42c501` and monitor recovery on D.
  Check both creation drivers, package, creation and affected recovery
  coverage. Preserve a published ref to D `f52e2d03` before rewriting
  its branch while E selects it. E selects K `e0b6bed` for launcher
  and metadata. Retain its exact ref too if K history changes. Verify
  source availability and both KB receipt tests.
  Recheck affected cluster/host coverage if those inputs move. In P
  replay skill then extension, retaining master's nested `27fb1af1`
  matching CZ `ecffb603` at inspection. Recheck both fresh defaults,
  runtime NAR/subtree and deployment checker on read-only CZ. Refresh
  only the extension input if needed. Verify routing, installed skill,
  package and eight composition checks for the new combination.
- **Other branches.** For unchanged FF heads verify hooks, locked
  inputs and retained site, shell, fake SMS, template and web VM results.
  Preserve syslog's newer Cargo.lock and run its Rust checks and package.
  In HaveAPI, Terraform, status and IRC retain upstream Confctl `404450cc`
  and matching links. It descends from `a5f0d8aa` with identical lock.
  Drop superseded hunks, verify residual guidance/actions, lint and test
  guard skip and strict rejection. Preserve Terraform's newer vpsAdmin
  `d1c04419`, separate OS selector and sole Intel Mac fallback. Preserve
  status's three systems and IRC's new gem locks. Regenerate scoped
  locks without hand edits, check platform outputs, Go/helper, i18n or Ruby/native gems
  as applicable and rerun affected integration fixtures. For WebUI retain
  both dated log entries, verify PR 342 head/base and CI, locked Node/npm,
  tests, provenance, builds and affected browser/VM coverage.

### Release and stop rules

Before each merge the lead checks the entire actual reviewed range and
final diff, including the WebUI base `7d5866a2` and workspace `c88847db`.
Record old/new bases and heads, `git range-diff`, stable patch IDs and
any differing hunks. Check semantic lock graphs, upstream behavior,
fixtures and workflows. Run final diff, parse, locked evaluation, hooks
and applicable quick checks in each repository’s own Nix environment. Cite reused successes at their actual SHA
and attempt with relevance and required derivation/input proof. Repeat
changed or uncertain coverage and mandatory current-head checks.

Reviewed series contain no migrations or outstanding repeated pin streams.
Keep status's consolidated removal and one final update per input/role.
Preserve required exact consumer refs. Recheck obsolete fixes and migration
provenance. Reuse complete independent review on unchanged ranges and
documented narrow remediations. Mechanical refresh reuse requires the
applicable installed certified-equivalence proof binding reviewer, both
ranges, reconstruction or pin verification and migrations. Otherwise obtain
reviewer0's affected lanes and whole-series conclusion after commits and
quick checks, before long checks. Conflicts and substantive baseline changes
require review. Resolve Blocking and disposition Important findings.
Renew approval for material patch, scope or target changes. Continue
independent approved work while an affected branch is held.

Fetch and publish final features over SSH with an exact old-ref lease only
for rewritten unmerged features. Repeat `dev-session worktree capture-comparison
<slug> <name> --as-is` after every head change. Prepare clean disposable
target worktrees and ordinary trusted hooks before ownership. Reconcile
workspace's ahead tracking commits separately before final replay. Keep the
shared checkout on master, preserve unrelated files/index and stage nothing.

The lead uses `workspace-host coordination acquire <slug> --as-is --request FILE`
for one registered repository at a time, schema 1, fresh UUID and no machines.
A waiter owns nothing. Confirm held via `claim-status`. For workspace
take the claim first, then try `dev-session-tracking.lock` without waiting.
Release and retry later if busy. Under ownership recheck remote HEAD,
target and published feature, ancestry and checkout. Run `git merge --ff-only`,
inspect hooks including post-merge, push only the target by ordinary SSH
and prove remote HEAD and target equal the final SHA. Release immediately
after proof via `release <slug> --as-is --id UUID` and verify release
before CI, records or temporary checkout removal. Retain feature
refs. On drift or hook failure stop, establish effects, release and repair
outside ownership. Reconcile uncertain shared mutations before release.

Observe triggered CI after release by exact SHA/run/attempt under the
monitor procedure unless directed not to wait. Verify durable runtime-ci
registration where acknowledged. Avoid duplicate observers, preserve default
runs, investigate failures before retries and stop unexpected local kernel
builds. Protected blog main can trigger its existing production upload.
Observe the workflow without manually dispatching or enabling publication.
