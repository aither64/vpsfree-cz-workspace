# vpsAdminOS ZFS send inventory

Investigation only, implementer0, 2026-11-26. No application edits, fetches,
worktrees, commits, tests, builds or deployments were performed.

## Revision and coverage

- Verified `dev-session current` and both identity environment variables match
  `2026-11-26-compressed-zfs-send`, workspace
  `/home/aither/workspace/ai/vpsfree.cz`.
- Read workspace AGENTS, full projects/sessions/documentation/verification
  procedures, `docs/agent-teams.md`, documentation/handoff skills, and the
  repository AGENTS, README and relevant send/export documentation.
- Read canonical bare `repos/vpsadminos.git`, remote
  `git@github.com:vpsfreecz/vpsadminos.git`. Local `origin/HEAD` points to
  `origin/staging`, exact SHA **ff3450aad138e00d3be0e8a6b875b396d54d9e66**
  (2026-11-25, `os: update packaged gem dependencies`). All references below are
  repository-relative `path:line` at that immutable SHA. This is the current
  locally recorded remote-default head; network freshness was not checked.
- Searched the complete tracked tree for literal `zfs send`, helper constructors,
  symbolic `:send`, compression switches, backup/restore/resume names and receive
  token handling. Cross-checked every text file mentioning both ZFS and send
  (356 files mention ZFS), every `Zfs::Stream` / `Exporter::Zfs` construction,
  and all callers of the direct dataset-copy helper. No additional in-tree
  application command builder was found. External dependencies and callers of
  public library methods remain explicit boundaries.

## Command builders and current flags

There are **three production command builders**, with a separate dry-run path.

| Builder / location | Current invocation and defaults | Execution / indirect entry points |
| --- | --- | --- |
| `libosctl/lib/libosctl/zfs/stream.rb:41`, `:314`, `:323` | `zfs send [-c] [-p] [-L] -v [-I/-i @from] ds@snap`. Actual defaults: compressed **false**, properties true, large_block true, intermediary true. The comment at `:38` incorrectly says compressed defaults true. | `spawn` `:56`; `spawn_with_mbuffer` `:65`; `write_to` `:100`; `send_to` `:113` through mbuffer; `send_recv` `:129` through `zfs recv -F`; `pipe_cmd` `:153` / `pipe_io` `:182`; final fork/exec `:207`. All share the same actual command builder. No in-tree production callers of `write_to`, `send_to` or `pipe_io` were found. |
| `libosctl/lib/libosctl/zfs/stream.rb:255` | Size estimate: `zfs send -nv[c] [-I @from] ds@snap`. Includes compression when enabled, but omits properties/large-block flags and always uses `-I`, even for actual `intermediary: false` / `-i`. | Public `size` `:135` caches the estimate. Actual send also parses its own `-v` total at `:223`; current transfer progress callbacks ask for size after spawning. Standalone preflight estimate remains a separate path to keep aligned. |
| `libosctl/lib/libosctl/exporter/zfs.rb:122`, `:211` | `zfs send [-c] [-I @from] ds@snap`, no `-p`, `-L` or `-v`. `compressed_send` is read from opts, absent/nil means false. | `dump_base` `:54`, `dump_incremental` `:65`, dataset iteration `:83`; `Open3.pipeline_r` `:152` writes each stream into a tar member, optionally through external `gzip -c` `:160`. |
| `osctld/lib/osctld/container/dataset_builder.rb:48` | Direct `zfs send -p -L [-i @from] ds@snap \| zfs recv -F dst`, no compressed flag or progress/estimate helper. | `Container::Builder#copy_datasets` in `osctld/lib/osctld/container/builder.rb:94` delegates here. **No in-tree production caller of that delegator was found**; current copy/move uses LocalTransfer below. It is still a public callable path and cannot be omitted from an all-path default. |

The generic command wrapper `libosctl/lib/libosctl/utils/system.rb:125` simply
interpolates `zfs <cmd> <opts> <component>` into `syscmd`; the only in-tree
symbolic `zfs(:send, ...)` calls are Stream's size estimates. SSH transport is
constructed by `libosctl/lib/libosctl/utils/migration.rb:3` and adds the
send/receive protocol version; it does not choose ZFS flags.

## Operation map

| Operation | Complete in-tree producer chain / line references | Current send flags |
| --- | --- | --- |
| Remote container move or clone, at once | CLI `osctl/lib/osctl/cli/app.rb:1437`; `osctl/lib/osctl/cli/send.rb:121`; daemon `osctld/lib/osctld/commands/container/send_now.rb:11` invokes config, rootfs, state, cleanup. | Same flags as the individual steps below. No compression CLI option. |
| Remote prepare | `osctl/lib/osctl/cli/send.rb:44` → `osctld/lib/osctld/commands/container/send_config.rb:11`, skeleton export at `:90`. | **No data send.** Exporter writes metadata/config/hooks only, not `dump_rootfs`. |
| Remote initial rootfs, existing snapshots, from-snapshot and preexisting target variants | `osctld/lib/osctld/commands/container/send_rootfs.rb:22`, `send_dataset :46`, `send_snapshot :68`; root plus descendants `:30`. | Stream default `-p -L -v`, no `-c`. Full plus `-I` incremental by default; `--no-snapshots` selects `-i`. From-snapshot can send one base plus an incremental, or incremental only for preexisting datasets. mbuffer then SSH `:84`. |
| Remote optional sync | `osctld/lib/osctld/commands/container/send_sync.rb:23`, `send_dataset :50`, root and descendants `:31`. | Stream `-p -L -v -I @previous` by default, `-i` when snapshots disabled, no `-c`; mbuffer then SSH `:66`. |
| Remote final state / cutover, including retry | `osctld/lib/osctld/commands/container/send_state.rb:23`, `:45`, `send_dataset :116`, root and descendants `:59`. | Same as sync, from last successful ordinary snapshot. Failed cutover snapshot is removed and recreated `:100`; retry is a fresh incremental send. |
| Local container copy and move, at once or stepped | CLI `osctl/lib/osctl/cli/app.rb:1082`, `:1172`; daemon `osctld/lib/osctld/commands/container/copy.rb:16`, `move.rb:16`; copy/move step subclasses share `local_transfer/{config,rootfs,sync,state}.rb`. Config records dataset map at `local_transfer/config.rb:49`. | Shared `local_transfer/base.rb:108` constructs Stream with `intermediary: false`, hence `-p -L -v` plus `-i @from` for increments, no `-c`; local `zfs recv -F` at `:130`. |
| Local rootfs / selected snapshot / sync / final state | `osctld/lib/osctld/commands/container/local_transfer/rootfs.rb:37` sends selected full snapshot then `-i` base, or full base alone; `sync.rb:18` sends incremental; `state.rb:16` recreates failed state snapshot and `:28` sends final increment. | Same shared local-transfer flags for every dataset. Local final-state retry is also an operation retry, not a ZFS resume-token send. |
| Container archive export / backup primitive | CLI `osctl/lib/osctl/cli/app.rb:1397`; request `osctl/lib/osctl/cli/container.rb:1063`; daemon `osctld/lib/osctld/commands/container/export.rb:24` → Exporter. Base `:34`, optional stopped final increment `:36`. | Full `zfs send ds@snap`, incremental `zfs send -I @base ds@snap`. Daemon passes only outer `compression`, so **no `-c` currently**, despite export documentation suggesting ZFS compression can be selected. |
| Legacy OpenVZ converter export with ZFS source | `converter/lib/vpsadminos-converter/cli/vz6/base.rb:73` selects exporter subclass `converter/lib/vpsadminos-converter/exporter.rb:24`; `cli/vz6/export.rb:16` passes `compressed_send`; `:49` exports base/final increment. | Exporter full / `-I`, optional `-c` only with `--zfs-compressed-send`; no `-p/-L`. Non-ZFS tar export performs no ZFS send. |
| Legacy converter migration with ZFS source | `converter/lib/vpsadminos-converter/cli/vz6/migrate.rb:7` stages persisted options; `:118` / `:125` reload them for sync/transfer; `vz6/migrator/zfs.rb:5`, `:24`, `:72`, `:93` construct Stream. | `-p -L -v`, full and `-I` increments; `-c` only when persisted `zfs_compressed_send` is true; plain spawn then SSH, no mbuffer. |
| Image stream archive creation | `osctl-image/lib/osctl/image/operations/image/export.rb:34` always calls `export_stream :58`; Exporter at `:60`. `build`, `test`, `instantiate`, `deploy` can reach image construction/rebuilding. | Explicit `compressed_send: false`, `compression: :gzip`: uncompressed ZFS stream, externally gzipped tar member. Root and configured descendant datasets all use Exporter. Tar filesystem archive export `:43` has no ZFS send. |
| znapzend host backups | `os/modules/os-modules.nix:28` imports `os/modules/services/backup/znapzend.nix`; that module imports nixpkgs' znapzend module `:118`, renders persistent ZFS-property backup plans `:71` / `:135`, invokes external `pkgs.znapzend` `:104` / `:151`. | **External builder**, not libosctl. Wrapper passes log options, no-destroy, auto-creation and enabled `services.znapzend.features` `:106`. Pinned dependency follow-up below verifies compressed defaults off and `features.compressed` enables `-Lce`. |

### Restore, receive, resume and scripts

- Container archive import/restore does not send: command
  `osctld/lib/osctld/commands/container/import.rb:125` →
  `container/importer.rb:206`, `:312`, `:358`, `:383` → Builder `:123` →
  `container/dataset_builder.rb:80`. It extracts `.dat` or `.dat.gz`, optionally
  gunzips, then `zfs recv -F` (`:96`). Existing stream member naming does not
  encode inner `-c`; receivers read the ZFS stream format itself.
- Remote receive uses mbuffer then `zfs recv -F -u` in
  `osctld/lib/osctld/send_receive/commands/receive_base.rb:47` and
  `receive_incremental.rb:49`. No sender-policy flag is needed by these commands.
- No `receive_resume_token`, `zfs send -t`, or resumable `zfs recv -s`
  implementation was found in vpsAdminOS. Send-log authentication `token` is not
  a ZFS resume token. No separate backup/restore send implementation or
  application shell-script producer was found under `tools/`, `image-scripts/`
  or installer modules. vpsAdmin node backup orchestration is another repository.
- Explicit regression-test sends are separate from application policy:
  `tests/suite/zfs/ugidmap/send-recv.sh:20` plain full send and `:29` full `-p`;
  `tests/suite/zfs/boot-modes.nix:96` plain full send; kernel-specific
  `tests/kernel-specific/6.18.49/suite/zfs/rsend-promoted-cycle-6.18.49.nix:14`
  rewrites an external upstream `zfs send -R` regression. These flags assert
  specific ZFS behavior and should remain explicit.
- Indirect upstream test execution lives in `tests/suite/zfs/full-suite.nix:780`
  and `:791` and imported ugidmap tests. Those packaged ZFS tests contain their
  own sends outside this repository; changing application defaults does not
  change them. No claim is made to enumerate all commands in external packages.

## Existing settings, persistence and concrete choices

| Seam | Existing contract | Small compatible recommendation |
| --- | --- | --- |
| Daemon host configuration | `os/modules/osctl/osctld.nix:17` generates JSON from freeform `osctld.settings` (`:42`); service passes `--config` `:118`. `osctld/lib/osctld/config.rb:168` loads it once; nested config objects use `fetch` defaults and named accessors. `SendReceive :58` currently holds only send/receive mbuffer config. | Add nested `zfs.send.compressed`, default **true**, in Ruby Config; operator override `osctld.settings.zfs.send.compressed = false;`. A general `zfs.send` group covers remote/local/export; `send_receive` alone would miss local copies and exports. Preserve existing freeform JSON behavior and avoid global config reads in libosctl. |
| Reusable library APIs | Stream already accepts `compressed:` along with `properties:`, `large_block:`, `intermediary:`. Exporter accepts `compressed_send:` separately from outer `compression:`. | Default omitted compressed settings on, preserve explicit false, and have daemon call sites pass the daemon boolean. Extend with future named validated settings only when needed; no raw flag-string framework. Route the dormant DatasetBuilder copy path through the same policy, preserving its existing `-p/-L/-i` behavior. |
| Converter | `converter/lib/vpsadminos-converter/cli/app.rb:119` common vz6 flags include opt-in, non-negatable `--zfs-compressed-send :130`. Existing export/migration call sites already forward it. | Keep its name, set default true and allow `--no-zfs-compressed-send`. No separate configuration loader. Preserve old persisted migration options as recorded, including absent/nil → false, rather than retroactively changing staged operations. |
| Standalone image builder | `image-scripts/bin/config:99` sources image `config.sh`, emits named fields `:135`; `Operations::Config::ParseAttrs :30` returns nonempty values; `osctl-image/lib/osctl/image/image.rb:38` loads these. Exporter has explicit false, independent of osctld. | Optional image attribute `ZFS_COMPRESSED_SEND=true|false`, default true; reset/emit it in `bin/config`, validate/expose it on Image, and replace exporter hardcoded false with the image value. This covers build/test/instantiate/deploy rebuilds through one established seam. Preserve explicit external `compression: :gzip`. This is a proposal, not an existing variable. A global per-command opt-out would instead need propagation through all rebuild entry points; no requirement for that broader CLI change was established. |
| znapzend | Inherited `services.znapzend` options plus `features`, rendered backup plans, independent process. | Existing `services.znapzend.features.compressed = true;` enables `-Lce`. To include it in default-on scope, set this option with `lib.mkDefault true` in the owning vpsAdminOS wrapper; explicit false remains an opt-out. This changes large/embedded-block flags as well as compression and needs corresponding receiver compatibility. See dependency evidence below. |

Outer archive `compression` is not the same setting as ZFS send compression.
`libosctl/lib/libosctl/exporter/zfs.rb:185` preserves current semantics: `:auto`
uses gzip if compressed-send is off or the dataset's current compression property
is `off`, otherwise stores the stream without outer gzip; `:gzip` always gzips;
`:off` disables outer gzip. Keep those semantics. In particular, image export's
explicit `:gzip` remains deliberate even with inner `-c` enabled.

Persisted operation options matter for rollback:

- Remote `SendReceive::Log::Options` (`osctld/lib/osctld/send_receive/log.rb:13`,
  `:49`, `:74`) loads string keys to symbols and rejects unknown keys at `:62`.
  Records ctid, port, dst, cloned, key_name, snapshots, from_snapshot,
  preexisting_datasets and protocol_version. Absent ordinary values become nil;
  cloned serializes as a boolean; only protocol_version defaults current.
- Local `LocalTransfer::Log::Options` (`osctld/lib/osctld/local_transfer/log.rb:32`,
  `:41`, `:70`) similarly rejects unknown keys. Records operation, destination,
  user/group, network flag, from_snapshot and dataset map; absent custom-dataset
  flag becomes false, datasets becomes `[]`, optional values become nil.
  Neither log currently stores compression. Container saves/loads these at
  `osctld/lib/osctld/container.rb:929`, `:1117`.
- Converter `vz6/migrator/state.rb:34`, `:72`, `:102` stores the complete options
  hash through Marshal; `cli/vz6/migrate.rb:17` includes `zfs_compressed_send`.
  Old absent keys are not defaulted on load; the stream call receives nil.
- **Do not add compression to strict transfer Options for this change.** Old
  daemons would refuse the new key on downgrade. A new top-level log field would
  be ignored by old explicit load methods, but lost on their next dump/save; it
  does not preserve policy through downgrade. Daemon-level policy on each fresh
  stream avoids a state-schema change. Whether policy must be frozen for an
  entire multi-step operation is a design choice, not an existing guarantee.

## Compatibility and minimal verification proposal

- Preserve current per-path properties, large-block and intermediate-snapshot
  choices. Exporter currently omits `-p/-L`; enabling `-c` must not silently add
  those flags. Dataset properties/ACL and image portability are separate contracts.
- Align estimate flags with actual sends, including `-c` opt-out, `-p/-L`, and
  `-i` versus `-I`; no parser/progress format change is required for compression.
- No wire-protocol extension or synchronized daemon upgrade follows from a
  boolean controlling an already supported ZFS stream feature. Existing protocol
  version checks still apply (`osctld/lib/osctld/send_receive/commands/base.rb:16`).
  Actual receiver support/pool features and historical compressed-send failures
  require the architect's ZFS compatibility/history analysis; this inventory is
  not experimental proof for all deployed hosts or external receivers.
- If another repository implements `zfs send -t`, its token must remain
  authoritative for stream features; do not append fresh-send policy to token
  resumes. There is no in-tree vpsAdminOS token path to modify.
- Current stable selector `os/packages/linux/available-kernels.nix:20` is
  **6.12.119**, ZFS pin `os/packages/linux/catalog/6.12.119.nix:7` =
  **481845fca6ae3f61ca2262c1a5693a58ae364650**. Unstable selector `:21` is
  **6.18.49**, pin `catalog/6.18.49.nix:20` =
  **60536e063336cb5daaec84637297f738a399c44c**. Kernel/user packages consume
  matching catalog pins in `os/packages/linux/packages.nix:66` / `:79`;
  `os/packages/zfs/default.nix:78` fetches the vpsfreecz/zfs fork and `:313` names
  it `2.3-vpsadminos`. Retained older kernel catalog entries also have their own
  ZFS pins; do not assume the selector describes every deployed host.
- Small edits: Config plus daemon's five relevant data-send call sites
  (three remote, shared local-transfer, archive export), both libosctl defaults
  and common estimate construction, dormant direct-copy policy, converter switch,
  image attribute/export plumbing, and owning docs/man pages. No new generic
  settings subsystem or persisted state is necessary.
- Quick checks, when implementation is authorized: focused existing specs
  `libosctl/spec/libosctl/zfs/stream_spec.rb` (default/explicit false, actual and
  dry-run parity), `libosctl/spec/libosctl/exporter/zfs_spec.rb` (inner/outer
  compression matrix), `osctld/spec/osctld/config_spec.rb`, existing transfer
  command specs, converter CLI/export/migrate specs, and image config/export
  specs. Use repository Nix shells and required hooks. This investigation ran none.
- Longer acceptance candidates, after committed quick checks and independent
  review: existing `osctl/ct-send-recv`, `osctl/ct-local-transfer`, relevant
  export/import image tests, with compressed and opt-out payload integrity and
  descendant-dataset assertions. The repository AGENTS requires data-integrity
  verification for transfer/backup/restore tests. Scope exact VM cases to the
  final design; no full kernel/ZFS test campaign is justified by this inventory.
- Documentation homes to update with implementation: container send/receive,
  export/import, converter man page, image man page and image-scripts attribute
  reference. This temporary inventory belongs in session records and does not
  alter product documentation.

## Remaining limits and next owner

Architect0 owns final synthesis, compressed-send historical safety, downstream
ZFS fixes and the design/verification brief. Other repository investigators own
vpsAdmin backup/restore and token-resume call sites. External znapzend flags were
closed by the bounded follow-up below; the installed/deployed machine version
matrix and site overrides remain unverified. This artifact
closes the bounded in-repository source inventory, not implementation or runtime
acceptance. Lead owns acceptance and linking it from plan/state.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/

## Bounded znapzend dependency follow-up

Requested by lead after accepting the in-tree inventory. Read-only upstream
HTTP source reads; no Nix evaluation, dependency fetch/materialization, builds,
Git fetch or repository mutations. Root `flake.lock` maps `root.inputs.nixpkgs`
to `nixpkgs_2`, pinned **0dc498bfe49baeb18b0f9891e800b53bb2603193** (the separate
`nixpkgs` lock node belongs to impermanence and is not the root package set).

- The [pinned NixOS module](https://github.com/NixOS/nixpkgs/blob/0dc498bfe49baeb18b0f9891e800b53bb2603193/nixos/modules/services/backup/znapzend.nix#L418)
  declares `services.znapzend.features.compressed` through `mkEnableOption`.
  Its default is **false**, as verified in pinned `lib/options.nix:186`.
  The description explicitly says it adds **`-Lce`**, requiring compatible
  sending/receiving pool features. It is a daemon-wide feature, not a per-plan
  option in `zetup`.
- The [pinned package](https://github.com/NixOS/nixpkgs/blob/0dc498bfe49baeb18b0f9891e800b53bb2603193/pkgs/by-name/zn/znapzend/package.nix#L43)
  selects **znapzend 0.23.2**, upstream `oetiker/znapzend` tag `v0.23.2`, source
  hash `sha256-UvaYzzV+5mZAAwSSMzq4fjCu/mzjeSyQdwQRTZGNktM=`. Read the named
  upstream tag; the Nix source hash was recorded, not independently recomputed.
- [Upstream `lib/ZnapZend/ZFS.pm:16`](https://github.com/oetiker/znapzend/blob/v0.23.2/lib/ZnapZend/ZFS.pm#L16)
  initializes `compressed` to 0. At `:631` increments select `-I` by default
  (`-i` with skipIntermediates), `:632` sets `@sendOpt` to `-Lce` only when
  compressed is enabled, and `:714` / `:717` apply those options to incremental
  and full sends. [CLI `bin/znapzend:13`](https://github.com/oetiker/znapzend/blob/v0.23.2/bin/znapzend#L13)
  recognizes `compressed` in `--features`; its embedded man page `:502`
  documents these semantics. Compression is **not already on by default**.
- vpsAdminOS already wires this correctly: its wrapper maps true feature values
  to names at `os/modules/services/backup/znapzend.nix:20` and passes the comma
  list through `--features` at `:111`. No CLI plumbing or external source patch
  is needed. Recommended default-on edit is
  `services.znapzend.features.compressed = lib.mkDefault true;` in that wrapper;
  an explicit deployment setting of false overrides it. Leave other features
  and backup plans unchanged. Do not equate the resulting `-Lce` bundle with
  libosctl's compression-only `-c` switch.
- This establishes the source default and configuration seam, not actual
  deployed feature values. No production configuration overrides were inspected.
  External resume behavior was outside this bounded follow-up; enabling another
  feature such as resume is not part of the recommendation.
