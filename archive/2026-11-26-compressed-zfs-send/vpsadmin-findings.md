# vpsAdmin ZFS send inventory

Investigation by implementer1, 2026-11-26. No application edits, worktrees,
fetches, commits, tests, builds or deployment. Session identity verified with
`dev-session current` and matching `DEV_SESSION_SLUG`/`DEV_SESSION_WORKSPACE`.

## Source and coverage

- Canonical bare repository: `repos/vpsadmin.git`, origin
  `git@github.com:vpsfreecz/vpsadmin.git`.
- Recorded remote default: `refs/remotes/origin/HEAD` → `origin/master`,
  **`9e98d254277114535715353edfd5ddd77fab235e`**. All vpsAdmin path/line references
  below refer to this immutable tree, containing 3,244 tracked paths.
  A read-only `git ls-remote --symref origin HEAD` confirmed the same remote
  `refs/heads/master` and SHA at closeout; no fetch was performed.
- Its `flake.lock` pins vpsAdminOS
  **`e9d55bada43c888ae91139d549d156a0831817de`** (`staging`). The inherited
  `libosctl` implementation below was read at this exact pin, not inferred from
  today's vpsAdminOS default branch. Deployments can select another OS package.
- Read root AGENTS.md, documentation index, storage/download docs and applicable
  workspace projects/sessions/documentation/verification/team procedures. There
  is no nested AGENTS.md in this vpsAdmin tree.
- Whole-tree searches covered literal `zfs send`, symbolic `:send`,
  `Zfs::Stream`/`ZfsStream`, osctl send/copy wrappers, compression/large-block
  options and resume tokens, then followed every production constructor and
  transaction-chain caller. There are exactly three `ZfsStream.new` sites,
  two production literal `zfs send` strings and one executable test-fixture
  literal. Other literal matches are documentation, descriptions or assertions.
  No `receive_resume_token` or `resume_token` match exists in this tree.

## Execution and current flags

| Path and line | Purpose / current behavior |
| --- | --- |
| `libnodectld/lib/nodectld/zfs_stream.rb:5` | Shared NodeCtld wrapper sets `compressed: false`, `properties: false`, `large_block: true`; does not change the inherited intermediary default. This explicit false overrides any future libosctl default. |
| `libnodectld/lib/nodectld/commands/dataset/send.rb:14` | Remote dataset full/incremental transfer; constructs the wrapper, then `send_to` at line 26 through configured mbuffer. Source is last snapshot, optional base is first snapshot when count > 1 (lines 8–10). |
| `libnodectld/lib/nodectld/commands/dataset/local_send.rb:14` | Same-node, including between pools; same wrapper and snapshot selection, then `send_recv` at line 26. |
| `libnodectld/lib/nodectld/commands/dataset/download_snapshot.rb:54` | Incremental download **estimate** calls wrapper `size`; no stream is written here. Full estimate at line 63 reads snapshot `referenced`, rather than running a dry send. |
| `libnodectld/lib/nodectld/commands/dataset/download_snapshot.rb:104` | Full downloadable stream: `zfs send DS@SNAP \| gzip`; no `-c`, `-L`, `-p` or recursive flag. Bypasses wrapper. |
| `libnodectld/lib/nodectld/commands/dataset/download_snapshot.rb:108` | Incremental downloadable stream: `zfs send -I @BASE DS@SNAP \| gzip`; same bypass, keeps intermediary snapshots. Archive branch at line 73 mounts snapshot and runs tar; no ZFS send. |
| `libnodectld/lib/nodectld/commands/vps/send_config.rb:7` | Delegates setup to `osctl ct send config` at line 19. Sends pool, target ID, network/snapshot choices, passphrase and optional base/preexisting-dataset values; **no compression/send-option override**. |
| `libnodectld/lib/nodectld/commands/vps/send_rootfs.rb:7` | Delegates initial transfer to `osctl ct send rootfs ID`, no flags. OS owns send construction. |
| `libnodectld/lib/nodectld/commands/vps/send_sync.rb:7` | Delegates intermediary sync to `osctl ct send sync ID`, no flags. |
| `libnodectld/lib/nodectld/commands/vps/send_state.rb:7` | Delegates final transfer to `osctl ct send state`; only clone/start/restart/consistent options at lines 11–14. |
| `libnodectld/lib/nodectld/commands/vps/copy.rb:7` | Local clone/replace delegates `osctl ct cp`; pool/dataset/consistent/network/base only, no send flags. |
| `tests/suite/storage/branching-shared-snapshot-prune.nix:120` | Test setup manually runs plain `zfs send SNAP \| zfs recv DEST` to construct topology. Not a production policy path. |

At the pinned OS revision, `libosctl/lib/libosctl/zfs/stream.rb:314` and line
323 resolve the NodeCtld wrapper to `zfs send -L -v DS@SNAP`, adding
`-I @BASE` for incremental transfer. No `-c` or `-p`. `send_recv` at line 129
pipes to `zfs recv -F DEST`. The remote receiver is constructed by
`libnodectld/lib/nodectld/commands/dataset/recv.rb:10` as
`zfs recv -F -u DEST` behind mbuffer.

The inherited estimate at pinned `stream.rb:255` emits `zfs send -nv`
(plus `-I @BASE`), with `c` added only when compressed is true. It ignores
properties/large_block. Thus the current **download estimate does not add
`-L`**, despite the wrapper's constructor setting it. Real wrapper transfers
get size/progress from their actual send's verbose output (pinned lines
207–225), so their normal progress uses the real flags.

The exact CT/copy internal ZFS flags are an OS-owned boundary, not defined in
vpsAdmin. The OS inventory/design must carry those constructors and old/new
persisted operation semantics. Changing only NodeCtld::ZfsStream does not change
CT migration/copy policy; changing only OS defaults does not remove the explicit
false in NodeCtld::ZfsStream or update downloadable stream strings.

## Complete operation routing

| Operation | Route to execution above |
| --- | --- |
| Scheduled/manual transfer and backup | `api/models/dataset_action.rb:16` / line 22 → `Dataset::Transfer` / `Dataset::Backup`. Backup wraps Transfer at `transaction_chains/dataset/backup.rb:18`. Plan scheduling constructs backup actions at `api/lib/vpsadmin/api/dataset_plans.rb:86`. |
| Full / incremental / divergent backup | `api/models/transaction_chains/dataset/transfer.rb:52`, line 98 and line 127 → `Dataset::Send`; initial sends first full then remaining incremental, common-history sends incremental, divergent backup starts a new tree. |
| Local versus remote dataset transfer | `api/models/transaction_chains/dataset/send.rb:11` and line 36 choose Storage::LocalSend versus Recv + Send + RecvCheck. Node equality selects local at line 69. Transaction handles 5223/5221 lead to LocalSend/Send above. |
| Dataset migration, subtree and exports | `api/models/transaction_chains/dataset/migrate.rb:164`, line 196 and line 258 snapshot then Transfer for initial/intermediary/final phases. `rsync: true` branches at lines 143/157/250 use rsync instead; no ZFS stream there. |
| Dataset rollback / restore from backup | `api/models/transaction_chains/dataset/rollback.rb:86` and line 122 transfer newer source snapshots to backups; line 147 sends the chosen backup snapshot/branch to a temporary `.rollback` dataset. Local snapshot rollback itself uses no send. |
| VPS restore | `api/models/transaction_chains/vps/restore.rb:2` inherits Dataset::Rollback, adding VPS stop/start; same stream paths. |
| Reinstall's preservation backup | `api/models/transaction_chains/vps/reinstall.rb:69` → Transfer at line 81 for each dataset/open backup. Reinstall itself delegates OS reinstall, not a vpsAdmin ZFS-send constructor. |
| Snapshot NFS export preparation | `api/models/transaction_chains/export/create.rb:153` → Transfer at line 161 if source snapshot needs copying to open backup before export. |
| Download requiring target staging | `api/models/transaction_chains/dataset/incremental_download.rb:47` → Transfer before download when target must reach backup holding base; final export still uses direct download strings. Full source selection: `full_download.rb:5`. |
| VPS migration / evacuation / migration plans | `api/models/transaction_chains/vps/migrate/os_to_os.rb:39`, line 78, line 100 and line 130 → SendConfig, SendRootfs, optional SendSync, SendState. Higher-level migration entry points schedule this chain; no additional stream constructor. |
| Remote VPS clone | `api/models/transaction_chains/vps/clone/os_to_os.rb:152`, line 217, line 260 and line 266 → SendConfig, SendRootfs, optional SendSync, SendState. |
| Local VPS clone | Same file line 221 → Vps::Copy / `osctl ct cp`. |
| Remote/local VPS replacement | `api/models/transaction_chains/vps/replace/os.rb:160`, line 222, line 226 and line 266 → SendConfig + Rootfs + State remotely or Copy locally. Backup preservation additionally uses Dataset::Transfer at line 380. |
| CLI snapshot send | `client/lib/vpsadmin/cli/commands/snapshot_send.rb:56` selects full/incremental API export; line 90 removes gzip and writes stream to stdout. It does not execute local `zfs send`. |
| CLI local dataset/VPS backups | `client/lib/vpsadmin/cli/commands/backup_dataset.rb:258` / line 280 consume SnapshotSend into local `zfs recv -F`; safe-download branch at line 294 downloads gzip first and line 335 receives via zcat. `backup_vps.rb:2` inherits this route. |

Other wrappers: `api/models/transactions/storage/send.rb:7`,
`storage/local_send.rb:7` and `storage/download_snapshot.rb:6` construct the
transaction inputs; they add no ZFS flags. SendConfig and Copy API transaction
constructors are `api/models/transactions/vps/send_config.rb:17` and
`vps/copy.rb:15`. Send cleanup/cancel and pool send-key generation/authorization
manage OS state/access; they do not emit a dataset send stream.

There is no retained `vpsadmind/` executable tree or root `scripts/` directory
at this head. Whole-tree literal and symbolic searches found no additional
operational shell/tool send constructor. Database migrations contain schema/data
changes, not another send implementation. External maintenance repositories and
operator scripts outside this repository are outside this inventory.

## Configuration choices and recommendation

Use one new boolean daemon setting, **`zfs.send.compressed: true`**, for
vpsAdmin-owned fresh sends. Keep the signed API transaction inputs unchanged.
Use OS daemon policy for delegated CT sends/copies. This is the smallest
effective seam agreed with architect0; a destination-policy or generic flags
framework is unnecessary for the requested default change.

- Add default in `libnodectld/lib/nodectld/config.rb` beside existing subsystem
  defaults. `AppConfig.load` merges implicit defaults, YAML, then secret overlays
  (lines 293–320); recursive leaf merge preserves explicit boolean false
  (lines 421–430). Old YAML lacking the key inherits the new default.
- Existing Nix `vpsadmin.nodectld.settings` is freeform YAML
  (`nixos/modules/vpsadmin/nodectld/options.nix:28`); generated config at line 46
  can set `zfs.send.compressed = false` without a new typed Nix module option.
- Read policy once when starting a fresh stream/download command; retain that
  value through its estimate and send. Pass boolean to the shared wrapper,
  retain existing `properties:false` and transfer `large_block:true`; add only
  `-c` conditionally to the two direct download commands. **Do not add `-L` to
  downloads.** Do not globally rewrite every `zfs` invocation.
- Runtime get/patch already exists (`remote_commands/get.rb:7`, `set.rb:7`,
  `config.rb:413`). However `nodectl/lib/nodectl/commands/set.rb:34` converts only
  digits; `false` remains string `"false"` and is truthy in Ruby. Document
  YAML/Nix boolean as the initial opt-out, or deliberately add a narrow boolean
  normalization for this policy. Never imply the current CLI string is a boolean.
- Avoid arbitrary ZFS flag strings: they can accidentally change properties,
  recursion, encryption or resume semantics. Future settings should use named,
  validated fields at the owning layer only when a concrete need arises.
- API SysConfig/dataset plans are not needed for a host transfer-encoding
  default. Plans presently schedule operations, not send flags. If a future
  per-destination policy is required, API chains know both source and target;
  remote daemon Send input only has addr/port and source fields. Add deliberate
  signed options at that later boundary, rather than matching network addresses.

Persisted transaction input is JSON signed at `api/models/transaction.rb:159`;
node `command.rb:49` parses it and `commands/base.rb:13` installs only present
instance variables. Absent future fields read as nil, nested JSON keys remain
strings. No existing send compression option is persisted in these transactions,
so old queued commands naturally use the node's new fresh-send policy. No schema,
API, generated-client or transaction-log format change is needed for this design.
Optional nil options must be omitted at the osctl boundary: its formatter
(`utils/osctl.rb:54`) emits booleans as `--foo`/`--no-foo`, but nil as `--foo ""`.

## Compatibility, resume and checks

- `-c` preserves compressed ZFS blocks; it is separate from gzip wrapping of
  downloaded files. Actual byte savings depend on stored data/compression.
  Receiver feature/algorithm support and rollback requirements need the OS/ZFS
  design evidence; this investigation did not interrogate live node versions.
  Download streams can be consumed on member-operated ZFS versions, unlike
  controlled node-to-node transfers. Keep an opt-out and document that boundary.
- No ZFS token resume constructor was found. Node remote receiver lacks `-s`;
  rollback removes received snapshots while preserving the incremental common
  base (`commands/dataset/recv.rb:54`, `local_send.rb:47`). Transaction retry is
  not token-based continuation. Do not invent resumability in this change.
- Client `snapshot download --resume` (`snapshot_download.rb:39`, line 84)
  resumes HTTP/file bytes for an existing export; it does not invoke `zfs send
  -t`. Existing exports are reused by `base_download.rb:11`. Preserve their
  checksum/bytes instead of appending a regenerated stream with different policy.
- If future OS work adds token sends, use the token-defined continuation and
  do not append fresh-send policy flags to `zfs send -t TOKEN`. CT send stage
  persistence/absent-key behavior remains owned by the OS investigation.
- Quick verification seams for implementation: existing
  `libnodectld/spec/nodectld/{config,zfs_stream}_spec.rb` and
  `commands/dataset/{send,local_send,download_snapshot}_spec.rb`. Cover default
  and explicit false; full/incremental actual argv and estimate compression;
  unchanged `-p`/`-L` behavior; one policy sample per command. Existing stream
  specs mostly test transport, so command construction needs direct assertions.
- From the documented `nix develop .#libnodectld` component shell, run focused
  `bundle exec rspec` for those files plus touched-component RuboCop. Later,
  after committed final review, existing integration scenarios include
  `storage/backup-full-incremental`, its `-remote` variant,
  `storage/snapshot-download-full-stream`,
  `storage/snapshot-download-incremental-stream`,
  `storage/rollback-from-remote-backup`, and existing interrupted send/receive
  scenarios. Use known file contents/checksums to prove preservation. CT/copy
  tests belong to the OS policy package. These are recommendations, **not run**.
- Technical documentation home: `docs/storage/README.md` for daemon policy and
  `docs/storage/download.md` for compressed-block versus gzip/member receiver
  compatibility; configuration example can use existing freeform Nix setting.

Remaining limits: no runtime/ZFS execution, live pool feature audit or end-to-end
proof; no external scripts inventory; exact OS CT/copy persistence/flags and
ZFS compatibility/history synthesis belong to architect0 and the OS inventory.
Only a bounded last-five-change history read was used; no historical policy
rationale is asserted.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-compressed-zfs-send/
