# Independent final review: original committed ranges

Reviewer0 report received in this conversation, assignment
`b555aaaa6666bbbb7777cccc8888dddd`. Retained model gpt-6.1-sol, xhigh,
read-only review purpose; no overrides/fallback/nested reviewers. High risk;
general, architecture/repetition, scope/proportionality and risk/compatibility
lanes applied. This record preserves the supplied findings and conclusions;
later remediations are recorded separately and do not rewrite this review.

Reviewed full ranges:

- OS `ff3450aad138e00d3be0e8a6b875b396d54d9e66..350dd914fc50e71d984289f44f22aae1fb822509`:
  policy `5084058d74f3971ffa921f3d71b62ce6f4254b22`, regression
  `350dd914fc50e71d984289f44f22aae1fb822509`.
- vpsAdmin `99207a8dcd92f5907c52dbc99af52b30aa7ecac1..2bb1da20647b52f7084abe86eca8e1b5c5fb33a0`:
  single policy commit `2bb1da20647b52f7084abe86eca8e1b5c5fb33a0`.

## Findings and disposition

1. **Blocking: atime dirties the regression's incremental destinations.**
   General/risk lanes, OS `tests/suite/zfs/send-recv.nix:58`, receives at 84/90,
   verification/reopen at 85-93 and Python reads at 78/86. Pools retain default
   atime=on; live-head reads update access metadata, export/sync persists changes,
   later non-forced incremental receives reject modified destination heads.
   Pinned ZFS property/source/receive checks confirm this. Set inherited atime=off
   on dedicated test pools/datasets, retaining non-forced receives and every exact
   live/snapshot byte assertion. Separate from unmeasured runtime shape calibration.
   Lead accepted and assigned implementer2.

2. **Blocking: five selected vpsAdmin VM checks cannot establish payload preservation.**
   General/risk lanes, existing tests at 2bb1da206. Local backup at
   `tests/suite/storage/backup-full-incremental.nix:247`, remote backup at
   `backup-full-incremental-remote.nix:57`, rollback at
   `rollback-from-remote-backup.nix:48`, full download at
   `snapshot-download-full-stream.nix:84` and incremental download at
   `snapshot-download-incremental-stream.nix:106`. Metadata, handles, snapshot
   existence, endpoint headers/GUIDs or nonempty stored checksums do not verify
   received/restored contents. Used helpers supply no hidden payload assertions.
   This is a verification gap in the delivery batch, not a new assertion regression.
   Add minimal known versioned contents/checksums and compare destination/restored
   bytes; receive full/base+incremental downloads. Reuse helpers, no new framework.
   Lead independently found the gap and assigned implementer1.

3. **Important: rejected secret policy can silently enable compression after false opt-out.**
   General/risk lanes, vpsAdmin `libnodectld/lib/nodectld/config.rb:442-445`,
   load publishes defaults at 314-325 before validating secret overrides, reload
   at 383-388 ignores failed load and calls callbacks. In-memory declared-Ruby
   reproduction with stubbed File.read/Dir.glob: `before=false; load_result=false;
   after=true`, validation warning as expected. No disk/live daemon touched.
   Preserve previous effective config on rejected load, test invalid secret
   reload retaining false, avoid general config redesign. Accepted/assigned owner.

Original heads are not ready for integration tests or branch readiness until
these findings are resolved. This report does not assess later changes.

## Scope, architecture and behavior conclusions

Reviewer found scope proportional: OS 15 files +539/-9, vpsAdmin 9 files +197/-11;
growth chiefly focused specs and requested regression. No settings framework,
arbitrary flags, provider abstraction, API/transaction/pin subsystem. Available
timestamps do not establish a reliable active-work duration or separate time finding.

Each daemon owns policy at its existing boundary. Six OS producers covered;
send_config exports metadata only. vpsAdmin Send/LocalSend use wrapper and
DownloadSnapshot owns direct commands. Booleans captured once, false preserved
in normal load/patch (finding 3 is exception). Existing -p/-L/-i/-I, no-L
export/downloads, gzip/auto, receives and strict logs preserved. Shared libosctl
defaults/APIs unchanged; actual locked OS e9d55bada43c888ae91139d549d156a0831817de
contract inspected including compressed estimates/emission. No pin bump needed.
Standalone image explicit false, converter options and znapzend unaffected.
No additional architecture/repetition or scope finding.

## Regression assessment and runtime limits

Eight unskipped matrix cases correctly declare four ashift pairs, compression
on/off, full and incremental A/source -> B/first -> B/second, holding -L fixed.
Independent expected buffers/oracles outside test pools, exact paths/sizes/SHA256/
cmp for live/retained s0/s1; reopen between hops/after second hop; scrub supplemental.
Critical 9->12->12 binds ordinary L0 LZ4 source psize<lsize=4096 and first receiver
psize=lsize=4096 at same file/offset, absence fails; second metadata checked.
Parser compared with pinned printer; fix 376027331 independently confirmed ancestor
of pinned stable ZFS 481845f. After atime fix, actual ashifts/zdb/shape/cold integrity
still require guest proof; static/synthetic checks cannot certify them. Corrected
application VM batch and real receiver/pool support required before rollout.
No fleet-wide, encrypted/raw, other algorithm or token-resume coverage implied.

## Whole-history and migrations

Reviewer inspected complete series/final diffs above. Commits have coherent
logical purposes; policy specs/docs support behavior, independently useful raw
regression separate. **No obsolete/superseded branch approaches, transitional
compatibility paths, fixup history, migrations or repeated dependency/channel/
generated update streams in these original ranges. No migrations.** No schema,
persisted-format or input pins changed; packet says no release/deployment/external
consumption. Fold unpublished narrow repairs into their owner and preserve old/new
review provenance. Original conclusion applies only to exact reviewed ranges.

## Documentation placement/preservation

No documentation finding. OS existing container send/receive and export/import
reference/how-to reachable through MkDocs and README; vpsAdmin storage README and
download reference reachable through docs/README and root README. Examples match
freeform settings serialization/loaders; CLI string limitation, receiver features,
future-stream behavior and existing artifact/data limits accurate. Existing
protocol restrictions, instructions, recovery-related text/anchors preserved;
no upgrade/warning retired or moved. README stays entry point. Lasting semantics
owning projects; temporary revisions/checks/rollout gates session evidence.
No product prose claims deployment or VM success.

## Review evidence and next action

Exact trusted session binding verified with environment markers absent. Live
roster revision 42 identifies reviewer0 thread
`01a2199d-b509-76d0-9b75-da59e8c817ca`, saved Sol/xhigh/read_only review.
Read all selected lane references, packet/briefs/evidence/procedures, full diffs,
messages, adjacent consumers and docs/tests. Checked passing quick logs and hooks,
independently ran exact-range diff checks/Python AST and in-memory config repro.
No long tests, source edits, Git mutation, deployment or lifecycle actions.

Next: owned corrections/meaningful assertions, committed quick checks, direct
remediation acceptance plus affected review for new test behavior, then monitored
VM checks. Integration still needs separate user approval.
