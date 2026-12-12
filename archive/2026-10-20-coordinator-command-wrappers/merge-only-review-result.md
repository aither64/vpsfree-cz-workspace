# Merge-only coordination: final committed review

Two Important findings apply to the submitted commits. M1 was accepted during
review and the lead reports a focused correction; M2 remains for reconciliation.
No Blocking finding. The intended narrowing is proportionate and requires no
new coordinator API, schema or executor.

## M1 — Important: team members still receive the broad claim instruction

General and architecture/repetition lanes. Runtime `caeed418`,
`portal/internal/workspacecodex/lead_policy.go:48` and the unchanged consumer
`portal/internal/teamruntime/runtime.go:251`.

The lead binding now says independent feature work needs no claim, but the member
binding still says “Acquire repository or machine claims for catalog-covered
mutations.” This is package-owned technical policy prepended to retained member
instructions, not merely an old saved role. `MemberTurnPolicy` and assignments
rebuild it through `executionPolicy`/`memberPolicy`. Implementers therefore still
receive the instruction that caused long development claims, even after the lead
and workspace documentation are updated. The initial lead-policy regression
cannot detect this second producer.

Keep one shared coordination instruction for lead and member technical bindings,
preserving their identities, access and retained role suffixes. Verify both policy
producers. No roster or session migration is needed.

Disposition reported by the lead during this review: accepted; both producers
now use `workspacecodex.CoordinationInstructions`, retained suffixes remain, and
the two focused Go packages passed. These edits were uncommitted when I completed
the inventory check and are outside the exact submitted range below. The lead
owns folding, final pin regeneration and direct verification under the skill's
narrow-remediation rule; a confirmation-only review is unnecessary.

## M2 — Important: shared-master merges must also take the tracking lock

General and risk/compatibility lanes. Workspace `cf3b259d`,
`docs/coordination.md:52` and `:59`; corresponding runtime guidance at
`docs/coordination.md:58` and `:85`.

The revised workflow uses the durable repository claim for merges and explicitly
permits tracking commits without that claim, using `dev-session-tracking.lock`.
It does not tell the workspace merger to take that same short filesystem lock.
The workspace Git procedure still requires integration from the shared master
checkout. A claim alone consequently no longer excludes writers of that exact
checkout, index and target ref.

For example, an archive tracking commit can run between the merger's target
check and merge, or after the fast-forward while the merger checks post-merge
hook results. The actual tracking writer uses `with_tracking_commit_lock`
(`libexec/dev-session:7728`, helper at `:7973`) and does not inspect repository
claims. Its commit can advance shared master during the purported merge critical
section. Git's individual file/ref locks do not serialize that multi-command
sequence. A subsequent branch-based push can publish a different head from the
one the merger checked; a separate tracking publisher can include a locally
advanced feature before the merger has accepted its hook results.

Document that integration in the shared workspace checkout also holds its
existing `dev-session-tracking.lock` across the short final check, merge/hooks,
push and remote proof. Tracking writers keep using only that short lock; ordinary
feature work and independent bare-repository target worktrees remain outside it.
State a consistent lock order and keep long preparation, CI and bookkeeping
outside the merge claim. This is reuse of existing exclusion, not a request for
broader durable claims. Distinguish the shared checkout's preservation of
unrelated dirty paths from the clean disposable-target requirement.

The new Git fixtures use isolated target worktrees, so they do not cover this
shared-master interaction. A small disposable barrier check can prove that a
tracking writer cannot enter that short merge section while feature work remains
available. I established the gap by source/procedure inspection, not by running
a race reproduction.

## Other conclusions and verification limits

The four lanes were reviewed directly. Independent edits, commits, rebases,
dependency updates and feature pushes remain ordinary Git operations. The new
fixtures demonstrate them while another claim is held or waiting, and demonstrate
release before stale-preparation repair and post-push cleanup. The signed fixture
keeps configuration/plugin signature checks enabled and explicitly distinguishes
Git's zero exit after a failed post-merge hook from successful publication.
Trust repair remains session-owned. I found no need for a coordinator trust
adapter, command wrapper, cloned repository or new enforcement layer.

Machine-only reservations remain separate and can persist through activation and
live review. Site guidance preserves matching module/application selection and
system-before-application order. Existing claims, notifications, lifecycle guards,
retained operations and recovery formats are unchanged. The new instruction
applies through the existing normal-lead reconciliation/recovery paths; retained
role instructions remain intact. M1 identifies the missing parallel consumer.

The packet reports Ruby claims 23 tests / 120 assertions, focused Go policy checks,
the final composed deployment checker and configuration commit hooks passing.
I inspected their changed tests and implementation, compared all final artifacts
and lock nodes, and ran the complete-range whitespace checks successfully. I did
not run test suites, long builds, deployment, session mutations or nested agents.
The signed Overcommit fixture and final packaged/full checks remain the lead's
post-review verification. Their success is not asserted here.

## Whole-branch history, pins and migrations

| Repository | Base | Reviewed head | Complete series, oldest first |
| --- | --- | --- | --- |
| dev-workspace | `52dcd471186ef874c5c93f4133744195d4815454` | `caeed41803cedc6570fdf56b43ee4ef69e97d4e9` | `caeed418` |
| workspace | `a54b163c2766101ce2c11be1ba474959adab7496` | `9bf9cb6b6206b439d58719cb35addadfcde81509` | `cf3b259d`, `9bf9cb6b` |
| vpsfree-cz-configuration | `d5c95e9315fb62cf38a172b303527c6553d752ba` | `a35ac6475a819f22017e79f2d832d23fae24787d` | `9a31f946`, `a35ac647` |

All submitted HEADs and complete series match `merge-only-inventory.json`.
Each recorded final diff matches the Git comparison byte for byte and its recorded
SHA-256. The branches were clean at initial inspection; runtime remediation for
M1 appeared during review and is explicitly excluded from these commit conclusions.
Workspace and configuration remained clean at the final inventory check.

The new series contain one coherent runtime policy/docs/test change, workspace
rules plus a separate pin, and site operations guidance plus its generated pin.
No obsolete unmerged implementation or fixup series remains. Previous coordinator
work is merged history and must not be consolidated into this follow-up. Newer
default-branch citation/host content is preserved by the supplied bases.

There are no repeated update streams within the new branches. Each consumer has
one final runtime selection. Both select `caeed41803cedc6570fdf56b43ee4ef69e97d4e9`
with `sha256-K9A0Otx+dV3aSasFPzPqGgMyALX0x5vq5aEhCfyqvtg=`. Only workspace's
`dev-workspace` and configuration's `devWorkspace` lock nodes changed. The direct
nested override, extension `767dfd587e346168e1443e65ccdb67ce748f3fe3`, sibling
inputs and follows remain unchanged. Configuration retains its generated message.
The same consolidation must be preserved when applying the review corrections.

**No migrations.** The submitted delta changes no persisted format, claim API,
package capability or session schema. There is no new migration version to trace
through merge, release, deployment or external consumption. Rollback retains
state readability but would restore the older instruction semantics.

Reviewer: retained independent `/root/claims_final_review`, `gpt-6-astra` / `xhigh`;
all four lanes; unchanged null-roster fallback from installed catalog
`ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376`.

Phase: review complete. Completed: committed-range inspection, consumer/history
checks and migration conclusion. Remaining: reconcile M1/M2, consolidate final
pins, run longer verification, then authorized deployment/integration and live
acceptance. Parent owns implementation, tracking, acceptance and the existing
authorization; this report grants no additional operation scope.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-20-coordinator-command-wrappers/
