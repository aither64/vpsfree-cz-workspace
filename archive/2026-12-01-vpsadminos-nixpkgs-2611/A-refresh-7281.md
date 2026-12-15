# Package A: bounded current-default refresh

**Scoped baseline PASS; continuation stopped on a further staging-ref movement.**
The original watcher session 91253 joined. Packet status remains FAILED1 after
706,974 ms: baseline guest evaluator exited 0 in 706,468 ms, but its stderr
triggered the acquisition guard before JSON comparison. No later evaluator or
comparison ran in that packet. Saved stdout was subsequently compared in memory
with the unchanged original baseline comparator: all six public assertions,
truthful 26.05/1a679, 26.11/4d32, unstable/a349 routes, complete own lock graphs
and unequal historical stable/numbered aliases PASS. The baseline was not rerun.

The sole 158-byte stderr line is:

```text
unpacking 'github:NixOS/nixpkgs/a349d4b3ce421fa2a68b233bf13609665ebf0884?narHash=sha256-CiN1yJeCXmymj87irCF6TEvUCqZU7dRwN0C91bQ5t/Y%3D' into the Git cache...
```

This records limited source-cache materialization of the exact intended input;
its transport origin is unproved. It is not a kernel, livepatch, VM or image
build. Lead explicitly accepted that already-observed effect for this guest-pin
verification, without requiring transport investigation. The original refusal
is retained and the acquisition/build guard is not relaxed; no further
acquisition is authorized.

During held-state verification, the original staging guard failed:
`refs/remotes/origin/staging` is now
`77862890714042bca134cc626385ac3b278d8d29`, direct child of expected 7281,
subject `os: update packaged gem dependencies`. Its bounded read-only diff has
sixteen Gemfile.lock/gemset files, +36/-36. No fetch, remote query or mutation
was performed by this consumption. No compatibility or effective identity
conclusion follows from that movement. The released final-movement stopping
rule applies; no continuation, new head, replay, watcher or evaluator was
prepared/launched. Lead was notified promptly; material disposition is pending.

Candidate remains exact clean attached f9/tree5455, index bcedf892, local feature
f9, remote feature tracking21f and backup21f. All 83 frozen input/core hashes,
the other five ref guards, both checkout heads/trees/indices and three root-link
targets matched. Published evidence and all old guard records remain historical
and unmodified. Later candidate/native/final-guest evaluations, all remaining
comparisons, affected review, publication and CI are unrun.

| Terminal/saved evidence in refresh-7281-1 | Bytes | SHA256 |
| --- | ---: | --- |
| refresh.run.launch.json | 673 | `f3b8dec0d05792f06b104ee38b2539214951cce9b0ee330bfe41c21a4011ff2f` |
| refresh.run.baseline-guests.stdout | 24716 | `104d6feb34c3c0fc2096f15e950b0bf74a51ea81fa854ed48af73ca13f4039ed` |
| refresh.run.baseline-guests.stderr | 158 | `5328e7f144cbce28548e378c083ea5ab57ac0b72d20231b5b96410edd22e1dd6` |
| refresh.run.status.json | 2211 | `d8ab78456572bb5cc7849aaa775abbb1b2c01a0fcf1eb55da3bbca9598183171` |
| baseline.consumption.json | 39048 | `af0fc608fe0289085537b244fdb428c26550ebf621dad7c43bcfb2d7f5959f5f` |

Saved canonical baseline SHA256
`214ed009cdf5b23a258d28e7f1ffcd2fae185049da13b3c9df03b924f6d6d1ac`;
baseline comparison SHA256
`1ca34b68169b95740f0f200bbac377c0e7731520f22ad3e15b948b8874c2ea3c`;
`further-movement.json` SHA256
`d5fee1bd686a10a8668180f83669f77e8d263dbb754e87323717f699f9e8b7ac`.
If a later disposition permits continuation, budget the final-guest evaluation
from the observed near-twelve-minute baseline duration, not the original
five-minute estimate. No new operation is authorized by this note.

## Historical sealed packet and source checkpoint

**Source/history/static PASS; fresh metadata packet sealed and unlaunched.**
Architect brief SHA256
`b2132488f137a5d08e337dd8bc1d49f3888c3ea243e15ea6ceb0a9bf9ef95c8d`
and lead release authorize this single current-default response. No evaluator,
realization, runtime, CI, feature publication, default integration, deployment
or CONFIG work has run for this candidate. Lead owns the watcher launch, affected
review and feature-publication/current-head-CI release.

## Held source and replay

Registered `vpsadminos-final` worktree is clean and attached to
`2026-12-01-vpsadminos-nixpkgs-2611-final` at
`f9d484903d764a33ea85d38a4f95a520e3e93d7c`, tree
`5455b218ccaa427aae9eea97c9c2dd66c9f30082`, on exact staging
`7281c006da111b56bc9b0c7e94d305c67a771366`. This is the independently computed
expected merge tree. Published feature and local remote-tracking ref remain
`21f109682cca2df8faadd1742669fae8be914bf8`; no remote write occurred.
The single canonical SSH read before replay matched exact 7281/21f.
Recovery ref
`backup/2026-12-12-vpsadminos-2611-before-7281-implementer0` protects exact 21f.
Earlier 39f/d7/21f backups and all three retained roots remain unchanged.

All twelve owners replayed in order with normal declared-environment hooks.
Every resulting tree equals its independently computed prefix merge tree;
messages, authors, committers and both dates are exact. No owner/version change,
repair commit, source conflict or replay retry occurred. Relative to 21f, only
these root `nixpkgsUnstable.locked` fields change:

| Field | Before | After |
| --- | --- | --- |
| rev | `f13cc2263db2091fb4650f8029eb334455cbde33` | `a349d4b3ce421fa2a68b233bf13609665ebf0884` |
| lastModified | 1796541329 | 1796840808 |
| narHash | `sha256-MUOpxIfAgUwK21CCfOOVW5fUuVQZp0NF0aIqd5iCPYA=` | `sha256-CiN1yJeCXmymj87irCF6TEvUCqZU7dRwN0C91bQ5t/Y=` |

Host remains 3fdd, stable guest 4d32, retained source 39f and retained nested
unstable c555. Every other node/edge/follow/original record and all non-lock
bytes/modes equal 21f. Whole-lock SHA256 is
`560e0b52c61aa908313280d23844708cb3a55d295a1cf52e2353521c6304ff08`;
logical-index SHA256
`bcedf892c5c1419c564061dc0bccb5375c98f98f4835125317093b16ccd17385`.

| Owner | Replayed commit |
| --- | --- |
| H | `c6aedf21f4f0056dd241c7ce38f75f86b63747b2` |
| G | `129f16f0967095f40a0c1e320afd1de806cffeaf` |
| K v13 | `cad46c448922f02c1449819249af0f7e9efa8c14` |
| V | `cfd144f4de063eb022b406b70c11d6826becb831` |
| Gems | `c21703846435a7b48e782592f626baab4773c1da` |
| Docs A | `3727bbe17d9b794187fd28ab36099666e0bf084d` |
| JSON | `720d27b92d5b598b1718ce2ff7a047bfff9cf780` |
| Docs B | `fc9d6b08504e527c0dcfc60ec29ced7be3608221` |
| Perf | `8b9ae176e103643baac96fd8a470152f4b6a315d` |
| Context | `de0b00bca0248737c01e7d68fa012257b429d884` |
| Compatibility | `af4e5fa7c98e6e4a846cd53883bb39909cec6172` |
| Tracing | `f9d484903d764a33ea85d38a4f95a520e3e93d7c` |

The final wrapper initially stopped at an overstrict default-context patch-ID
assertion: K's diff context includes the inherited unstable lastModified change.
Range-diff accounts for that exact context line, and all twelve zero-context
owner patch IDs match. Every per-prefix merge tree and final three-field proof
also match; no product semantic exception is granted. The failed wrapper was
before local-ref attachment, survived both restart checkpoints and was not a
failed hook/replay. Its evidence is preserved in `patch-equivalence.json`.
Premature report 73d39fac had uncertain delivery and was explicitly corrected
by report 13a13b80. Resume reused all twelve commits without repeating them.

Fresh static inventory: twelve commits, 166 unique final/owner paths, 157 present
and nine deleted, **NO MIGRATIONS**. All modes/blobs/content hashes and complete
diff/range are saved. The same four migration-text candidates remain guidance,
an existing activation comment and a compatibility fixture; there is no new
migration, schema or persisted-state conversion, so external-use/merge/release/
deployment migration provenance is N/A. Full diff-check remains FAILED2 for
the same 108 literal nested-patch context diagnostics; the other 164 paths pass.
Only the exact previously approved Ruby/perf patch exclusions apply; both patch
artifacts are byte-identical to 21f. All unchanged focused/selector/container/
tracing static evidence stays hash-reusable; changed unstable guests need the
fresh metadata checks below and cannot inherit f13 runtime acceptance.

## Exact frozen metadata handoff

Candidate cwd:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`.
Ignored packet directory `.gems/a-refresh-20261210/refresh-7281-1/`.
Source JSON absolute path:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/refresh-7281-1/source.json`.

```json
[
  "/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash",
  "--noprofile",
  "--norc",
  "/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/refresh-7281-1/capture.sh"
]
```

| Core file | Bytes | SHA256 |
| --- | ---: | --- |
| source.json | 746 | `ca090ae8f6885ecc5ec433f77a447ff1b7f4a681c9b381e3d0727ce8a3a4a04a` |
| matrix.spec.json | 136078 | `0fc778083d47e87fd43354e28c8d72b54fb8cf61334a89e0633b88031395181f` |
| capture.py | 13835 | `e06a327b717ce665e8101ddad6afc80b189bb676f18777b123f68315aff590a3` |
| capture.sh | 1508 | `1eeda4ceb810c9fbc9e0b963b907fc74046d81d96bf053b9c7335d483f077738` |
| compare.py | 20876 | `d7dc759dd0f93fe053591b0d35f3c6a1b88edbaaeb48278c38c2f992844ef322` |
| candidate-expression.nix | 8524 | `2a02e5e140f1b87aa2295a534c9e81958b9c7fcac7ab69497f1decec7aa95f84` |
| candidate.nix | 228 | `459d1546e7043b061113c48c9b32f026d605f7180f7ae8891b457d42dfeaf535` |
| effective-zfs.nix | 2235 | `1e555bdf8707229770a51ceca3880ba6d0a65786dcc108ebbe6eccce6d315bce` |
| static.json | 1708 | `74aa388abb227178cafd61d7233acef91df5077984858f12b93f6640713d3dcf` |
| frozen.json | 2395 | `7780e5755c309898462383a44f4d2f3ee587d06ae7b682d2f5420fe5df8c7f43` |

All ten core files are 0444. Eighty-three input hashes, six refs, candidate and
baseline index/head/tree/clean guards, three roots and resource floors match.
The new detached baseline worktree is
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-baseline-7281-final`,
exact 7281, tree `3b2f7f65b3db43402a738db19a0f6deab8f71d33`, index SHA256
`30460b9cb26c36401d7da877510065a5e675a64ce222874a27c8e89d4242535a`.
Normal worktree creation/hooks passed; old 762 baseline remains untouched.
No `refresh.run.*` channel exists and no owned evaluator/child is active.

One finite twenty-minute opportunity, expected about eleven minutes: baseline
six guests (~5m), final ten-graph/nine-row livepatch matrix (~1m), retained113/48
native tuples (~10s), final six guests (~5m), then strict in-memory comparisons.
Reserve five seconds for timeout interruption/join. Floors are 16 GiB available
memory/5 GiB free disk; static sample 83,245,371,392 memory bytes and
102,339,985,408 free bytes. Normal declared environment once, ordinary daemon,
offline/noIFD, jobs zero, builders/substituters empty, substitution/fallback
false and no lock update/write. Exact stage argv is frozen in the spec.

The livepatch expression is byte-identical to the accepted expression, with
only source revision guards moved in its wrapper. Complete graph/row helpers
remain unchanged. The guest comparator changes only the literal expected
unstable revision f13→a349 and the mechanically replayed G commit guard; no
field, node, edge, follow, identity or interface is omitted or normalized.
The prior d7 full product matrix is bound to the reviewed tracing-only d7→21f
delta and accepted 21f main/runtime evidence; no invented 21f full matrix is
claimed. Exact 21f six-guest JSON and tarball derivations were extracted from
the retained successful main-CI job log and are frozen as the guest comparator.

Acceptance includes every existing current/retained effective identity, both
native frozen ZFS tuples/providers, raw patch authority, complete113.7 producer/
module fields and zero a349 leakage into product graphs. Baseline guest routes
are truthful 26.05/1a679, 26.11/4d32 and unstable/a349 with unequal aliases;
final stable and 26.11 equal on 4d32, unstable on a349. Complete own lock graphs
and explicit reviewed G20/H-K transition must match. Every old21f→f9 embedded
source revision, copied unstable tuple and source-dependent tarball move is
recorded individually; all otherwise unchanged guest fields must be exact.

Expected fresh prefix `refresh.run.` includes launch.json; four stages'
stdout/stderr/canonical.json; baseline-guest, catalog-oracle, identity,
effective-zfs, final-guest, guest-transition and source-edge comparison JSON;
and terminal status.json. Stop on first source/ref/hash/interface/pin/identity/
graph/resource drift, missing input, acquisition/build/IFD/realization request
or timeout. Do not retry or chase another staging movement. No kernel/livepatch/
system/image realization, validity/layout/import check, runtime, CI, CONFIG or
publication action is part of the packet.

## Evidence and next dependency

`replay.terminal.json` is 13,477 bytes, SHA256
`a43789447c3d8438dad17421278d7b30563cc1901c27d5cb2c391f94daafd10e`.
Fresh `inventory.json` SHA256
`9322f26c078eac15f2ee8fe7b82e07e9ee28eb49f6ff7a83502f0e1ab09f0284`.
Head delta SHA256
`73d23bad4e130b85260fce9c256ab3286d58966314328b4145c49e0f9c171654`;
range-diff SHA256
`47058e3102f5053000f4b17fe8a4037500b0b32c7dc8de5a2187cd1bfc376d75`.
Per-owner patch/message/result/normal-hook channels and full path/mode/blob/
content/diff/migration evidence are in the same directory.

After terminal metadata PASS is consumed, prepare a compact bounded final-review
packet for the same independent reviewer, covering generated lock roles, guest
transition, per-kernel isolation, complete-series equivalence, consolidated
update streams and NO MIGRATIONS. Prior source/runtime review stays attributed
to exact21f/d7 and applies only under successful effective-identity proof.
No f13 unstable guest runtime passes qualify a349. OlderBoot remains unobserved;
historical NAR/FOD/source-availability and consumed source2 limits, retained roots
and all failed receipts remain preserved. Lead owns review and feature-only
publication/current-head main CI; no default/deployment/CONFIG authority follows.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/>
