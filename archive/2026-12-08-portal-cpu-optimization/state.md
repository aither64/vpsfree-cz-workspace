---
lifecycle: archived
---

# Portal CPU optimization

Phase: complete. All four repositories are merged into remote master, post-merge
CI passed, deployment remains healthy, and every reservation is released. The user authorized
tracing, optimization and application deployment on aitherdev, then requested
further improvement. User message "merge it" authorizes master integration for all four repositories
listed below; no lifecycle action was requested.

- [x] First profile, three focused optimizations, review, checks and deployment
- [x] Follow-up profile and submission-history decoder optimization
- [x] Quick/race checks, independent review and exact-key correction
- [x] Consolidated/published pins, final CI and composed package build
- [x] Application activation, health/native/naming verification
- [x] Live CPU/profile comparison and owned artifact cleanup
- [x] Approved master integration and exact remote proofs
- [x] Deployment reservation released and temporary merge checkouts removed
- [x] Post-merge runtime CI passed

The follow-up is deployed. Submission verification decodes only consumed fields
from exact-key raw JSON maps, avoiding full tool-output/transcript decoding while
retaining shared full-page identity/cursor validation and fresh reads. Its
synthetic benchmark is 1.5–1.6x faster with 45% fewer allocated bytes. Live sampled
submission-verification CPU share fell 13.63% to 8.33%; item-page reading fell
12.08% to 7.32%. Inclusive percentages overlap and are workload dependent.

Overall CPU is still high. A six-minute post-switch run averaged 188.91%; its
later three minutes averaged 169.23% versus the 175.93% three-minute pre-switch
sample (3.8% lower, within substantial live variation). Later five-second values
ranged 77.79–297.74%, and the last minute averaged 190.25%. These results establish
a cheaper hot path, not a reliable overall CPU reduction or a stable sub-core
workload. Recurring retained-instruction reconciliation and retry-state processing
remain significant; do not describe them as transient startup work without proof.
The original and first-batch results remain in [rollout.md](rollout.md).

## Final integrated heads

Every branch is `2026-12-08-portal-cpu-optimization`, under the corresponding
`worktrees/2026-12-08-portal-cpu-optimization/<repository>` directory. All four
worktrees are clean, each exact feature head is now its remote master, and comparison receipts
are retained. Shared workspace master was fast-forwarded with unrelated dirty
files and the index preserved.

| Repository | Final head |
| --- | --- |
| codex-web | `d69f424f00757c503f34ec54aab0aa118ec137e4` |
| dev-workspace | `afc4183f6528482ec51a87506ac492473e08cdbe` |
| workspace | `a8c04378e50d23b210cd3fd4062231de4602976d` |
| vpsfree-cz-configuration | `d1f0f6ebca5e0171aa6e758f16e2a772c37462aa` |

One final dependency-update stream remains per consumer; previous deployed
revisions are preserved in rollout evidence. Workspace rebased on shared
c6575cd4e (tracking-only advance). No migrations, persisted-format, native Codex,
host-module, UI or backend-interface change. Extension and unrelated inputs stay
unchanged. Existing admission, permissions, current identities and receipt
semantics remain in place. The first batch's display-free observer reads, pure
binding-validation reuse and early inactive-recovery exclusions remain deployed.

## Verification and review

- Exact-key page/content/alias/duplicate regressions, existing queued-send tests
  and final focused race tests pass (1.814s). Corrected portal adapter checks
  pass (0.856s); broader instruction/retained/progress checks previously passed
  on the same consumer source (web 36.725s).
- Corrected benchmark: full page 49.6–52.6 ms / 5.19 MB; projection 32.4–32.7 ms /
  2.83 MB. The rejected struct projection's faster numbers are superseded.
- Final codex-web CI 48104693043 and runtime CI 48105280338 attempt 1 pass.
  Runtime covered essential application contracts and session-creation smoke;
  optional extended jobs were skipped. Final composition contract passes.
- Independent `/root/final_review`, retained gpt-6.1-sol/xhigh, assessed all four
  lanes and complete histories, pin consolidation, no migrations and documentation
  placement. One Important issue: struct decoding accepted alternate-case keys.
  Fixed with exact-key raw maps and public proof regressions, folded into the
  owning commit. Lead verified the requested narrow correction under skill
  steps 9–10; no unresolved finding. [review.md](review.md) retains exact reviewed
  ranges and disposition; [review-packet.md](review-packet.md) records final pins.
- Composed build passed in 78 seconds at final workspace head. Package:
  `/nix/store/5brs7nmpqvlhckvhfrgn72c4b9wl3zxq-dev-workspace-0.2.0`;
  derivation `90854fvpnynf87x6m4yw29r4yyg8ps20-dev-workspace-0.2.0.drv`.
  Configuration Overcommit hooks passed; generated width warnings retained.

## Operations, ownership and recovery

This conversation created the threadless initiative with --no-attach --no-codex;
there is no retained team/lead roster. Lead owns implementation. The catalog
fallback independent reviewer is retained. An earlier standalone CLI verification
watcher failed authentication before command launch. Fresh native Luna/low build
and CI utilities worked; their exact operations completed and have no surviving
cells/sessions. Lead owned deployment and process profiling.

Ordinary switch exited 0 without administrative service intervention. Portal PID
2662024 runs the final package. Health and root/session pages pass; main/native
and current naming model lists return 11 and 1 entries without prompts. Codex
PID 246026 and system/profile vgg27nhz4276gm838jr9qfnbgs1f314q remain unchanged.
The naming child gets a new socket at restart; probing the old one initially
failed, while the actual current socket succeeded. Timers were restored.

Machine claim `2f522b13-154a-4bf4-8433-e714675b5f2a` was released and its released
state verified after the exact deployed lineage was proved integrated into all
four remote masters. No deployment effects are pending. Profile generations 350
and 349 protect the final package and predecessor. Workspace package recovery
is forward-only. No application or recovery state was erased.

Owned temporary candidate/vendor/shell/perf roots and raw perf captures were
removed after their consumers ended and compact evidence was retained. Small
ignored build/CI/switch/CPU/profile artifacts remain useful for active review and
integration. No temporary server or development cluster was created. All owned
command sessions are finished. Preserve unrelated shared records and index state.

Preparation lessons: use the repository Nix environment with `-mod=readonly`;
a narrow Go-only shell lacked the C compiler. Go pseudo-version timestamps are
UTC. Finish module downloads before building the vendor closure, and invalidate
a previous fixed-output hash when recomputing a dependency update. Run installed
workspace commands outside the configuration Ruby shell. ObserverOnly excludes
model/list; explicit ordinary-client model reads proved readiness without writes.

## Documentation and next action

[design.md](design.md) owns the measured optimization rationale and correction;
[rollout.md](rollout.md) owns exact execution/recovery evidence. The source comment
owns the decoder invariant; public behavior is unchanged, so no additional
product guide was needed. [Measurement note](../../notes/dev-workspace/2026-12-08-portal-cpu-measurement.md)
retains the recurring-reconciliation and environment lessons.

No remaining delivery work or blocker. Codex-web master CI 48127950607 and
runtime master CI 48128060812 attempt 1 both passed on the exact integrated heads.
The runtime run passed essential application contracts and session-creation smoke;
three optional extended jobs were skipped. Final evidence is retained in
ci-merge-result.json. All watcher work is settled. Feature branches and worktrees
remain for reference; no archive, deletion or session stop was requested.
The next optional performance investigation would target recurring reconciliation
and retry-state work; CPU still frequently exceeds one core.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-cpu-optimization/

## Integration approval and pre-merge gate

User message in this conversation: "merge it", following the final four-repository
delivery handoff. Approval covers codex-web, dev-workspace, workspace and
vpsfree-cz-configuration into master. Fresh fetches show no default-branch
advance; all final source heads equal the reviewed/corrected and tested heads
listed above. Complete base-to-head history and diff have been rechecked against
review.md: functional split retained, no obsolete approach, one consolidated
pin stream per consumer, no migrations. No rebase or additional source changes
are needed. Exact successful CI/build evidence remains applicable. Preserve
unrelated shared work and index; hold short per-repository claims only through
merge, normal SSH push and fresh remote proof.
