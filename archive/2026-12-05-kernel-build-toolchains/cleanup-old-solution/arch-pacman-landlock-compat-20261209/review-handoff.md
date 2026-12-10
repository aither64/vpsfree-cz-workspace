# Arch setup compatibility: committed quick-check handoff

I1 package c15463ae is complete, parked and capacity free; findings retained.
Parent `5cc0ec3c79b2a9ec3c00442bc2599c3fe7e39b4c` → owner/head
`99fbc3815cda042f4e0f241bff461eb8986fe16b`, tree
`bdd96357608538c53baa6167ab89fe5c32939a4c`. Separate worktree:
`vpsadminos-arch-pacman-compat-i1`; source window released17:55:13.340061Z.

Only Docker, Incus and Podman Arch setup changed (+54/-3). The running guest
configuration must have exactly one enabled/disabled Landlock declaration.
Enabled retains original argv; disabled requires the installed pacman to
advertise the exact filesystem-only option. Read-only config/help calls are15s.
Package lists, Incus conflict preparation, retry3/15/900, syscall sandbox,
verification and runtime assertions remain. Missing config/support fails setup.
The three tiny local setup guards are deliberate fixture-local command glue;
no general framework or global package policy was introduced.

One actual-source original48 ordinary render produced all3 selected scripts;
all3 Ruby parses and all33 actual rendered-guard fake cases passed. Native batch
46.036s, render45.700s; one Luna/low utility63.902s, original handles joined.
No runtime/package build/shellHook. Current own checkout is clean and its source,
rendered scripts, fixed902 tools and genuine88 attempt1 inputs match saved hashes.
These are preparation checks, with installed pacman support measured later by the
normal test. Full attempt2 capture acceptance remains open.

[Final receipt](final-receipt.json) binds all raw hashes and descriptors.
[Patch](final-three-file.patch), [message](Arch.message),
[complete8-owner inventory](history-inventory.json),
[full raw messages/authors/dates](complete-series.stdout) and
[complete base-to-head diff](complete-final-diff.stdout) supply review inputs.
Base is `28f31fdb8af68ae522c246f1a333f37f33e94b58`. The prior7 objects are unchanged;
no superseded Arch iteration, migration, pin stream or repair tail was appended.
Prior7 migration/pin/compatibility dispositions remain at root-accepted scope;
root's final combined review still assesses the complete series.

[Effects](effects.json) distinguishes source-window preservation from the later
root-query side effect: saved `registration-source.stderr` reports removing2
stale notification auto-root links. This was disclosed to root; no repeat,
restore or broader root inspection was attempted. The native wrapper's
unknownEffects=false is not evidence that this side effect did not happen.
I4's separately admitted later checkout/ref metadata is outside this window.

Documentation routing: durable fixture prerequisite → fixture maintainers/source
rationale → the adjacent2-line comments in each changed file → actual guard and
saved failure evidence. Execution/check/history detail → root/reviewer/session
record → this packet and state addendum. No broader product page has a new
supported contract to document.

Root owns reviewer0 assignment (overallHIGH; all4 lanes), effects disposition,
later runtime/publication and acceptance. No reviewer or next package launched.
Keep owned3 source roots and raw evidence for that review; release only under
explicit root cleanup disposition. All original/protected records remain held.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-kernel-build-toolchains/)
