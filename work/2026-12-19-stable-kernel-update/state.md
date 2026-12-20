---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.123

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-19-stable-kernel-update/

## Current gate

On December 20 at 08:46 UTC the user supplied the verified canonical archive
already in the shared Nix store:
`/nix/store/0b47jkyg0y8cvk1d45j99glx7qdvla6g-3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df.tar.gz`.
Lead confirmed it is a regular 247066523-byte file, registered in Nix as a
fixed-output object, with independently matching flat SHA-256
`sha256-L2QtUa+UTFAjVgPHKfh/b/C88Xz8oONxFDcAOVGAzN4=`. No new download is
needed. A bounded streaming comparison also matched all 86,687 files, 62
symlinks, 5,764 directories and executable modes to Linux tree
`bd6c7c3ec76536a5db33d3a468ceffec81b04846`; the archive PAX commit matches.
Implementer0 resumed the OS pin package and must confirm actual package-source
realization before review or qualification. Fresh SSH reported `staging` at
`47ca0a9d3129705f86b268d3abed86e5f1d6b65a`, a one-commit fast-forward that only
changes `flake.lock`. Lead approved advancing the clean OS topic and binding
the new entry to refreshed root nixpkgs `278fc0985ac9e8660f513971a9192699f0b63dd1`
(NAR `sha256-UgwRsfGoNoMjKFOyAY/xWPsF2XcxUUAt54h///W4ceU=`). Recheck effective
patch inputs and quick gates on that base before review. Previous GitHub 429s and the canonical archive
contract are recorded in [OS evidence](os-review.md); no fallback source or
recipe change was used.

Runtime monitor shell rejects the native caller binding;
if no native `monitor_operation` is exposed, use single active-lead exact-attempt
observation for CI, with no duplicate watcher or assumed idle delivery.

At 09:08 UTC December 20, lead pushed and confirmed the reviewed OS head on
the dated preparation branch only. Qualification is running in GitHub Actions
on `vpsfreecz/vpsadminos`, head `07623ab1cf40f75aac80a815ccce15a31774a5e0`:

| Workflow | Workflow ID | Run ID | Attempt | Evidence target |
| --- | --- | --- | --- | --- |
| CI (push) | 162100852 | 50605701443 | 1 | Failed: job 156150403563 at `Build toplevel closure`; cache copy and test job 156158058537 skipped |
| Build all kernel versions | 166670010 | 50605701382 | 1 | Failed: built-in job 156150528225 at `Build selected kernel/revision/ZFS closure` (09:15 UTC); external job 156150528194 cancelled |
| Livepatch qualification | 418457006 | 50605701394 | 1 | Discovery completed; no livepatch job selected, not boot evidence |

At 09:18 UTC, implementer0 accepted read-only diagnosis of the failed kernel
job. The authenticated attempt-1 log records its first causal error at
09:15:27 UTC: HTTP 429 in the exact fixed-output Linux archive derivation
(`xmk4aink…`, expected `0b47jkyg…`), then the built-in closure loses that
dependency. No observed archive hash mismatch, patch failure, or compilation
failure. External mode was cancelled before runner/steps. Authenticated
attempt-1 job log retained by implementer0 in
`/tmp/stable-6.12.123-ci-50605701382-attempt1.HuBd0m/` (raw SHA-256
`b886daf36aa42fe94a38094dbe746fbef72880a8763d9dbfd87bfff11203d3fa`).
The exact-source public cache narinfo returned 404 at 09:20:28 UTC from the
workstation; this is not a read of runner stores.

Architect decision `arch-resource-7`: standard OS CI can copy the exact archive
as a closure dependency, and both kernel modes overlap with that workflow.
At 09:25 UTC it was still in persistent activation, with build/copy pending.
No parallel local build or kernel-matrix rerun. Check exact trusted archive
availability after actual copy. If normal CI cannot provide it, require approved
cache/runner owner provisioning of the existing exact flat fixed output to
eligible runner stores (verify cold substitution with builders disabled and
flat hash), or confirmed recovery of canonical retrieval. Do not change source
URL, pin, recipe, trust config, or final ref to bypass the dependency. If CI
ends without coverage, a bounded intentional local build can add missing proof
under verification and GC-root rules, but cannot replace both normal kernel
cache profiles or trusted availability. Standard OS CI could not seed the
cache: its authenticated log shows the same exact source derivation failed
with HTTP 429 on `gh-runner1.int.vpsadminos.org` at 09:33:17 UTC; the
kernel job hit the same error on runner2 at 09:15:27 UTC. Earlier standard
checks, including ZFS package parity, passed, but the closure dependency
failed and cache copy, profile update and VM tests were skipped. Standard
attempt-1 logs retained by implementer0 at
`/tmp/stable-6.12.123-ci-50605701443-attempt1.NeZzto/` (raw SHA-256
`b1fb7cc8e2ccd5810d843dc888d89cc1c1c87ac43558860ed3df3d34971916b7`).
Fresh SSH read at 09:37 UTC: dated refs match both candidates, `staging`
still `47ca0a9d…`, final Linux version ref absent.

**External dependency:** an authorized cache/runner owner must make the
user-supplied flat fixed-output object available and confirm exact-path,
flat-hash substitution with builders disabled from an eligible cold runner
store, or canonical archive retrieval must be confirmed working for the
runners. No blind retries. Once source availability is confirmed, refresh
refs and resume only required exact-head jobs, preserving valid evidence;
check both mode-specific closures/cache profiles and the executed boot/test
evidence before final publication or integration.

At the user's request, implementer0 tried the authenticated archive API first
on December 20. The configured `gh` credential got HTTP 302 at 09:50:58 UTC;
the normal request to `codeload.github.com` timed out before response headers.
No complete payload or matching hash, so no successful token workaround.
Both known runners rejected the configured noninteractive SSH login; their
Actions service credentials remain unverified. No credentials were transferred,
no store upload occurred, and no CI was retried.

After the user specified `root`, strict SSH succeeded on both runners. The
active Actions listener runs as `github-runner` (UID 994) on each. In a clean
shell under that identity, `gh` is absent from both system and account-profile
PATHs; this does not establish whether an Actions job receives a token. No
runner-side archive request, credential transfer, or store write was made.

At 10:16 UTC both relevant Actions runs were still terminal on attempt 1.
The local Linux archive is still valid and GC-rooted. Local qualification
preflight found working KVM but a shared store/scratch filesystem at 89%
usage, above its 75% GC pressure threshold, and the previous kernel and CI
derivations are no longer in the store. A network-isolated evaluation at
10:18 UTC on the clean exact OS head stopped on the missing locked nixpkgs
input `278fc0985ac9e8660f513971a9192699f0b63dd1` (see [OS evidence](os-review.md)).
There was no external connection, lock change, build, or boot test. The local
fallback requires exact-pin recovery and a disk/headroom check before even a
cache-only boot test; it cannot replace the normal CI profiles. No runner
upload, credential change, rerun, final publication, or merge was performed.
At 12:09 UTC the user explicitly authorized copying the verified archive to
all runners and proceeding. At 12:16–12:17 UTC implementer0 registered only
the exact flat FOD on all six site-bound Actions runners using strict SSH and
normal Nix import after verifying the bytes. On each host, the `github-runner`
identity independently verified daemon registration and the pinned flat SRI
with substitutes and builders disabled. No credentials, trust, config, or
source pins changed. Runners 1–3 accept generic jobs; runners 4–6 are
livepatch-only. The org inventory API was unavailable to the current identity;
site bindings and each running listener established the six-host fleet.
Receipts: `/tmp/stable-6.12.123-runner-copy.AakPqg/runner{1..6}.txt`.
Runner 3 was at 61% disk use; the site runs pressure GC at 60% before
listener restarts. Temporary exact-object roots on generic runners are needed
through qualification; release only the session-owned roots after terminal
jobs. No permanent GC settings change.

At 12:20 UTC all three generic runners had verified temporary direct links
at `/nix/var/nix/gcroots/vpsadminos-2026-12-19-stable-kernel-update-ci-6.12.123-implementer0-AakPqg`.
Root identities are in `retain-add-runner{1..3}.txt` under the receipt directory.
The Nix query on runner 3 reported pruning one unrelated stale indirect link
whose previous CI target was absent; no existing root was deliberately changed.
Avoid root scans at cleanup; verify and remove only the three owned links.
At 12:21 UTC standard CI build and dependents (`50605701443`) and the exact
built-in-ZFS job (`50605701382`) reached attempt 2. Wait until the kernel run
is terminal, then rerun the specific 6.12.123 external-ZFS job (attempt-1 job
`156150528194`) if the built-in job succeeds; do not rerun unrelated kernels.
Use attempts and job results, not the aggregate matrix conclusion. Runtime
monitor admission requires a native caller binding unavailable here; use a
bounded lead read on a timer. The user suggested `cache.int`; since all
runner copies were already verified and CI was active, use normal CI cache
publication and verify availability rather than a duplicate direct write.
At 13:25 UTC built-in job `156208975407` passed on runner 2, including
closure build, cache copy, and mode-profile creation. At 13:31 UTC standard
CI job `156208966702` was still building the OS closure. Submitted only the
cancelled external job `156208975999`; GitHub accepted and exact-head attempt
3 shows external job `156231548746` running on runner 2. Built-in success is
retained. VM and external cache-availability evidence remain pending.
At 13:37 UTC implementer1 verified the built-in toplevel
`/nix/store/y5l4k1qjwf3w9pqifha6s0jpivs39175-vpsadminos-system-vpsadminos-26.11.git.07623ab`
and all 736 signed narinfos and NAR HEADs in its reference graph from the
configured cache. The exact Linux archive is a direct reference; its cache
availability is now established at the signed metadata/HEAD level (not a
cold substitution or fresh payload hash). Signed inventory SHA-256:
`73e7fa41c34e6e8b2ad0d25264112c446098563be881a963de6e6c393d85a400`.
Exact built-in job log SHA-256 `d1833e33a635610f85f7f463bd83bd14ee8c16a4c74582ed237e257f27cd301f`;
lines 198–218 copied 20 paths including the archive and toplevel, and lines
219–230 show the dated `-kernel-6.12.123-r1-builtin-zfs` profile update.
No separate upload to `cache.int` is needed. At 13:36 UTC external job
`156231548746` (attempt 3) passed on runner 2, including closure
`/nix/store/ks03qqbp3a1a1smn9cm1liv4c702bi5d-vpsadminos-system-vpsadminos-26.11.git.07623ab`,
cache copy and its dated `-kernel-6.12.123-r1-external-zfs` profile update.
Exact job log SHA-256 `8e5fa3984b5f8e48570dd0c13263e13fddaf2100ee8aef29a4b1bb0709587359`;
lines 189–207 show the cache copy, lines 208–217 the profile invocation.
At 13:50 UTC the configured cache served signed narinfo and matching NAR HEADs
for all 732 referenced paths, including the exact archive, external ZFS
provider and Linux module tree. Signed inventory SHA-256:
`96ae841e2337ff2b20cce43f28467cd3e7af47199a253938eb23b60903997fa8`.
Neither profile was read directly. Metadata checks are not payload reads,
cold substitutions or boot evidence. Boot qualification is still outstanding.

## Status

- [x] Scope and conditional merge approval recorded in [plan.md](plan.md).
- [x] Design and upstream/downstream provenance: see [design.md](design.md).
- [x] Source and OS candidate; quick checks ([OS evidence](os-review.md)).
- [x] Independent final review: reviewer0 (saved Sol/xhigh), high risk; general, architecture, scope, risk lanes. Exact pair below, accepted 09:07 UTC December 20. No Blocking or Important findings; no obsolete history, repeated topic dependency updates, or migrations. Advisory accepted: bind CI case/boot/provider evidence to exact run attempt; use cache-first focused fallback only for missing evidence. Local archive reuse does not prove CI fetchability.
- [ ] Product qualification and exact Linux source publication proof.
- [ ] Fast-forward vpsAdminOS `staging` and prove remote inclusion.
- Deployment: outside scope.

The original vpsAdminOS default `staging` head was
`f3f47a6fb74ac453e390240d8c70af6493448ee8`; refreshed parent is
`47ca0a9d3129705f86b268d3abed86e5f1d6b65a` (still 6.12.122 build 1). The
clean one-commit vpsAdminOS candidate is `07623ab1cf40f75aac80a815ccce15a31774a5e0`.
Previously packaged Linux was `94fd94e70368d92109f5191be0ca9c37cbf208fd`
(52 linear downstream patches). Upstream final `v6.12.123` peels to
`013075f5de70b3c9e3d12bd3fd15e18faad91552`; exact replay candidate is
`3a5b415a9f267ea289cb5b208c2f5ffe9f1ec1df`. No final downstream version ref
exists. Initial tracking commit: `2ce7005c1`.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| Design and verification brief | architect0 | Accepted | [Design](design.md) |
| Linux replay and OS catalog selection | implementer0 | 52/52 Linux patches unchanged; [correspondence](linux-review.md). Exact OS pin and quick evidence accepted; independent final review complete. | Product qualification on the exact pair |
| Verification logistics | implementer1 | Accepted; all three focused cases are selected by normal stable push CI | Prove executed cases from exact attempt logs; push CI drops successful per-test raw logs, so plan a cache-first focused `zfs/boot-modes` evidence capture if raw guest/provider provenance cannot be recovered; expand only for other uncovered proof |
| Repository registration diagnosis | implementer2 | Live serving package accepts the exact session; both worktrees adopted and confirmed at their unchanged clean heads at 21:07 UTC | Confirm claim client, then no claim until final verified integration |

Both project worktrees are under `worktrees/2026-12-19-stable-kernel-update/`
(`linux` and `vpsadminos`), each on the eponymous dated topic from the exact
respective commit above. No source was integrated or deployed. Lead retains
final Linux publication and OS integration; only the dated preparation refs
have been published. The profile helper refused native admission; the live
portal package's public CLI adopted both existing worktrees without changing
branches, heads, or Git status. No backend metadata was edited by hand. The OS
Overcommit trust setup passed in its Nix environment; hooks stay enabled.
