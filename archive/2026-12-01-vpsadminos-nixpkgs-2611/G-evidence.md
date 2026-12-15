# G: release-correct guest templates

Current G status: **A1/A2 review corrections committed and window released**.
New head `c38b7ec73c6337fb325a480d398cee70412b4422`, tree
`1787bc8cb3934036a8bb5061e2d13cacd77ee90a`, Gv2
`8e53c81a018235186ec0fff4226cf058217a204c`. Exactly two approved source lines
changed from reviewed0837; other five patches and all other source preserved.
Normal hooks pass; source/index/topic clean, stash and reviewed backup retained,
no command effects remain. Await lead acceptance and final freshness release;
old0837 self/artifact identities are not current final identities.

Implementation began at base/head
`dbd38e95490e319f0042302c1baac101c5b490b8`. The checkpoints below precede the successful G commit and window release
recorded at the end of this note; completed quick results remain applicable. The lead completed the required
prose pass on `docs/containers/nixos.md`. Root input changes remain H-owned;
version/gem changes remain V-owned. No template/VM builds or publication ran.

## Source and input identity

H0 supplied the selected primary original `release-26.11`, locked revision
`3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`, NAR hash
`sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`, timestamp
`1796113894`, source `/nix/store/dyjaivkgq8glk8d53yzhsyga142qyfpz-source`.
Project lock SHA256:
`a127b098c2b28f412722c5114e1d89f0d9295785d4acd0d9311eaa9691825a9c`.
Only semantic host node nixpkgs_2 moved; independent unstable and all other
source graph nodes/edges remain as in the staging base. H0's raw receipt is
`.gems/h0-evidence/semantic-delta.json` in our project worktree.

G's historical records retain actual current-base 26.05 `9aa1957...` and
25.11 `b6018f...` from [P3-guests.md](P3-guests.md). Source/guest graph roles
remain distinct. Exact generated guest source identity must be reevaluated on
the final committed head; dirtyRev's base hash is preliminary evidence only.

## Changes and logical provenance

G reworks prior logical owner `375dab01f891f5b55ffafdebfe85094c5fb252c8`
against today's split flake. It retains the self-contained candidate leaf and
numbered/historical route concept, replaces stale prior 26.05 and primary pins
with the accepted current identities, uses explicit 26_11 image routing, and
copies the complete actual source lock within the existing renderer. No
monolithic flake replay, generalized resolver, migration or supported-path
retirement is present.

The 26 owned files comprise guest portions of outputs/packages/check wiring,
template modules and new historical/26.11 files, image helper/new numbered
image directories/repository entries, existing guest tests/fixtures and guest
documentation. Raw historical/latest-stable/unstable compatibility files and
existing persistence evaluator/shell/VM baseline fixtures are byte-unchanged.
`os/Makefile` is unchanged. Generated guest files remain copy-if-absent.
Generic template aliases track primary26.11; explicit numbered aliases retain
all three releases; repository stable/latest tags remain26.05 for both variants.

Project-local ignored evidence: `.gems/g-evidence/owned-paths.txt`,
`owned-working-files.json`, `g-reviewable.diff` and `watcher-policy.json`.
The lead owns shared tracking/commit cadence. The six new files were registered
with `git add -N` in the expressly granted short G index window; the window
was released with cached content diff empty. No contents were staged by G.

## Checks and execution accounting

Preliminary PASS: owned Nix parsing, exact P2 nixfmt1.5.0 formatting/check,
shell syntax, four actual channel mapper cases plus unknown rejection,
whitespace and protected historical/fixture byte equality. Formatter path was
verified from P2's declared-shell log and exact baseline package evaluation:
`/nix/store/y7dzw78kc9rcr53j9zzsjw3imljn4ax4-nixfmt-1.5.0/bin/nixfmt`.

Fresh monitor `/root/g_eval_1` used installed package
`/nix/store/p84sl6xvhbwilmz1ryf08k3d74kq9c02-dev-workspace-0.2.0`, catalog
`4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`,
verification utility gpt-6-luna/low and full access. It ended incomplete before
source launch because `dev-session current` stalled in its tool session9138.
Its terminal report and completed agent status establish no delayed source
launch; subsequent process inspection found no remaining current helper.
No utility/session lifecycle cleanup was performed.

Parent fallback attempt1 (`nix develop --no-write-lock-file --command bash
 tests/nixos-container-eval.sh`) began cold shell dependency builds before
running tests. Only owned Nix client1194285 was interrupted after about35s;
parent tool session82565 completed exit1 and the log ends with `interrupted by
the user`. No template, kernel or VM build started, and no guest test ran.
Logs: `.gems/g-evidence/focused-eval-1.{log,exit}`.

Attempt2 uses the same repository declared shell with command-local old-tool
input override and `--no-write-lock-file`; child test evaluators read the
actual settled project lock, with no inherited input override. This separates
tool provisioning from the guest system being evaluated and avoids cold shell
builds. Exact command:

```sh
nix develop --no-write-lock-file \
  --override-input nixpkgs github:NixOS/nixpkgs/9aa1957a97793db1ac0df0b9f6a9d1da286a24f9 \
  --command bash tests/nixos-container-eval.sh
```

Tool session81744/outer shell1210896 runs the only source batch; initial
constituent is real guest module evaluator1213730. Logs:
`.gems/g-evidence/focused-eval-2.{log,exit}`. This historical checkpoint preceded the passing aggregate and persistence
results recorded below; no parallel or replacement source run was launched.
Final committed-head regenerated source identity remains pending. Longer template
builds/image smoke/VM persistence follow independent final review.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Matrix result and V hook window

The real module matrix completed successfully in original session81744:
exports/groupedSyntax/guestLibrary/legacy/unsupported are true; real
24.11/25.11/26.05/26.11 guests and selector matrix22.11..26.11 all pass.
The initial byte-identical26.11 leaf is therefore validated against the
selected real26.11 input. The batch advanced to template/lock assertions.

For V's normal-hook stash window, exact owned processes1210896 (outer shell),
1210897 (test script) and1213730 (module evaluator) were SIGSTOPed in parent-first
order; all stopped states and commands were retained in
`.gems/g-evidence/eval-pause-for-v.json`. Evaluator had CPU12m44s and
RSS6,678,360KiB before stop, showing active evaluation. No test was killed or
restarted. Lead accepted V's restoration proof and new head
`33869d76bc42a33fd4dbb0d745f6d5dda6d7d711`; same commands resumed evaluator-first
with `.gems/g-evidence/eval-resume-after-v.json`. Pause is excluded from active
cost assessment. G bytes remained unchanged, no G index window was taken.

## Aggregate quick result

Original batch81744 completed exit0, from09:49:13.700 to10:15:20.048UTC.
Wall1566.3s minus V pause349.4s gives active1217.0s (~20m17s).
All eight rendered template/lock/image cases and generic output aliases pass;
all standalone leaves, retained latest-stable/unstable behavior, image repository
stable-tag assertions and negative channel/selector cases pass. No retry/fix
was needed. `focused-eval-2-result.json` retains timing and input identity;
`module-matrix.json`, `template-receipts-precommit.json` and
`standalone-receipts.json` retain complete outputs under `.gems/g-evidence/`.
The embedded source33869d76 is preliminary dirty metadata, not final self proof.
Final committed self/input graph refresh can select existing evaluator fields
`inputLocks` and `locks`, without rerunning unchanged expensive module/tarball
assertions. Actual later template build receipts bind final artifact derivations.

Required persistence drvPath evaluation is a separate fresh native watcher,
`g-persistence-eval-1`, with installed policy retained in
`.gems/g-evidence/persistence-watcher-policy.json`. No build is requested.

## Persistence terminal result and commit readiness

Fresh `/root/g_persistence_eval` finished with passed/exit0; original source
tool session85557 completed after approximately15m30s and the watcher reports
no operation-owned cells/processes remain. Result:
`/nix/store/413vy0xd4lxiv4nbrfpi0mj39yd3z2xi-nixos-container-persistence.drv`.
Raw log/status: `.gems/g-evidence/persistence-eval-1.{log,exit}`. This evaluates
all retained assertions but does not execute the derivation's shell doubles;
existing CI/long-check evidence must build that check after final review.
No duplicate persistence run, command interruption or lifecycle cleanup occurred.
K owns the next uncertain utility slot; G launches no further utility.

`.gems/g-evidence/ready-for-commit.json` retains the exact26 owned source hashes,
head33869d76, lock identity and outstanding gates. All match the tested source;
cached content diff is empty. Commit message draft:
`.gems/g-evidence/commit-message.txt`. Stage only the owned-path list and use
P2's private hooks in the declared shell during the lead's exclusive joint
H/G/K window; preserve foreign intents/index/source via the accepted recovery
sequence as directed by the lead. G has no index window yet.

R's proposed later existing image smoke pair and retained upgrade26.05/fresh26.05
scripts match G's accepted minimum. Feature-push image CI broadens guest module
changes to all nixos-* images and first publishes branch host cache/profile
artifacts; it must not be described as targeted-two-only. R owns that packet
and long-check preparation; no checks were started from this clarification.

## Successful G commit and window release

Committed exact26 owned paths as single logical owner
`3ffb08da347e6ff39de887314d375c1c9de4bd80` on H parent
`94ee8d91464499e6d0b2f9f85283a473e831e26b`. Subject:
`nixos: preserve guest release inputs in 26.11 templates`.
Normal private Overcommit Nixfmt/KernelEntryCorrectness and commit-msg hooks
passed; TextWidth reported one advisory line over72 columns, all lines<=80.
No eligible Ruby file required RuboCop. Source session36367 completed exit0.

Used the lead-authorized durable exact-base shell invocation with
`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=dbd38e95490e319f0042302c1baac101c5b490b8`
and our private `.gems/p2-hooks`; no cold root environment or hook bypass.
Temporarily removed only K's cast-patch intent, staged exact G paths, committed,
restored K intent. All2493 foreign logical index entries and2493 foreign working
bytes/modes equal before/after. Stash remains
`e1e5d9c877be155390bdd6c47ab508879323c815`; staged content and owned working diff
empty. No command/hook/cell remains active.

Proof: `.gems/g-evidence/G-window-{before,after,final-status}.json`,
`G-commit.{log,exit}`, `G-commit-source.json`, staged-path list and message draft.
Direct K release message6cc552ae and full-head supplementc21a49d7; lead release
message3ba61f2a. G is checkout/index-idle through K/R. No final self refresh until
R releases the final history head, as directed. Prior375dab01f891f5b55ffafdebfe85094c5fb252c8
maps to this reworked G owner; no migration or supported path retirement.

## Narrow review correction, 1 December 2026

Reviewer0 final review on `c02023fb..0837bec8` had no Blocking/Important finding
and only A1/A2 advisories. Lead approved the exact two literals and main-agent
prose, then released exclusive source/index/history correction. Changed only
new26.11 leaf's standalone update URL to its own versioned file and added26.11
to the persistence-adapter release inventory; code/options/raw stable26.05 and
following documentation contract remain unchanged.

Reconstructed in our isolated `vpsadminos-g-review-fix-20261201` worktree, with
an initial exact copy of reviewed history before edits. Dated backup
`refs/heads/2026-12-01-vpsadminos-nixpkgs-2611-before-g-advisory-20261201T123133Z`
retains reviewed0837/tree6aa752. Highest recorded maintained G version was the
unversioned initial publication; no retained explicit vN above v1. Revised G
uses `(v2)` and chronological development history covering original guest
preparation, current split/full-input reconstruction and these fidelity fixes.

New final head `c38b7ec73c6337fb325a480d398cee70412b4422`, tree
`1787bc8cb3934036a8bb5061e2d13cacd77ee90a`, unchanged basec02023fb. Six commits:
H75d1fb45 (same object), Gv2 8e53c81a, K63d404875, Vsource9a86a469,
Vmetadata b239cd000, Vdocs c38b7ec73. Unaffected five stable patch IDs/messages,
author and committer identities/dates equal; metadata remains subject-only.
Every final tree entry except the two intended blobs equals reviewed0837,
preserving all upstream five-member bytes and selectedlocka127b098.

All five newly created commits and worktree/adoption operations used normal
private hooks in the immutable dbd38 base declared shell. All precommit and
commit-message gates pass (pre-existing advisory72-column warnings only;
all messages<=80). No confidence evaluation, compiler/matrix/spec/smoke/runtime
check, build, push, claim or lifecycle action. Source session51554 terminalexit0;
all subprocesses joined. Original/topic clean, staged empty, stash e1e5d9c8
unchanged, backup preserved and no Git midstate. Window released to lead/R.

Raw proof `.gems/g-review-fix/`: `final.json`, `before.json`, `prepared.json`,
`mapping-in-progress.json`, `exact-two-lines.diff`, `final-series.txt`,
`range-diff.txt`, `replay.{log,exit}`, `2.message`, `G-lineage-messages.raw`.
Lead release messagebd004922; direct R message1e5a5037. Freshness follows only
separate lead acceptance/release; previous0837 input/self receipts need refresh.
