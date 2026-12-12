# Focused final review: job-local cache host trust

User explicitly requested the cache workflow to create a temporary known_hosts
file with the approved host key. Existing vpsadminos uploads disable host-key
checking; strict confctl uploads failed because runner-global trust was absent.
This change keeps strict checking and removes the runner configuration dependency.
Design addendum at design.md:19326; current plan/state adjacent.

Repo/worktree: vpsfreecz/confctl,
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product-independent`.
Prior published/qualified affcbf3ef576c79573ddf21f53a4844c21765039/sitef828 remain
supported recovery refs and original evidence, never relabelled as new artifacts.
Current committed clean head08d731c2a5aa4703f0bfecb68cea0d007227a581,
treebf83d6ccf33414b591cc28a690c5dd09081f86e2. Functional delta affc..08d:
ONLY `.github/workflows/cache.yml` and `docs/rust-packaging.md`, +23/-12.

Scope: job-owned known_hosts alongside existing temporary identity file, exact
approved public ED25519 entry/fingerprint, paths registered before writes, umask077.
One internal SSH-options string is used by preflight, NIX_SSHOPTS closure copy
and generation registration. Quoted-array invocation, no eval. Explicit private
UserKnownHostsFile, strict checking, no global trust dependency, ED25519 and no
host-key auto-update. Cleanup removes both files and the exact job directory.
Existing action refs/event/credential/revision/system/profile/qualification/public
signature guards unchanged. Docs describe current behavior. No keyscan/TOFU,
runner/host/settings/server/client trust mutation, new variable or source filter.

Public key provenance: existing trusted workspace /home/aither/.ssh/known_hosts
entry (Oct7 mtime), architect/root acceptance; fingerprint
SHA256:x9wce1onC/odDnyf2+Cwiu6oWAfKCNcvzx08otOOtKw. Exact literal in workflow
and design; offline fingerprint check matched. Future key rotation requires an
independently authenticated key, not accepting a changed network observation.

Completed quick evidence `.cache/cache-job-trust-quick-1`: Psych YAML parse0,
all five extracted Bash scripts syntax0, offline ssh-keygen fingerprint0,
shared-options/three-call/cleanup/unchanged-structure checks0, diffcheck0.
Root inspected actual two-file diff and statuses. No Cargo/Nix/SSH/network run.
Normal-hook fold receipt `.cache/cache-job-trust-fold-1/receipt.json`:
owners66/67 both normal hooks0, exact candidate bytes/modes/final trees, same
authors/dates/messages, clean. Root verified identities, count and delta.

Complete67 basecc40679d267165aecfa569128438bb55fe910268..08d list:
`.cache/cache-job-trust-fold-1/complete-series.txt`. First65 exact unchanged
d7d7a454a43caebbf501920481f7a7e958f5adcb, consumed first64 exact097d. New66
3c9512ee9ed703bf440388a0cd8341329e165786/tree4aeaf4968ac30cec517e7bed1f316a2ba6f9005e,
parentd7d7a45. New67 is08d/treebf83d6cc,parent3c9512ee; TUI/R1 patch unchanged.
Folded into owning cache unit, no corrective tail or redundant pin stream.
Exact affc preserved first at
`preserve/2026-10-17-confctl-rust-rewrite-plan-affc-before-job-known-hosts`.
All previous refs and sitef828 unchanged. Prior complete inventory/review in
branch-history-final63-addendum.md and review-stable-cache-tui.md retained at
actual identities; only the two-file suffix delta needs renewed source review.
No Cargo/input lock/API/helper/protocol/DB/schema/state/migration change.

HIGH-risk trust-delivery change. Same independent reviewer0 savedSol/xhigh/
read_only, roster40 verified, no overrides/fallback/nested agents. Review only
the affected general/risk/architecture/scope concerns of this boundary and
confirm suffix/history consistency; reuse prior unaffected whole Rust/history
review instead of replaying it. Mandatory skill/all applicable references apply.
Committed source/docs/complete evidence only; no tests/eval/network/store/Git
mutation/active operation polling. No findings or approval are predetermined.

After review: exact-lease feature publication expecting remoteaffc; new-head
cache/native CI supplies actual package identities/qualification/upload. Do not
repeat local Cargo/public qualification or reuse affc drv/out as if new. Then
public signature/fresh-store no-build substitution and ONE updated site pin with
metadata/affected review. No default integration, deployment or lifecycle action.

## Result

Independent affected review COMPLETE: NONE, no Blocking/Important/Advisory.
Reviewer0 savedSol/xhigh/read_only/thread01a14bb2-fba8-7a02-877a-0f6be1ba69b2,
fresh roster40/binding verified, no overrides/fallback/nested agents. Read all
applicable references; committed source/history/completed evidence only, no
tests/eval/network/store/host/Git mutation or active polling.

Confirmed exact affc..08d two-file delta/tree/clean and all quick/hook statuses.
Independent static ED25519 decoding/hash matched approved fingerprint. Job paths
registered before writing, umask077, exact cleanup and preflight-failure cleanup
correct. One internal option string governs all3calls, direct quoted array and
NIX_SSHOPTS consistent; paths fixed/whitespace-free, no eval. Strict private trust,
global trust exclusion, ED25519/no update fail closed, no weakened fallback or
shared-runner mutation. Existing admission/credential/revision/profile/qualification/
signature guards untouched. Scope remains finite within the existing job lifetime.

Independently matched current67 list, first65 exactd7, new663c9512ee/new6708d,
unchanged67patch/author/date/messages, affc preservation ref. Changes folded into
owning66, no obsolete trust path/fixup tail, dependency stream or migration.
Prior whole Rust/history conclusions reused at original identities; no new CLI,
helper, protocol, state/schema/DB/default change. Rollback lineage remains valid.

Static review does not prove handshake/auth/upload or new08d qualification;
affc artifacts stay source-bound. Root accepts and releases exact-lease feature
publication expecting remoteaffc, then new-head cache/native CI, fresh-store
signature/content substitution and one affected site pin. No default integration.

Publication completed: exact-lease affc→08d push0; product feature08d,
default822c and every other ref unchanged. Completed receipt at
`.cache/publication-cache-trust-08d-1/receipt.json` inspected by root.
New cache40364238967 credentials121717491609 PASS; cachejob121717531993
strict job-private host-trust/authentication preflight PASS16:58:47Z. Rust
40364239031 ordinary job121717492260 PASS4m34 including default tests.
Native x86/ARM and cache package qualification/upload remain pending with sole
owner2 monitor. This observed handshake supersedes the old runner-trust blocker;
no runner-global trust provisioning or weak verification was used.

Exact08d actual hosted/cache acceptance: Rust40364239031 overall SUCCESS,
ordinary Rust4m34/x86 native10m45/ARM9m27. Cache40364238967 SUCCESS;
job12171753199312m02 includes strict authentication, explicit qualification,
runtime/installed checks, closure upload, generation registration, public signature
and exact temporary-file cleanup. Root inspected completed finalJSON and upload
line. Source iwi7hhzi4plfxgm377vbh259q8k0698d; runtime drv d3qc4rdb6hbd0n8fx471b2l1ahijryh0;
qualification n6cl2d15w2527jxwqpvfd0x2w6bnd058; public runtime
`/nix/store/lq2cv46xnbs24l01lacplgpdan1amp3g-confctl-rust-3.0.0`.
Registered generation confctl-d94174978d2c21fb692150f01c3b05f727ef0018e1ee8c4f077744bfd6f70f19-x86_64-linux.
Owner3 released for one fresh-local?root substitution/signature/content batch;
owner0 released for single generated site pin+guarded metadata. No local package
campaign, default integration, host deployment or lifecycle action.

Fresh-store acceptance COMPLETE PASS0: owner3 native30544 copied exact runtime
lq2 and142 closure paths (530257832 NAR bytes) from the public cache to a new
`local?root=/var/tmp/confctl-cache-08d-implementer3.mzzgvng3/root` store in19s.
Remote cryptographic signature verification and recursive destination signature
and content verification passed; all per-step statuses0. Narinfo Deriver matches
d3qc exactly. No build fallback, mainstore reuse or global trust configuration.
Root inspected completed summary/status/narinfo; summary SHA256
f0d01e5bdb0aa165b2b8809be39cc3002351256bd0499d8783106ee756bafc0f.
This proves exact public x86 runtime cache substitution; ARM/target-helper/site
substitution and deployment remain outside this result. Fresh probe retained.
