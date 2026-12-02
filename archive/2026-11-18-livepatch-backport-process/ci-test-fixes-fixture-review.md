# Watchdog fixture synchronization: affected final review packet

Implementation and quick checks complete; independent affected review pending.
Owner: implementer1. Root owns acceptance, review assignment and any subsequent
verification/publication/integration. No VM, CI, rerun, push or merge occurred
for this package.

Accepted brief: `design.md:11206–11326`, SHA256
`05ba867d3ee9a40bdbb39fec476f57d87e795a8903b13d8d3a98511367033291`.
Session/current, retained implementer1 workspace-write access and capacity were
verified before work. The preceding VM package was terminal.

## Exact scope and history

- Repository: `git@github.com:vpsfreecz/vpsadminos.git`, target `staging`.
- Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-18-livepatch-backport-process/vpsadminos-ci-test-fixes`.
- Branch: `2026-11-28-livepatch-ci-test-fixes`.
- Complete branch base: `f4e72b9cbea077fce7cc0bd5d060a3d1374c6a6d`.
- Previously reviewed head / new commit parent:
  `ed342c5cb4df8e087c3de2665bc866303e8630a3`.
- New final head: `72e49d574a7c965a3869b56195ec72b46bc5632d`.
- Final tree: `118daa76292f9b42c5efdeb82383eca7816c41b7`.
- Only new changed path: `tests/suite/rtnl-watchdog/fixture.py`, +40/-5.
- Fixture SHA256: `c7130cd64dfe09d1d2b6fdc6f91d2560fac118ae87d90eaac3e4e6128d4815e8`.
- Project index/worktree clean; exact complete-base/head comparison captured.

Exact new commit message:

```text
tests/rtnl-watchdog: admit probe before blocking output

A full output sink can pause new probe admission while evidence credits
are pending. Hold RTNL and observe a new blocked probe on the same
helper while output still drains, then fill the pipe and retain the
existing undrained assertions.

Capture bounded state, process and stderr context before cleanup so a
future failure retains the state that cleanup would remove.
```

Complete branch series, in order:

1. `151b8d43e5520f0953b4e00765b313148ab1ee55` — sample-aware exporter assertions.
2. `ed342c5cb4df8e087c3de2665bc866303e8630a3` — lean-guard outer budget.
3. `72e49d574a7c965a3869b56195ec72b46bc5632d` — blocked-output fixture ordering
   and directly related pre-cleanup evidence.

Full range: three files, +51/-14. The first two commits remain byte unchanged;
their complete messages and prior review material are in
`ci-test-fixes-review.md`. The third commit corrects a separate inherited
backpressure fixture defect, not behavior introduced by either earlier commit.
The three independently reversible corrections intentionally remain separate.
No obsolete approach, fixup, migration, persisted-format change, dependency/pin
stream or generated-update stream exists. No merged history was rewritten.

## Behavior and boundaries

The correction orders the existing operations as follows: initial healthy
frame/helper identity; acquired RTNL holder; draining `Watchdog.frame()` accepts
a newer same-epoch started/incomplete pending or distressed probe with that same
helper observed in `sendmsg`; verify holder still acquired; fill stdout to
EAGAIN; retain undrained distress/freshness/sequence/identity/metric/evidence
assertions; release, recover and clean up. New checks connect the undrained
distress to the exact pre-fill probe and its start timestamp. The success JSON
adds `before_fill_blocked` for reviewable prerequisite evidence.

On failure, before the existing `finally` releases/drains, the fixture attaches
initial/pre-fill frames, helper PID, observer/holder exit status, holder slot,
up to 4096 bytes each of raw state and helper syscall, and the last 4096 bytes
of stderr. Each read/status failure becomes a bounded error field. No stdout
pump or new periodic observer/journal/launcher is used for diagnostics. The
original exception is re-raised. Existing cleanup behavior remains unchanged.

No production Rust, runner/config, other fixture definition, timeout, holder
safety limit, or Ruby/Nix source changed. Existing supported recovery and
unknown-effects behavior remain intact. Reverting the new commit restores the
prior fixture only; no deployment or mixed-version ordering is involved.

## Quick checks and limits

Used repository-declared Python 3.13.18 at
`/nix/store/9qkpw9669q6w9nl6bmh2k35nq76i52nf-python3-3.13.18/bin/python3`.
No Python formatter/linter is declared in repository configuration; existing
four-space fixture style, UTF-8 and LF conventions were retained.

`python3 -B` inline checks against the actual source passed:

- `ast.parse` and in-memory `compile` of the complete source.
- All nine original backpressure AST assertions are retained; explicit timeout
  arguments are unchanged. Every other top-level function/class is AST-identical.
- Holder acquisition precedes the draining blocked frame, which precedes pipe
  filling. There is no frame/pump call between fill and release. The required
  epoch/new-probe/start/no-completion/helper/syscall/holder predicates and success
  evidence are present. Both the Python `lock 9000` call and C `MAX_HOLD_MS 9000`
  remain unchanged.
- Executed only the actual added exception-handler AST with temporary files
  and status/read fault injection. Bounded raw state/syscall/stderr and stderr
  tail behavior passed; initial/pre-fill frames and status fields were retained.
  Six unavailable diagnostic reads/status calls produced error fields and
  preserved the original exception object. This does not simulate a watchdog
  or claim to prove the kernel/pipe schedule.

No directly applicable existing off-VM fixture unit/protocol suite was found;
no fake watchdog subsystem or persistent test harness was added. Actual ordering
and undrained behavior still require the separately authorized new-head VM
selector after review. The old-head VM outcomes remain bound to `ed342c5c` in
`ci-test-fixes-vm.md`; they are not new-head passes.

`git diff --check` passed for the focused and complete branch ranges. Normal
Overcommit KernelEntryCorrectness and all commit-message hooks passed; no bypass.
Maximum new commit-message line width is 71. The already validated same-session
repository gem environment was read for hooks; no dependency or hook config
changes were needed.

## Independent review and documentation routing

Proposed risk: low, a localized reversible disposable-test correction with no
production or public-contract change. Affected lanes: general and
architecture/repetition. Root explicitly assigns review. Freshly read retained
candidate: reviewer0, ready/read-only review purpose, saved model
`gpt-daybreak-blue-latest`, effort `xhigh`; no model/roster change was made.

Please review `ed342c5c..72e49d57` for setup ordering, same-probe evidence,
unchanged undrained assertions/deadlines/cleanup, bounded pre-cleanup reads and
exception preservation. Reconcile the full three-commit inventory, retaining
the prior independent conclusions for unchanged first/second commits. Give
explicit conclusions on obsolete history, update streams and no migrations.

| Topic | Reader/class | Authoritative home | Fidelity evidence |
| --- | --- | --- | --- |
| Admitted probe before blocked output; bounded failure context | Fixture maintainers; source rationale | `tests/suite/rtnl-watchdog/fixture.py` | New comments and actual-source checks above |
| Existing disposable-test safety/recovery contracts | Test maintainers; test reference | `tests/suite/rtnl-watchdog/README.md` | Read in full; nine-second holder cap, lifetime lock, actual sendmsg and recovery semantics remain applicable |
| Individual failure classification and delivery boundary | Session participants; individual execution | `design.md:11206–11326`, `ci-test-fixes-vm.md`, this packet | Earlier failure remains unresolved at its old head; no new-head VM claim |

No separate project documentation update was useful: the small ordering
rationale is beside the owning test code, and existing test reference remains
accurate. No instructions or recovery paths were moved or retired.

Session URL:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-18-livepatch-backport-process/
