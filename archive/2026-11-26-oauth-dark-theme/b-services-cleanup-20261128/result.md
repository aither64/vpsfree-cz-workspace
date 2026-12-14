# Completed services-up disposal — 2026-11-28

User-authorized scope; lead accepted the terminal result. Operation15582 exited0.
Both native runs were terminal: accepted34/34 pass and socket-path setup failure.
No recovery/debug continuation remained; original provider/DB/auth/key/TLS resources
were separate. Exact ownership, free native locks, accessible UID1000 open-file/cwd
references, system-visible command/mount checks and absence of holds supported disposal.
Unrelated privileged/non-dumpable metadata was inaccessible; no implicated reference
was found. This is a bounded native ownership proof, not a host-wide guarantee.

Removed only these trees and their config.json root links:

- /tmp/b-e046-services-796b9cc1/os-test-services-up-3cba672b/
- /home/aither/workspace/ai/vpsfree.cz/work/2026-11-26-oauth-dark-theme/b-correction-e046-normal-services-state/os-test-services-up-3cba672b/

The two links targeted /nix/store/bg3xrf2p28wa99z0hn2rp9x6ah9a9jnb-os-test-vpsadmin-services-up.json.
Compact regular config/result copies, log summaries/hashes and original terminal/failure
receipts were saved here first. Disks were not copied. Prior failed preparations and
the unrelated default two-log overwrite limitation remain in owner evidence.

The exact-path disposal used dispose.py: unlink only the two config links, then
shutil.rmtree only the two allowlisted trees, with runner locks and the existing
/run/lock/nix-store-cleanup.lock held. Ordinary `nix-store --gc` ran once; no
profile pruning, delete-old, service/session action or manual store removal occurred.

| Measurement | Bytes/result |
| --- | ---: |
| Removed disk allocated bytes | 10,848,649,216 |
| Removed trees including metadata | 10,849,439,744 |
| Available before disposal | 92,707,659,776 |
| Available after disposal / before GC | 103,557,087,232 |
| Available after GC | 189,995,106,304 |
| Native GC | 1,053 store paths; 29.8 GiB freed; exit0 |

GC took742.619s including its global-lock wait, after an earlier shared-lock wait.
Its byte amount is human-rounded; the larger86,438,019,072B free-space gain during
GC includes concurrent host reclamation and is not attributed entirely to this task.
Own GC log confirms deletion of the released JSON and shared rxlcf9 test image.
Profile/generation target maps were identical. Nine other source-root entries expired
concurrently (eight external test roots, one runtime root); native dangling auto-link
pruning is recorded separately from our two deliberate source-link removals.
All owned cells/processes are terminal. All other session resources remain open.
