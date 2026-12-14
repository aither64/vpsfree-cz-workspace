# Final independent review: retained-image private cold backup

Reviewer0 reported no Blocking, Important or Advisory findings in the completed
copy-only candidate. Code accepted for scoped private backup, subject to fresh
admission and lead release; no execution is authorized by review.

Verified reviewer0 thread `01a2178b-ad92-7421-94c0-062258b3674b`, current session
and workspace, ready/review-purpose `gpt-6.1-sol` / xhigh / read_only settings,
capacity and independence. No override, fallback, substantive authorship or nested
reviewer. All four lanes covered high-risk retained-state/recovery context.
Current mandatory references, operations/documentation/storage guidance, provider
lock implementation and retained-owner evidence were read or reused in full.

Exact artifacts under `cold-backup-20261211-retained17/`:

| Artifact | SHA-256 |
| --- | --- |
| preparation.json | 4df99f5302927762f75cdf5e7a358d0142628bde6080acfff78c4e0b1192f563 |
| copy-once.sh (11134 bytes, 144 lines) | ae5e4fb5db83d41f96ecf97bd5d8b70a4197381be7329e4ee502ead02c3323f2 |

Both hashes matched. Full script, preparation/quick evidence, missing-runner design
and whole-boundary5ea5ed75 were inspected. No script, guard, lock or copy executed.

The fixed mapping copies four expected writable images (services root, both DNS
roots, node1 tank) and six opaque metadata files. Node1-root is not expected.
Frozen plan, absent snapshot, nonsymlink/owned parents, original result, absent
recorded runner/21known owners, exact owned socket-prefix/inventory, free space,
and all ten source fingerprints/opaque metadata hashes are checked before private
0700 destination creation. Disk content is not interpreted.

Existing private provider lock device/inode/UID/mode is checked, FD9 opened without
truncation, descriptor/path identity compared and exclusive nonblocking flock
acquired (conflict75), matching installed mmf runtime.sh:786–860. EXIT closes the
shell descriptor without explicitly unlocking the shared open-file description;
cp/cmp/sync children inherit FD9. An interrupted parent therefore requires child
and effect reconciliation before considering the window free. Lock excludes
cooperative provider writers; fresh known-owner/socket checks and no-active/queued
writer window remain essential. No global race-freedom claim.

Ordinary pinned cp uses reflink=auto, sparse=always, timestamps, no preserved mode/
ownership and no overwrite. Full silent cmp proves destination content and length.
Destination regular-file/UID/private400-or600 checks, source recheck, preparation
manifest, metadata inventory and sync/completion receipt follow. Source contents,
paths and original links are untouched; ordinary read-atime effects are disclosed.
mtime/ctime/inode/size guards remain meaningful. Error returns nonzero and preserves
partial files, with no retry/deletion/rename-resumption/restore engine. Completion
requires joined successful command plus matching evidence, not a directory or
isolated completion file.

The 36.8125GiB logical-image plus1GiB space threshold avoids assuming sparse/CoW
savings. Copy and comparison may be long; historical available space and unmeasured
throughput do not establish later availability or a timeout. No redundant image
hash pass, benchmark, scanner or backup framework is required.

Private directories, umask077 and400/600 files protect potentially sensitive images
and configuration. Hashes remain opaque; no credential/account/DB/disk-content
values are parsed or emitted. cp/stat errors expose fixed owned paths only, cmp is
silent, final output is safe snapshot/status reference. Original certificates,
SSH state, roots and metadata remain in place. Snapshot is byte preservation,
not clean-filesystem/database proof, tested restore or standalone disaster recovery.
No boot, reseed/password/MFA/resource reconciliation, auth write, rollback or
restore is released. Those effects remain a later decision.

Ignored one-off operation has no intended project commit, migration/pin/history
stream or product-interface change. Existing design/state/private records own
rationale and execution; no product-documentation update needed. Retain backup
through fixture/recovery decision and restore/verification consumers. Cleanup
requires later ownership/quiescence assessment; copy completion grants no lifecycle
permission. Prior source/rollback reviews are unchanged.

Lead retains cooperative exclusion, fresh admission, execution/monitoring and
effect reconciliation. Any mismatch or partial/uncertain result stops for owner
disposition. Review remained read-only; no operation, secret/disk-content read,
source/doc/resource/lifecycle write or production/default integration.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-oauth-dark-theme/
