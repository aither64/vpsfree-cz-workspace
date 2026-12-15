# Guard automatic expansion on the backing zpool

The design is settled for one package owned by `implementer0`, subject to
lead acceptance and completion of checkout hook preparation. No open product
decisions. Evidence below uses vpsadmin `d1c0441950b5e8eca20a3d8f29689af4a83d88da`.

## What is missing

The node already checks the **configured filesystem** before raising a
refquota. When that filesystem is `tank/ct`, its ZFS `used` omits siblings
on `tank`. For example, a 2 TiB root with 64 GiB available is already below
its 5% reserve of about 102 GiB. If `tank/ct` has 100 GiB used and 64 GiB
available, the current calculation allows a 20 GiB increase because 44 GiB
would remain above the child's 20 GiB floor. It also logs each denial.

`Daemon` wires `StorageStatus` to `DatasetExpander` in `libnodectld/lib/nodectld/`.
The supervisor's `node/rpc.rb#list_pools` supplies both the first path segment
(`pool.name`, e.g. `tank`) and managed filesystem (`pool.fs`). Siblings are
supported. The `pools` schema and `Pool` model impose no unique root, and
`OsCtlUsers#setup_pool_users` explicitly groups filesystems by this name.

`StorageStatus#read` reads each configured subtree recursively, then calls
`DatasetExpander#check`. The pinned vpsAdminOS `d1ef52fbace36e9f31b418ed0767f57fed6a5c95`
`libosctl/lib/libosctl/zfs/{property_reader,dataset_tree}.rb` uses
`zfs get -Hp` and constructs empty ancestors from paths. A `tank` node in a
recursive `tank/ct` result need not have root properties.

## Decision and invariants

- Retain enablement, hypervisor role, `refquota_check`, nonempty datasets,
  the existing dataset trigger and growth size. Defaults in `config.rb`
  trigger below 512 MiB available or 1% of refquota and add the larger of
  20 GiB and 10% of refquota. Keep all existing settings and rounding.
- Apply the existing reserve independently to **both** managed filesystem
  and backing root. In bytes, spendable space is
  `available - max(min_pool_avail_bytes, round((min_pool_avail_percent / 100.0) * (used + available)))`.
  Defaults are 20 GiB and 5%. Allow the full proposed increment only if
  it fits both allowances, including equality. A tighter child quota still
  wins. ZFS filesystem `available` measures usable space. Raw device free
  space, dataset refquota and asynchronously reported API MiB counters
  cannot substitute for either measurement.
- Pass a fresh local hash keyed by `pool.name` from each `StorageStatus#read`
  to the expander, for example `check(pool, root_budgets: {})`. On first
  eligible use, reuse the managed sample for a root filesystem. For a
  nested filesystem obtain the backing sample with the nonrecursive
  `OsCtl::Lib::Zfs::PropertyReader#read([pool.name], %w[used available])`
  and exact tree lookup as in `PoolStatus#read_pool_space`. At most one
  additional read per distinct needed root per pass. Avoid extra work for
  ineligible pools. Never recurse into unrelated sibling datasets.
- Keep each filesystem's existing accounting. After a successful ZFS set,
  subtract the increase once from the shared root allowance too. Root and
  child rows in either order must respect earlier successes. A quota
  increase reserves no physical blocks, so re-reading each sibling alone
  would spend the same headroom repeatedly. No debit on rejection or set
  failure. Discard these projections at the end of the scan.
- Use only current, valid, nonnegative byte values for both space pairs.
  Reset managed capacity on each read of a reused pool. Missing rows,
  absent or malformed properties (including missing `used` coerced to zero)
  must not admit growth. Cache a failed root lookup for that pass. Handle
  `SystemCommandFailed` locally with the existing storage warning convention,
  keeping other roots and ordinary `storage_statuses` reporting working.
  Remove per-dataset low-space messages. Keep genuine read/set failure
  diagnostics. No new alerts, persisted latch, timer or restart dependency.
- Reject before `expand_dataset`. No `zfs set`, snapshot quota edit, event
  enqueue or notification. A successful set still updates the snapshot and
  queues the existing MiB-valued `dataset_expansions` event. Only then can
  `api/lib/vpsadmin/supervisor/node/dataset_expansions.rb` invoke
  `ProcessEvent` and `Mail::VpsDatasetExpanded`, or save a locked event for
  `Tasks::DatasetExpansion#process_events`. Leave previous events, manual
  expansion chains, shrink, enforcement and administrator monitoring alone.

## Package and acceptance

`implementer0` owns the worktree edits, checks, commit window, evidence and
fixes. Limit changes to `libnodectld/lib/nodectld/{storage_status,dataset_expander}.rb`,
their existing `libnodectld/spec/nodectld/*_spec.rb` counterparts and the two
selector files below. Explain the empty ancestor and per-pass projection
beside the code. No existing product page specifies the automatic cutoff.
Use `architect0` for technical clarification and the lead for scope changes.

1. Exercise the real read-to-check path with stubbed ZFS, including a nested
   tree with an empty parent. Repeated low-root passes with a permissive child
   must leave refquota and queue unchanged, with zero sets and no skip log.
   Restore headroom next pass and expect one set, updated snapshot and one
   event. Prove the reverse constraint with a tight child and ample root.
2. Cover the exact floor and just below it, a root-only pool without an
   extra query, and siblings with room for just one increase. Check one root
   lookup and one debit per success. Keep failed-set coverage.
3. A missing current sample after a good one and a failed nested root read
   both prevent expansion. Confirm an independent root still progresses.
4. Both runtime paths are unmapped and would fail `tools/select_ci_tests.rb`.
   Add a precise rule in `tests/ci-selection.yml` for `expansion` and
   `supervisor`. Assert each path's actual backend IDs and no unknown paths
   in `tests/ci-selection-test.rb`. The current IDs are
   `tasks/dataset-expansion-enforce-and-resolve`, `vps/expand-and-shrink-dataset`
   and `supervisor/runtime-ingestion`. These cover manual operations, tasks
   and event consumers. Component specs prove the automatic decision.

## Verification and rollout

Quick checks in `nix develop .#libnodectld` include
`bundle exec rspec spec/nodectld/{dataset_expander,storage_status,pool_status}_spec.rb`
and `bundle exec rubocop` on touched Ruby files. From the root use
`nix shell --inputs-from . nixpkgs#ruby_3_4 -c ruby` for
`tests/ci-selection-test.rb`, `tests/ci-qualification-test.rb` and
`tools/select_ci_tests.rb --check-inventory`. Verify the exact selected tags
with `./test-runner.sh ls --filter`, check the diff and run required hooks.
Follow the node gem input checks in `docs/agent-instructions/testing.md`,
including source isolation evaluation and dry run before realization.

Return files, base/head, whole series and migration inventory, checks and
gaps to the lead. After independent review use the documented prepared
isolation build and `admin/nodectld-minimal-watchdog` check, full libnodectld
specs and selected branch CI. Reuse matching CI coverage. Policy-file edits
also select core, mock and wire cases. No new VM fixture or live pool test.

Roll out updated nodectld with its libnodectld dependency per node. Older
daemons keep the old decision until restarted. Existing configuration, RPC,
events, database, API declarations, clients, templates, UI and KB fixtures
stay compatible. No schema, pin or coordinated upgrade is needed. Normal
software rollback restores the old check. It cannot undo completed quota
changes. Later scans remeasure from ZFS, including after restart. Concurrent
writes can still change physical availability after a sample.
