# Independent final review: package Q

Reviewer0 completed final review of
`64e137c27c4a0840c3e2f84ae4f61c195e11391a..38f71135b13359c3c201de57f7698d0fc5ecf62f`,
tree `38dbee0658f52425756262e8ff1fd90540c465d2`. One Important finding,
no Blocking findings. Publication/long qualification remains held until Q-R1 is
fixed or an explicit decision is recorded. Implementer1 owns remediation.

## Q-R1 — Important — General and risk/compatibility

The branch-deletion guard checks the wrong event field. Workflow EVENT_HEAD is
`github.sha`; on a deletion GitHub sets this to the default branch's SHA, not
zeros. Therefore the guard can accept a default-branch checkout, compare the
deleted tip with the default head, and emit a successful empty or unrelated full
campaign despite the accepted no-candidate/refusal contract. The test fixture
instead sets EVENT_HEAD to zeros and misses the real event context.

Evidence: `.github/workflows/livepatch.yml:58` and guard at lines69–73;
`tools/livepatch/tests/discover-selector.sh:484`; independently checked official
[push event documentation](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#push).

Requested narrow correction: pass/check `github.event.deleted` or zero
`github.event.after` before range resolution. Preserve normal checkout/event
SHA equality. Add the real-context fixture: nonzero default-branch HEAD and
checkout, deletion flag/zero after, and deleted branch before SHA; require
refusal. Focused regression evidence and direct coordinator inspection satisfy
the narrow-fix rule without another full review. No runtime campaign needed.

## Identity, scope and history

Reviewer0 verified bound session and retained thread
`01a22d3d-0dac-7292-a729-25008cf2fafc`, saved `gpt-6.1-sol`/`xhigh`/`read_only`,
purpose review/state ready. Both markers were absent and current matched the
binding. Same independent reviewer, no overrides/fallback/nested reviewers.
Read mandatory-review and all four lane references plus applicable guidance,
source/tests/docs and Q packet. No files written, source edits, builds, push,
CI launch or product test. Lead saved this report under the read-only workflow.

Reviewed full staging-base series
`1eea04b4c674aa10e76b0dbe32cf086a6f10c283..38f71135b13359c3c201de57f7698d0fc5ecf62f`:
inherited kernel commit `ee1c5f78251807971317109d61dbe7d53010464e`, inherited
guide commit `64e137c27c4a0840c3e2f84ae4f61c195e11391a`, then one coherent Q
commit. Clean reviewed worktree. I's unchanged source/history and Linux
`51d3bf4c5324ac7d915770e82bba230dcd67959d` retain prior review; no redundant
50-patch review was performed. No obsolete unmerged approach, fixup/WIP,
redundant pin or repeated update stream. No migrations, transitional migrations
or persisted-state conversions.

## Other lane conclusions

- General passes except Q-R1. Stable, unstable and combined literal proofs are
  narrow; loader/other bytes select shared work. Catalog/batch matching keeps
  complete sets, unions and predecessors. Shared classification wins while
  affectedPlan stays specific. Valid empty plans reach guarded capture,
  qualification, ordinary and results jobs without fallback. Other normal/new/
  force ranges, NUL/no-renames paths, removals, manual and error cases are sound.
- Architecture/repetition passes. discover.sh owns selection and the canonical
  Nix plan owns target authority. All39 broad caller path patterns independently
  match shared routing after glob normalization. Narrow rules precede broad
  coverage. Capture, ordinary-coverage, capture validation and retention callers
  preserve their interfaces. The exact source/lock/target/ordered-module-tuple
  comparator is unchanged; empty/mixed subset fixtures support it.
- Scope/proportionality passes. Both stable and unstable requirements are met
  within seven permitted files, 503+/117-, mostly validator movement and bounded
  Git/workflow fixtures. No framework, payload/input/kernel edit, trigger change
  or unrelated subsystem. Milestones establish setup/check/commit progress;
  unattributed common-hook drift was correctly left untouched.
- Risk/compatibility remains medium for reversible CI/CLI behavior. Target and
  ordinary coverage interfaces are preserved except Q-R1. No payload, ABI,
  activation, pool format, host runtime or mixed-version deployment change.

## Documentation and verification limits

Placement/preservation passes, with range/error fidelity subject to Q-R1.
The existing maintainer process guide is reachable through MkDocs line40;
selection/manual/range/removal behavior is reusable, ordinary coverage and
qualification safeguards remain, and no supported recovery/upgrade path retires.
Individual heads/logs/hooks stay in Q/session receipts; no misplaced or duplicated
contract.

Reviewer inspected final staged/committed derivation identities, selector marker,
declared-check/docs/hook logs without rerunning passing checks. These prove
synthetic selection/framework behavior, not a live GitHub event, runner scheduling,
artifact transfer or new kernel/module/VM qualification. Those remain later CI
observation. First push is held; Q default integration/deployment is unapproved.

## Disposition

Q-R1 resolved by implementer1 and accepted by direct coordinator inspection.
Old reviewed head `38f71135b13359c3c201de57f7698d0fc5ecf62f` is retained on a
dated backup ref. Final head `d63539ec7305aafa5aba0c19422197caabd46747`, final
and tested tree `3a186db8b6624d46b14e9d5a3115e14a0d0ed22d`; same exact parent.
The narrow diff is only the workflow and selector fixture, 16 additions/4
deletions, folded into the one Q logical commit.

Lead inspected the complete narrow patch: EVENT_DELETED is sourced directly
from github.event.deleted and rejects deleted pushes before any range/source
work. The realistic fixture has nonzero default checkout/head and deleted-tip
before SHA, requires explicit refusal and verifies no range/changed-path output.
Normal/manual false contexts and source equality are retained. No new design.

Focused fixture45074 passed; affected two-check build2680 exited0, with final
commit retaining the exact successful staged derivations/outputs recorded in
Q receipt. Isolated amend hooks16115 passed; all owned work terminal. Docs and
other implementation remained unchanged. No full review rerun or extra runtime
campaign is warranted under the skill's narrow-fix rule. All other independent
lane/history/no-migration/documentation conclusions above remain applicable.
Publication released for the exact final feature head; no Q default merge or
deployment approval supplied by review acceptance.
