# OS policy package evidence

Owner implementer0. Current publication update: policy and regression final review/follow-up are
accepted; exact combined OS head **6088b482e36b4a1658a466ca0da9f691845b5f51**
is published. See the dated publication receipt below. Earlier check/package
details retain their exact original revisions. VM work is lead-coordinated and
is not rerun or certified by this publication package.

No merge or deployment performed. No local VM check launched by implementer0.

## Exact source and changes

- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-compressed-zfs-send/vpsadminos`
- Branch: `2026-11-26-compressed-zfs-send`
- Base: **ff3450aad138e00d3be0e8a6b875b396d54d9e66** (`origin/staging` at assignment)
- Policy commit/head: **5084058d74f3971ffa921f3d71b62ce6f4254b22**,
  `osctld: enable configurable compressed ZFS sends`
- Complete package series: exactly that one commit; compare
  `git diff ff3450aad138e00d3be0e8a6b875b396d54d9e66 5084058d74f3971ffa921f3d71b62ce6f4254b22`.
- Twelve owned paths, 264 insertions / 9 deletions:
  `osctld/lib/osctld/config.rb`; container commands
  `send_rootfs.rb`, `send_sync.rb`, `send_state.rb`, `local_transfer/base.rb`,
  `export.rb`; `osctld/lib/osctld/container/dataset_builder.rb`;
  `osctld/spec/osctld/config_spec.rb`; container specs `transfer_spec.rb`,
  `zfs_send_policy_spec.rb`; `docs/containers/send-receive.md`,
  `docs/containers/export-import.md`.

Typed `zfs.send.compressed` defaults true, accepts only JSON booleans, rejects
invalid parent groups, and passes explicitly at all six daemon-owned data-send
entry points. Existing properties/large-block/intermediary/receive/transport
flags are preserved. Export inner compression follows policy; its existing
outer `auto` / `gzip` / `off` choice is preserved. Policy is captured by each
stream/exporter; estimates and sends use that same instance/options.

No shared libosctl code/defaults, image/converter behavior, transfer logs,
protocols, APIs, database schemas, dependency pins or gem metadata changed.
No migrations. No obsolete approaches, fixup commits or intermediate dependency
updates in this package. No consumer release, deployment or external state
consumption. Existing vpsAdmin consumers continue to use the same library option
contract; no pin bump is necessary for this OS package. The independent ZFS
regression commit belongs to implementer2 and must be included in final branch
history/review separately.

## Completed quick checks

| Check | Result / source |
| --- | --- |
| Config + policy construction + existing transfer/local-transfer/dataset-builder specs | **90 examples, 0 failures**, 0.44 seconds, seed 32253. `osctld`: `bundle exec rspec spec/osctld/config_spec.rb spec/osctld/commands/container/zfs_send_policy_spec.rb spec/osctld/commands/container/transfer_spec.rb spec/osctld/commands/container/local_transfer_spec.rb spec/osctld/container/dataset_builder_spec.rb`. Log `/tmp/compressed-zfs-send-os-policy-focused.log`. |
| Existing shared Stream/exporter specs | **16 examples, 0 failures**, 0.84 seconds, seed 9321. `libosctl`: `bundle exec rspec spec/libosctl/zfs/stream_spec.rb spec/libosctl/exporter/zfs_spec.rb` using osctld's bundle. Confirms existing omitted/explicit options and gzip semantics. Log `/tmp/compressed-zfs-send-os-libosctl.log`. |
| Targeted RuboCop | Ten owned Ruby files, **no offenses**. Log `/tmp/compressed-zfs-send-os-policy-rubocop.log`. |
| `git diff --check` | Passed before staging/commit. |
| Commit hooks | Overcommit installed and configuration signed, signature verification enabled. Required KernelEntryCorrectness and RuboCop passed; commit-message checks passed with advisory >72-column body warnings (all lines <=80 as required). Log `/tmp/compressed-zfs-send-os-policy-commit.log`. No bypass. |
| Documentation | Lead applied required writing skill/pass to both changed pages, preserved config/default/gzip/compatibility/rollback facts, no rewrite needed; released for commit before 5084058. |

These checks ran on the exact content committed as 5084058; Git commit did not
change source. Passing results are retained within that scope, not treated as VM
data-integrity evidence. No long checks launched before independent review.

## Environment reconciliation and reusable commands

Initial `dev-session worktree add` had already created/registered the correct
worktree and branch; checkout failed only on missing Overcommit configuration
signature. Verified HEAD/branch/status and active hooks; did not recreate/reset.
Root hook setup/signature was reconciled with normal `overcommit --install` and
`overcommit --sign` under the isolated root bundle.

The component `nix develop .#osctld` shell loaded a shared-cache fiddle native
extension linked to another Ruby store path. Isolated installation resolved it;
fresh libosctl then needed its ignored native helper built against patched Ruby,
since unpatched component Ruby lacks `rb_thread_start_timer_thread`.

- Printed declared component shell:
  `/tmp/compressed-zfs-send-os-policy.env`; nohook copy
  `/tmp/compressed-zfs-send-os-policy-nohook.env` omits only shellHook execution.
- Patched Ruby verified in default devShell's `nativeBuildInputs`:
  `/nix/store/gwf0a88s0h4jnb91h5mviyb1nxvi1431-ruby-3.4.12`.
- Isolated `GEM_HOME`, `GEM_PATH`, `BUNDLE_PATH`:
  `/tmp/compressed-zfs-send-os-policy-gems`.
- Declared source inputs: `NETLINKRB_PATH=/nix/store/jh718ag4jr33p20vj3pay0d6r6h108fj-source`,
  `RUBY_LXC_PATH=/nix/store/7ayldlmwj1pi7yh8d6665jsngj0rpdpb-source`.
- Exact successful spec driver: `/tmp/compressed-zfs-send-os-policy-check.sh`.
  Local native build: `ruby extconf.rb; make clean; make` in
  `libosctl/ext/libosctl`, copied `.so` into ignored `libosctl/lib/libosctl/`.
- Hook setup: `/tmp/compressed-zfs-send-os-hooks-setup.sh`, completed exit 0
  under fresh Luna/low utility; log `/tmp/compressed-zfs-send-os-hooks-setup.log`.
  Reuse the initialized env for hooks; no further bundle installation needed.

Shared gem cache was not repaired. An attempted full default-shell preparation
was interrupted with SIGINT to its verified owned Nix process before shell/spec
execution, avoiding unrelated matplotlib setup; exec session 64673 exited 1.
No kernel build/guest/deployment started. Initial native watcher could not attach
another tool-session namespace, so existing setup was reconciled with bounded
parent reads; it was not relaunched merely to obtain observation. All owned
exec sessions ended, with exact exit status known. Untracked/ignored local gem,
native and `/tmp` evidence is disposable; no service or machine claim exists.

## Remaining integration and review work

Lead owns final review invocation and monitored long checks after both OS
commits. Proposed focused commands and unmeasured execution budgets after cache
substitution (not hard timeouts or completed evidence):

- `./test-runner.sh test zfs/send-recv`: the new required 8-case, 32-send,
  two-hop ashift/compression integrity regression; a few VM minutes, fixture
  block-shape/`zdb` acceptance owned by implementer2.
- `./test-runner.sh test '{osctl/ct-send-recv#happy-path,osctl/ct-send-recv#restart-between-steps}'`:
  remote full/incremental/final stages, rootfs round-trip contents and
  restart compatibility; estimate 5–15 minutes with images cached.
- `./test-runner.sh test osctl/ct-local-transfer`: local full/incremental/final
  copy/move, rootfs data, retry/restart and cross-pool coverage; estimate
  5–15 minutes with images cached.
- `./test-runner.sh test osctl/ct-image-fetch`: existing export-produced fixture
  and rich-payload import content/SHA256 checks; estimate 5–15 minutes after
  image availability. This covers export/import pipeline behavior, while the
  quick exporter matrix proves inner-policy/outer-gzip selection.

Application-level disabled-policy construction is covered by focused specs;
actual compressed/uncompressed data survival is covered by the required new ZFS
matrix. Dormant DatasetBuilder copy has no in-tree runtime caller and is covered
by its full/incremental command construction specs. Actual live receiver/pool
feature compatibility, excluded standalone tools/znapzend, VM success and final
branch readiness are not claimed here. No API/DB migration or rollout is needed
to load old transfer logs; false restores uncompressed future streams.

Initial policy handoff: index/commit window released after 5084058; index empty at release, implementer2's
three regression paths untouched/unstaged. Publication remains intentionally
held at that checkpoint until lead confirms review; the later publication receipt
supersedes that hold. Feature integration needs separate explicit user approval.
Follow-up fixes remain with the assigned owner.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/

## Selected application-scenario integrity audit

Read-only follow-up requested by lead, inspected selected existing scenarios at
OS head **350dd914fc50e71d984289f44f22aae1fb822509**. No source edits,
build/evaluation/test runs or repeat unit checks. These selected test files are
unchanged by the current feature series.

| Selected test / case | Actual payload and independent assertion |
| --- | --- |
| `osctl/ct-send-recv#happy-path` → `happy path / moves the container to node2 and back to node1` (`tests/suite/osctl/ct-send-recv.nix:355`) | Writes known text `before-rootfs`, `after-rootfs`, `after-sync` before rootfs, sync and final-state stages. At node2 checks each destination file against that literal map (`:384`). Adds `before-return`, sends back, checks all four original literal values on node1 (`:396`). This proves rootfs full/incremental/cutover and return-send content, beyond state/process success. |
| `osctl/ct-send-recv#restart-between-steps` → `restart between split send steps / persists and reloads source and destination transfer state` (`:433`) | Writes known `restart-base`, `restart-sync`, `restart-state` around the three data stages; restarts daemons after each step; final node2 `expect_ct_files` checks all original literal values (`:488`). The helper (`:210`) reads files through container exec and compares `out.strip` to the expected literal, so this is known text content, not a byte-exact/checksum oracle. |
| `osctl/ct-local-transfer` → `split local copy / copies rootfs, repeated changes and state, then cleans up` (`tests/suite/osctl/ct-local-transfer.nix:254`) | Writes literal `base`, `sync`, `state` before each data stage. Asserts all three via host reads at `:273`, then starts target and asserts all three inside container at `:279`. Same helpers use `out.strip == expected` (`:113`, `:132`). |
| `osctl/ct-local-transfer` → `all-in-one local copy / runs all split phases and leaves no transfer state behind` (`:303`) | Writes `all-in-one-copy` containing `copied`; reads/compares destination before and after target start. |
| `osctl/ct-local-transfer` → `split local move / starts the target and deletes the source during cleanup` (`:516`) | Writes known `before`, `after-rootfs`, `after-sync` before each stage, then checks all three on the running target (`:538`). Restart variants `running split local copy with osctld restarts` (`:361`) and `running split local move with osctld restarts` (`:547`) similarly compare literal payloads after daemon reloads. |
| `osctl/ct-local-transfer` → `split local move to another pool / creates the target on the requested pool` (`:716`) | Source `cross-pool` contains `dozer`; after tank→dozer move compares content by host and container reads (`:729`, `:732`), besides checking dataset placement. |
| `osctl/ct-image-fetch` → `container image fetch / preserves a rich payload through the repository import pipeline` (`tests/suite/osctl/ct-image-fetch.nix:344`) | Before export writes `rich/plain=rich-content` plus sparse-head data, creates a 32 KiB random `rich/blob`, and saves its SHA256 outside the container at `/tmp/rich-blob.sha256` (`:182`). Exports with `osctl ct export --compression gzip` (`:203`), registers that archive in a local image repository, deletes original source (`:214`), then imports from the repository. Destination verifies literal `rich-content` (`:356`), sparse size/head, ownership/modes/links/ACL/xattr/filecap, and **actual blob SHA256 against the independently retained source digest using `cmp`** (`:368`). This is real exported-stream/imported-data integrity coverage, not merely image-download success. |

The selected application tests meet the repository rule to check known contents
or a checksum for data-preserving operations. They do **not** prove byte-for-byte
identity for all files: send/local tests normalize surrounding whitespace and
do not hash payloads. No selected remote/local scenario creates a descendant
dataset and checks its data, and export/import's rich-payload scenario exercises
rootfs only. The earlier descendant-coverage wording above was corrected.

If runtime descendant coverage is required for the application entry points,
the smallest added fixture is one source child dataset with a known payload
before rootfs transfer, a changed payload before sync/cutover, and target
literal/SHA256 assertions in the existing remote happy-path, split-local-copy
and export/import fixture. This is a **specific unimplemented gap**, not a
reason to rerun unchanged tests or expand the present read-only package. Current
shared data-send loops cover descendants in source, while the focused producer
spec exercises a child dataset name; those are not runtime descendant proofs.
No application test here proves cold-pool/ashift or a compressed-block shape;
the separately owned `zfs/send-recv` regression is the exact-byte/checksum,
two-hop and cold-reopen oracle for those properties.

## Feature publication receipt — 2026-11-26

Lead authorized publication after accepted final review and follow-up
([final-review.md](final-review.md),
[final-review-followup.md](final-review-followup.md)). Verified session identity,
live implementer0 workspace-write roster, clean worktree/index and exact head
before push. No source edits, rebase, merge, PR, deployment or local VM run.

- Repository/SSH remote: `git@github.com:vpsfreecz/vpsadminos.git`.
- Published `refs/heads/2026-11-26-compressed-zfs-send` at
  **6088b482e36b4a1658a466ca0da9f691845b5f51** with normal `git push
  --set-upstream origin HEAD:refs/heads/2026-11-26-compressed-zfs-send` and
  active Overcommit hooks. Push exit 0; log
  `/tmp/compressed-zfs-send-os-publication.log`.
- `git fetch origin` succeeded first. Fresh `git ls-remote --symref origin
  HEAD refs/heads/staging ...` proved remote default is `staging` at unchanged
  **ff3450aad138e00d3be0e8a6b875b396d54d9e66**. No target movement. Verified
  this default is an ancestor of head, with exactly two feature commits.
- Complete final range: **ff3450aad138e00d3be0e8a6b875b396d54d9e66..6088b482e36b4a1658a466ca0da9f691845b5f51**:
  `5084058d74f3971ffa921f3d71b62ce6f4254b22` policy,
  `6088b482e36b4a1658a466ca0da9f691845b5f51` independent ashift regression.
  Regression corrections were folded into that logical owner; old reviewed
  regression head `350dd914fc50e71d984289f44f22aae1fb822509` remains provenance
  only. Follow-up review confirms no obsolete/transitional/repair commits,
  **no migrations**, no pin/schema changes or external migration consumers.
- Post-push `git ls-remote origin refs/heads/2026-11-26-compressed-zfs-send`
  returned exactly **6088b482e36b4a1658a466ca0da9f691845b5f51**; worktree stayed
  clean, HEAD unchanged.
- `dev-session worktree capture-comparison 2026-11-26-compressed-zfs-send
  vpsadminos --as-is` succeeded, saving exact base **ff3450aad...** and head
  **6088b482...** for the portal. No claim or lifecycle transition was used.

Initial push-triggered CI snapshot (all attempt **1**, exact head **6088b482e36b4a1658a466ca0da9f691845b5f51**,
repository `vpsfreecz/vpsadminos`, created `2026-11-26T22:28:08Z`):

| Workflow | Workflow ID | Run ID | Initial job / status |
| --- | --- | --- | --- |
| RSpec | 256961877 | [45904975055](https://github.com/vpsfreecz/vpsadminos/actions/runs/45904975055) | job 140199444601 `RSpec`, in progress |
| RuboCop | 163773839 | [45904975077](https://github.com/vpsfreecz/vpsadminos/actions/runs/45904975077) | job 140199444385 `rubocop`, in progress |
| Livepatch qualification | 418457006 | [45904975185](https://github.com/vpsfreecz/vpsadminos/actions/runs/45904975185) | job 140199444754 `qualify / Discover livepatch qualification`, queued |

No immediately failed jobs or terminal conclusions at inspection. Only bounded
run/job API reads performed; no rerun, new workflow dispatch, cancellation or
independent CI watcher started. Lead receives these exact source records for
runtime observation. CI and local integration results remain separate pending
evidence, and publication does not authorize default-branch integration.

Publication package complete; capacity available, fixes responsibility retained.

## Prepared application batch launcher

Planning/preparation only; launcher **not executed**. Lead requested one normal
runner invocation after the corrected raw regression passes, without duplicating
CI. File:
`verification/run-os-app-batch.sh`. Invoke with the **full final reviewed OS
head** as its only argument; the final regression correction head is pending
at preparation time and deliberately not guessed or pinned to failed 6088.

```sh
bash work/2026-11-26-compressed-zfs-send/verification/run-os-app-batch.sh FULL_FINAL_REVIEWED_HEAD
```

The launcher checks exact current HEAD and a clean worktree, allocates a unique
`/tmp/os-test-compressed-zfs-send-app-<short-head>-XXXXXX` directory with `mktemp`,
prints the state/log locations, writes initial head/tree/flake.lock blob/time and
argv to `launcher.log` inside that directory, then **execs exactly once**:

```text
./test-runner.sh test --stop-on-failure --state-dir <unique-state-dir> '{osctl/ct-send-recv#happy-path,osctl/ct-send-recv#restart-between-steps,osctl/ct-local-transfer,osctl/ct-image-fetch}'
```

`exec` preserves the runner's exit/signal status without a pipeline or retry.
No custom scheduler, wrapper loop, resource override, cleanup or CI dispatch.
All four scripts share the existing runner's resource accounting; default
`--jobs=1` is retained. Flags were confirmed in
`test-runner/lib/test-runner/cli/app.rb:59`, `:116`, `:122`, and state-directory
handling in `cli/command.rb:134`. No test/build/evaluation was run to prepare it.

The runner consumes **only `args[0]`** (`cli/command.rb:29`), so the launcher
passes exactly one quoted brace filter. `TestScript#path_matches?` uses
`File.fnmatch?(pattern, path, File::FNM_EXTGLOB)` (`test_script.rb:40`). Named
send/receive scripts match their `#happy-path` / `#restart-between-steps` paths;
the two single-script default tests match **bare paths**, because
`Test#initialize` calls `set_singleton` (`test.rb:71`) and strips `#default`.
The four exact names and singleton declarations were confirmed in the selected
test source and peer implementer1's matching-contract inspection. No runner or
Nix metadata evaluation was launched for this confirmation. Earlier multiple
positional-argument suggestions are superseded by this exact single filter.

Exact input contract: worktree source/tree at the supplied full reviewed head;
that head's `test-runner.sh` → Nix flake `#test-runner` (prebuilt standard wrapper)
and its complete `flake.lock` source graph; selected `tests/all-tests.nix`
registrations and the three existing test files, shared `tests/make-test.nix`,
machine/config modules, normal selected kernel and ZFS catalog records, local
image repositories/cache and available substituters. The launcher records the
immutable source-tree and complete lock-graph blob IDs at runtime. Actual Nix
derivation/store/input receipts and resolved downloaded image identities must
come from the lead-owned run; none are fabricated at preparation time.

Known integrity assertions and limits are in the accepted audit above. No new
descendant fixtures are assigned. Expected execution budget after substitutions
and cached images: **15–45 minutes total**, not measured or a hard timeout;
first image downloads/builds may add time. Existing stop-on-failure halts new
scheduling after the first unexpected result. Lead launches only after the raw
regression/corrections/review boundary is satisfied, with the monitoring skill;
inspect cache misses and stop unexpected local kernel builds under the normal
verification rule. No expensive checks started by this preparation package.

## Reconciled local/image results and remote-only preparation — 2026-11-27

Existing run only, no rerun: `verification/run-os-local-ca3b829d.sh` guarded
clean exact HEAD **ca3b829d5c253b68c8eae15f549fe3b6a51ae684** and an unset/empty
`VPSADMINOS_CONFIG`, then invoked the standard wrapper once with
`test --stop-on-failure --state-dir /tmp/os-test-compressed-zfs-send-oslocal-ca3b829d
'{osctl/ct-local-transfer,osctl/ct-image-fetch}'`. Source tree is
`3a9a191801c2e116366234bbbf008366c5564e1c`; lock blob is
`32830f354ce99c84819c3f8bd722a417d08064ee`, SHA256
`6412ce66c16851cbb920a5ecda06f414da2a45f9bfa7e57939fba38cc09c761f`.
The complete locked graph/pins are retained in
[zfs-test-evidence.md](zfs-test-evidence.md#final-raw-run-acceptance-receipt).

| Component | Actual result / time (+0100) | Retained component state |
| --- | --- | --- |
| `osctl/ct-image-fetch` | **6/6 examples passed**, component successful at `2026-11-27 00:18:31`, 602.9 s including preparation/teardown | `os-test-osctl__ct-image-fetch-943e8adb/test-result.txt`: `expected_success` |
| `osctl/ct-local-transfer` | **11/11 examples passed**, component successful at `2026-11-27 00:45:23`, 1611.85 s including preparation/teardown | `os-test-osctl__ct-local-transfer-a276bf07/test-result.txt`: `expected_success` |

Both state paths are beneath the state directory above. Outer log
`verification/os-local-ca3b829d.log` began `00:08:29`; numeric outer receipt
`verification/os-local-ca3b829d.exit-status` is **1**, with terminal `error:`.
Lead's recorded SIGINT to runner PID 2661600 stopped further scheduling under
host memory pressure while its worker drained. This is an intentionally
interrupted outer batch with two independently successful components, **not a
clean outer exit**. No additional run is needed for their unchanged inputs.
The accepted integrity audit above applies: local known-text copy/move/restart
assertions all ran; image rich-payload export/import SHA256 comparison actually
returned status 0 (`machine-shell.log`, `00:18:02`).

Actual prepared inputs (read from each component's existing `test-runner.log`
and immutable JSON; no build/evaluation):

| Artifact | Image fetch | Local transfer |
| --- | --- | --- |
| JSON | `/nix/store/2n2pcsr8mzl9cy8cg75kddgxbf6q4bc8-os-test-osctl-ct-image-fetch.json` | `/nix/store/9y01b1xcycl41d0ydclfya8npmzg7dfg-os-test-osctl-ct-local-transfer.json` |
| JSON derivation | `/nix/store/sxck0smzx71cc0bzp41qw38ivhy7rzdf-os-test-osctl-ct-image-fetch.json.drv` | `/nix/store/fzqdckm4s7hz5d0934ab86q3h9hrxgzf-os-test-osctl-ct-local-transfer.json.drv` |
| JSON SHA256 | `c00db6414cbe432ecff0a7cc28fc518ed542cc9cb1ca2ad01de5e58cfbe7c27d` | `f314219020338cbadd02bb1980e10211b3933320533373c9d9b9cce2014860c2` |
| System | `/nix/store/0xa18bq1yyzcgdypkz1pd4lj2k7xdyhv-vpsadminos-system-vpsadminos-26.05.git.ca3b829` | `/nix/store/831mhl4hlg5s0xpjgxys1s2ln0y0hw45-vpsadminos-system-vpsadminos-26.05.git.ca3b829` |
| Squashfs | `/nix/store/wqh16xwzyj0bhli9ig6qrz77z9s8mr8g-squashfs.img` | `/nix/store/w0j9bmw314nhp8nrmyc0r9q66nchba7d-squashfs.img` |

Both JSONs select kernel
`/nix/store/vpsm82445hs0kq75j6c6pjn4iqwilgbk-linux-6.12.119/bzImage`, initrd
`/nix/store/aypswxb94nrjdw07pvdl2rhx0qs0qpri-initrd/initrd`, QEMU
`/nix/store/m6gx5r0vygwn0jv6fkaljjhhzaf7pc6i-qemu-host-cpu-only-for-vm-tests-10.2.4`,
one 8192 MiB/four-CPU guest, and matching 8192 MiB shm accounting. Image fetch
has one 10 GiB disk; local transfer has two. Both systems' `sw/bin/zfs` resolve
to `/nix/store/vlv9kds4wafqnqbx8zcaiz5h149igh96-zfs-user-2.3-vpsadminos/bin/zfs`.
Image source metadata reports Alpine **3.24**, x86_64, vpsadminos/minimal; a
downloaded base-image archive digest was not retained in this receipt. The
independent random-payload SHA256 assertion proves that run's export/import
contents, without claiming a reproducible upstream image archive identity.

Quiescence rechecked read-only during this package: no `/proc` command-line or
open-file references to the exact local state directory or launcher, and runner
PID 2661600 plus retained helper PIDs 2689739/2767765 are absent. Existing state,
PID and lock files were left in place; no stop or cleanup action was performed.

Prepared **only** `verification/run-os-remote-ca3b829d.sh`; it was not executed.
The earlier all-four launcher is superseded for the next batch and would repeat
the two successful components. From the workspace, the lead can run:

```sh
bash work/2026-11-26-compressed-zfs-send/verification/run-os-remote-ca3b829d.sh
```

It requires exact clean head **ca3b829d5c253b68c8eae15f549fe3b6a51ae684** and
empty `VPSADMINOS_CONFIG`, creates a fresh unique
`/tmp/os-test-compressed-zfs-send-remote-ca3b829d-XXXXXX` state directory and
`launcher.log`, logs head/tree/lock/time/argv, then preserves the command's exit
or signal status with one `exec` and exactly one supported quoted brace filter:

```text
./test-runner.sh test --stop-on-failure --state-dir <unique-state-dir> '{osctl/ct-send-recv#happy-path,osctl/ct-send-recv#restart-between-steps}'
```

The existing runner uses `args[0]` and `File::FNM_EXTGLOB`; both named scripts
remain distinct paths. Default jobs=1 means sequential scenarios, each with two
8192 MiB/four-CPU guests: **16 GiB guest RAM, 16 GiB shm accounting, eight vCPUs,
two 10 GiB file disks** at peak, plus host/build overhead. Parent must admit
this against live concurrent load and keep the normal 8 GiB host reserve; do
not overlap with the active three-node vpsAdmin batch without fresh capacity.
Expected **20–45 minutes after inputs/images are available**, an estimate rather
than a timeout. Stop-on-failure prevents later scheduling after an unexpected
result. Parent owns launch/monitoring and native interruption for unsafe memory
pressure or an unexpected local kernel build; no automatic retry, timeout or
cleanup is added. Reassess stalled preparation or a run beyond that budget using
its existing logs. Remote prepared JSON/store paths and actual input receipts
remain pending the authorized run. No tests/builds/evaluations, source/test
edits, Git mutations, publication, integration or deployment occurred here.

## Executed remote application batch — 2026-11-27

The authorized invocation of `verification/run-os-remote-ca3b829d.sh` completed
at unchanged clean head **ca3b829d5c253b68c8eae15f549fe3b6a51ae684**. Native
execution 96891 exited **0**; authoritative outer records are
`verification/os-remote-ca3b829d-authorized.log` and
`verification/os-remote-ca3b829d-authorized.exit-status`. State is
`/tmp/os-test-compressed-zfs-send-remote-ca3b829d-sCiA7n`; its canonical
`os-test-osctl__ct-send-recv-5d7aa465/test-result.txt` is
`expected_success`.

The one runner test executed both selected scripts sequentially and finished
successfully in **895.83 seconds**:

| Script | Result |
| --- | --- |
| `osctl/ct-send-recv#restart-between-steps` | Passed in 632.09 s; its example passed in 171.97 s. Guest logs show source writes and destination reads of `restart-base`, `restart-sync` and `restart-state`. |
| `osctl/ct-send-recv#happy-path` | Passed in 175.13 s; its example passed in 130.71 s. Guest logs show destination reads of `before-rootfs`, `after-rootfs` and `after-sync`, followed by the return transfer and node1 reads of those values plus `before-return`. |

Together with the previously reconciled 6/6 image-fetch and 11/11 local-transfer
examples, **all selected OS application scenarios passed at this exact source**.
The raw ashift regression remains separately proven by
[zfs-test-evidence.md](zfs-test-evidence.md#final-raw-run-acceptance-receipt);
its provenance is unchanged.

Actual immutable input receipt, read from the completed run without reevaluation:

| Input | Exact identity |
| --- | --- |
| Git source | Head `ca3b829d5c253b68c8eae15f549fe3b6a51ae684`; tree `3a9a191801c2e116366234bbbf008366c5564e1c` |
| Repository source | `/nix/store/80a8yylb9vyq7wi3q8il3d3b3dsrfm43-test-runner-repository-source`, built by `/nix/store/psz9w74nl97r0rb55rag9x593g3kll4w-test-runner-repository-source.drv`, linking frozen source `/nix/store/vf0hczk7i09bap0bvmaikd639fd0sc60-source` |
| Lock graph | Git blob `32830f354ce99c84819c3f8bd722a417d08064ee`; SHA256 `6412ce66c16851cbb920a5ecda06f414da2a45f9bfa7e57939fba38cc09c761f`; complete node revisions are recorded in the raw receipt linked above |
| Prepared test | `/nix/store/4pv5664379yzki7cj0m27rxzv0k3fz06-os-test-osctl-ct-send-recv.json`; derivation `/nix/store/fdliphglwmahqg9h3mazmvpmr0kq4r7q-os-test-osctl-ct-send-recv.json.drv`; JSON SHA256 `74116298da62051760a6e46a9a0c8a67d1ae18c8368681dcc6611a4e322bbd80` |
| Node systems | `/nix/store/6yjlcwf8yqxmw2na0d9hwkma80n157yq-vpsadminos-system-vpsadminos-26.05.git.ca3b829` (derivation `/nix/store/dhylxzm2am9vyg4civfbbi0baf9d8gdb-vpsadminos-system-vpsadminos-26.05.git.ca3b829.drv`) and `/nix/store/m5h13ybskfclbwgrfzy4hy1cbligym7h-vpsadminos-system-vpsadminos-26.05.git.ca3b829` (derivation `/nix/store/1hqbb88xy8m1pl9zm3cr6mh08x9wpf4l-vpsadminos-system-vpsadminos-26.05.git.ca3b829.drv`) |
| Kernel | `/nix/store/vpsm82445hs0kq75j6c6pjn4iqwilgbk-linux-6.12.119/bzImage`; derivation `/nix/store/n6z6b8vdy495qqp14wgb2427nzrzl2py-linux-6.12.119.drv`; module tree `/nix/store/1dnyd47sk40792z1grzq3a9zm0pq27g4-linux-6.12.119-modules` |
| ZFS | Userspace `/nix/store/vlv9kds4wafqnqbx8zcaiz5h149igh96-zfs-user-2.3-vpsadminos` (derivation `/nix/store/vpvdy6pbvk68j5kl9djr2za8pj9w71zz-zfs-user-2.3-vpsadminos.drv`); module `/nix/store/1dnyd47sk40792z1grzq3a9zm0pq27g4-linux-6.12.119-modules/lib/modules/6.12.119/kernel/fs/zfs/zfs.ko.xz`; pinned source revision `481845fca6ae3f61ca2262c1a5693a58ae364650` as established in the raw receipt |

The prepared JSON accounts for two 8192 MiB/four-CPU guests, 16 GiB memory and
shm total, eight CPUs and one 10 GiB disk per node. Both use initrd
`/nix/store/aypswxb94nrjdw07pvdl2rhx0qs0qpri-initrd/initrd`; node squashfs
paths are `/nix/store/dbi94n0apnm9x6g21ba5z354pr5w13ay-squashfs.img` and
`/nix/store/7rfykslbjq2n47rwi3frg93ky07z7wwz-squashfs.img`.

### Duplicate-launch provenance

Unsuffixed `verification/os-remote-ca3b829d.log` and
`verification/os-remote-ca3b829d.exit-status` (**1**) belong only to accidental
duplicate execution 52881, state
`/tmp/os-test-compressed-zfs-send-remote-ca3b829d-FwevJD`. A watcher relaunched
the prepared script while capturing logs. After identity and ancestry proof,
the lead authorized SIGINT for duplicate PGID 1796264 only; wrapper 1796264,
runner 1796282 and preparation process 1797251 exited, while the accepted first
run under PGID 1794854 was preserved. The duplicate stopped during repository
source preparation with `error: interrupted by the user`, produced only
`launcher.log`, and is **neither a product failure nor application-test evidence**.

The final watcher receipt found the accepted PGID empty and no exact QEMU,
virtiofsd or state references. A later read-only recheck found no process command
line or open file descriptor referring to either exact state directory, and PIDs
1794854/1796264/1796282/1797251 are absent. State files were left intact; no
cleanup or process action occurred in this evidence package.

No evidence gap remains for the selected OS application batch. The previously
recorded descendant-dataset and byte-exact limitations remain unchanged. This
package used existing artifacts only: no test, build, evaluation, application
source/test edit, Git/CI/lifecycle mutation, publication, integration, deployment
or migration.

## Rebased target readiness — 2026-11-27

The reviewed feature was rebased from
`ff3450aad138e00d3be0e8a6b875b396d54d9e66..ca3b829d5c253b68c8eae15f549fe3b6a51ae684`
onto fresh `origin/staging`
`3e12206ba49afd839ecdffce4d20219ed1fd8d6e`, producing the two-commit range
`3e12206ba49afd839ecdffce4d20219ed1fd8d6e..39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`:

1. `5250c7eb8239e845f476fe5300c21fdb7857bcdf` — OS policy
2. `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` — ZFS regression

The policy stable patch ID is unchanged at
`8cc3358330b6742715aa81f33bf0b1a8ed73de35`. The regression patch ID changed
from `bff433cbf685c102534ecfdda861bc0291537c0f` to
`16c80cec08a6007e1e26b89465875b21d6dd5f6c` only because its sole overlap,
`tests/all-tests.nix`, inherited the target's removal of `zfs/ugidmap` and its
new generic-livepatch list context. Old and new base-to-head registration diffs
both add exactly one `"zfs/send-recv"` line after `zfs/overlayfs-deadlock`.
`git range-diff` reports the policy commit as `=` and only that context in the
regression commit. Exact base and head blob-pair comparison passed for all 14
other feature paths; their name/status sets also match. Thus the policy,
documentation, specs and test fixture blobs are byte-identical to the reviewed
and exercised branch.

Overlap-driven checks at rebased head `39d2ebd`:

- `nix-instantiate --parse tests/all-tests.nix` and locked nixfmt 1.5.0
  `--check tests/all-tests.nix`: passed.
- Direct evaluation with locked nixpkgs source
  `/nix/store/s9ai2k29jw25mk3xnbvl0j233ybc9rrm-source`: registration is a
  single test named `zfs-send-recv`, one `default` script, tags `ci` and
  `regression`.
- The repository's packaged `.#test-runner` output
  `/nix/store/h61x2br8djb4z66bj6jiclj2ag3by0w4-test-runner` supplied its
  declared gem and Ruby load paths without executing the installing shell hook.
  The real `TestRunner::TestEvaluator` DSL loaded the freshly rendered script:
  exactly eight examples, zero skipped and zero pending, covering compressed
  and uncompressed `9->12`, `9->9`, `12->12` and `12->9` cases. Two earlier
  harness attempts stopped before script evaluation because their ad hoc load
  paths lacked `pry`, then `osvm`; they are environment-load failures, not test
  results, and no gem install or cache mutation was performed.
- `bundle exec overcommit --diff refs/remotes/origin/staging`: Nixfmt,
  KernelEntryCorrectness and RuboCop all passed using the signed installed hook
  configuration and isolated existing bundle.
- `git diff --check` passed. The final range is exactly two coherent commits
  with no fixup/squash/WIP subjects, migration or schema paths, lockfiles,
  generated dependency updates, package pins or repeated update streams.

Prior unit, raw ZFS and application VM evidence remains reusable because no
reviewed feature blob changed. It was not rerun. No migration is required and
no persisted operation/log format changed. No push, force-push, repository
claim, merge, CI dispatch, configuration change or deployment was performed.
`dev-session worktree capture-comparison ... --as-is` saved exact comparison
base `3e12206ba49afd839ecdffce4d20219ed1fd8d6e` and head
`39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`.

## Rebased feature publication — 2026-11-27

An SSH fetch immediately before publication proved that `origin/staging` was
still `3e12206ba49afd839ecdffce4d20219ed1fd8d6e` and remote feature
`2026-11-26-compressed-zfs-send` was still the expected lease value
`ca3b829d5c253b68c8eae15f549fe3b6a51ae684`. Local HEAD was the clean reviewed
`39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` and descended from staging.

Two initial plain `git push` attempts stopped locally in the pre-push hook and
did not update the remote: the ambient Overcommit 0.71 runtime could not read
the signature-history format written by the repository's isolated Overcommit
0.76 bundle. The trusted unchanged configuration was re-signed with that
existing isolated bundle. Publication then ran under the same bundle, without
bypassing the hook:

```text
bundle exec git push \
  --force-with-lease=refs/heads/2026-11-26-compressed-zfs-send:ca3b829d5c253b68c8eae15f549fe3b6a51ae684 \
  origin \
  39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39:refs/heads/2026-11-26-compressed-zfs-send
```

Git reported the exact forced update `ca3b829d5...39d2ebdac`. A subsequent SSH
fetch and direct `git ls-remote --heads` proved remote feature equality with
`39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39` and unchanged staging equality with
`3e12206ba49afd839ecdffce4d20219ed1fd8d6e`. The local branch then matched its
remote with a clean worktree/index. Comparison capture again saved that exact
base/head pair.

One immediate GitHub Actions source lookup, without waiting or polling, found
five push runs created at `2026-11-27T21:06:32Z`, all attempt 1 and bound to
exact head `39d2ebdacdf0a72cbaf552e26ae97cdc74de4d39`:

| Run ID | Workflow ID | Workflow / source | Immediate status |
| --- | --- | --- | --- |
| `46068099032` | `163773839` | RuboCop / `.github/workflows/rubocop.yml` | queued |
| `46068099218` | `418457006` | Livepatch qualification / `.github/workflows/livepatch-qualification.yml` | queued |
| `46068099157` | `162100852` | CI / `.github/workflows/ci.yml` | queued |
| `46068099007` | `256961877` | RSpec / `.github/workflows/rspec.yml` | in progress |
| `46068099101` | `418457005` | Livepatch documentation / `.github/workflows/livepatch-docs.yml` | in progress |

No run had an immediate failure or conclusion. No CI wait, rerun, cancellation
or additional dispatch was performed. Publication did not acquire a repository
claim, merge staging, change source/configuration, deploy, or mutate lifecycle
state.
