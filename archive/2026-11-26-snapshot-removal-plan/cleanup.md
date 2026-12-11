# Exact obsolete test-state cleanup — 28 November 2026

Complete, ready for lead acceptance. Implementer4 executed the user's explicit
cleanup request for exactly five session-owned candidates and one ordinary Nix
collection. Storage and KB acceptance remain unchanged. No test was launched.
No source/Git, profile generation, coordinator expiration, service/cluster/session
lifecycle action or foreign-resource mutation was performed.

## Removed state and roots

| Exact candidate | Allocated bytes before | Apparent bytes before | Result |
| --- | ---: | ---: | --- |
| `/tmp/e-sr-d5-wh9h3bt9/` | 7,217,315,840 | 48,375,042,401 | removed |
| `/tmp/e-sr-6d-do1oudbs/` | 1,368,064 | 1,292,303 | removed |
| `/tmp/vpa-b-bvpymx63/` | 901,120 | 837,807 | removed |
| `/tmp/vpa-b-_1v3vv7y/` | 933,888 | 869,480 | removed |
| `/tmp/os-test-runner/os-test-storage__dataset-snapshot-removal-fa774f5a/` | 2,613,248 | 2,556,584 | removed |

Total inventory: **7,223,132,160 allocated bytes
(6.727 GiB)** and
48,380,598,575 apparent bytes. The interrupted d5 run
held three sparse writable guest images; the other candidates held no guest images.
Only these five directories and their five `config.json` root links were removed.
The shared `/tmp/os-test-runner` parent inode and all its other entries were preserved.
Nix subsequently pruned the five dangling auto-root registrations; none remains.

B confirmed the two old browser runs were terminal failures with resources
returned, no recovery/data/root dependency, and future checks must use a fresh state
directory. Their distinct 830/fb failure evidence is retained. The first failed E
run and interrupted d5 result remain distinct from the successful exact6dd run.
The completed all-five-example real-storage pass removes the recovery need for
these obsolete guest disks; no failed/interrupted state was relabeled successful.

## Audit and evidence preservation

Canonical paths, non-symlink ancestors, device/inode, uid and prior own run receipts
matched. Fresh process cmdline/cwd/exe/root/FD/maps/mount-reference checks, native
locks and active Unix socket checks found no candidate reference. All five native
lock files were acquired nonblocking and held through removal; a final immediate
reference check was clear. No `.keep`, hold or recovery marker existed.
Some privileged `/proc` entries could not be read and sudo was unavailable;
counts are preserved, not treated as proof of global inactivity. Unreadable same-uid
entries were nonnative helpers or zombies with no candidate mention, and all known
owned native runner/guest effects had authoritative terminal/interruption accounting.
No uncertainty about an owned active process was found or erased.

Copied five exact config JSON **bytes as regular files**, with target/root/hash
receipts. No new root symlink was created. Existing source/input/locked graph/store
metadata/script/native terminal/accounting receipts remain outside deleted targets;
all 47 preserved evidence files were hash-verified after GC. Complete config
closure inventory and its hashes are retained as metadata, without rooting it.

The requested [830 first-failure excerpt](B-browser-830-first-failure.log) is
16,110 bytes, SHA256
`871328df913c17cf612b242c131138e3ffbd1873f44697509aa1de8e09bcd03b`.
It begins at Playwright's `Running 4 tests` and ends after the bounded failure
summary/artifact-path context; fixture JSON/credentials were excluded. Guest PNGs
and traces were already lost in those old native teardowns; none is claimed retained.
Five compact native excerpts total 9,373 bytes. No VM disk/image was copied.

Ignored raw receipts live in `cleanup-2026-11-28/`, including candidate/root/image
inventory, preservation hashes, reference audit, root targets/referrers, regular
config copies, dry-run path list, GC path log, removal and final receipts, and four
filesystem samples. [Evidence manifest](cleanup-2026-11-28/evidence-manifest.json)
SHA256 `214222f3205703f14110d11a123293aa05a99635044e3502e1c8e071c8046167`. The destination was verified Git-ignored and untracked.

## Store inventory versus actual collection

The five root configurations referenced 2,193 unique closure paths with
37,376,453,232 NAR bytes. This is a closure inventory, not a space-reclaimed claim.
Their five services image files had **19,619,643,392 allocated bytes
(18.272 GiB)**. Including ten squashfs image files, all 15 image files had
**23,720,382,464 allocated bytes (22.091 GiB)**. References/roots were inventoried
before unlinking.

Fresh dry run `nix-store --gc --print-dead` ran once, native72982 exit0,
20:58:49–21:05:10 CET. It listed 1,751 unreferenced store paths, including all five
config outputs and all 15 image paths; no target image was retained by another root
at that snapshot.

One actual `nix-store --gc` ran in the ordinary daemon store, native56764 exit0,
21:05:36–21:18:19 CET. Nix's native summary is:

```text
86 store paths deleted, 55.4 MiB freed
```

This is the native rounded MiB report; exact unrounded freed bytes are not exposed
by that output. [Exact 86 deleted paths](cleanup-2026-11-28/gc-deleted-paths.txt) and
[full GC output](cleanup-2026-11-28/gc.log) are preserved; GC log SHA256
`516d964b012ae043265db3104977080c4881eb0aa8ca85a1ff98b754a999f754`. All five config outputs and all 15 image store paths are now
absent, and none was in this command's 86 deleted paths: another serialized ordinary
collector reclaimed those targets. No direct store deletion, ignore-liveness option,
profile-generation deletion or root override was used. No target image remains
rooted elsewhere.

The initial lock-wait was real, but an intermediate owner attribution was corrected:
our saved wrapper PID binds client/daemon worker2937551/2937595, not the separately
observed2994424/2994456. Later runnable/+CPU holder evidence was our progress after
lock acquisition; the old waiting log line alone did not prove continued blocking.
No duplicate collector was launched by E, and no process was killed or overridden.
Our wrapper/client/worker are now absent; all audit/input/helper cells, dry run and
actual collection have joined with exit0. No watcher or pending native handle remains.

## Filesystem measurements and limits

`/tmp` and `/nix/store` are on the **same filesystem**, so these deltas must not be
summed. Available-byte observations were:

| Sample | `/tmp` available bytes | `/nix/store` available bytes |
| --- | ---: | ---: |
| Before cleanup | 38,738,522,112 | 38,738,522,112 |
| After exact directory removal | 63,654,367,232 | 63,654,367,232 |
| Before actual GC | 79,426,056,192 | 79,426,056,192 |
| After GC | 180,127,895,552 | 180,127,907,840 |

Overall observed available-space increase was 141,389,373,440
bytes (131.679 GiB) at `/tmp`, and
141,389,385,728 bytes at `/nix/store`.
Concurrent ordinary collection and other filesystem activity contributed. These
shared-filesystem deltas are not attributable solely to this package or its GC.
Report the removed-directory allocation, target-image allocation, Nix's own 55.4 MiB
summary and observed df changes separately; no additive total is claimed.

All five scoped directories, five config outputs, 15 images and five auto roots are
absent; compact evidence remains. No preserved/blocked candidate or known owned
operation remains. Capacity is available for reassignment after lead acceptance;
B retains browser test ownership and requires separate fresh admission/release.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/
