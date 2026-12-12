# Background handoff review reconciliation

Risk high: persisted coordination, owner/session/package admission and deployment.
Retained reviewer01a14580-69d7-74e3-8a8a-a2bc63d6f7d4 completed general,
architecture,scope,risk review at saved gpt-6-astra/xhigh/read-only. Actual native
turn context verified. Initial resume used wrong current CLI defaults; stopped,
excluded and retained in handoff-review-wrong-settings-* before correct same-thread
review. Frozen accepted report: handoff-review.md, exact originally reviewed
ranges in handoff-reviewed-heads.json.

Important: an already dispatched background worker could bypass retained
supervised/runnable state after abrupt supervisor exit. Lead applied exactly the
requested under-run-lock guard in run_background_locked, with a regression that
calls worker admission against supervised/runnable state, rejects preparation,
and proves unchanged jobs/journal. Focused checks4tests/41assertions pass.
Advisory: documented predecessor rollback ignores supervision; pause/settle such
runs before rollback where attached supervision is required.

These narrow direct requested corrections add only3 worker lines,21 test lines
and3 documentation lines after reviewedd6c8fae2. Final runtime27ffc68 includes
them folded into the owning last commit. Accepted under mandatory-change-review
step9, with no new design/contract or expanded boundary and no redundant reviewer
turn. All findings resolved. Independent whole-history conclusion: five logical
runtime commits, two consumer guide changes plus one final pin each, no obsolete
approaches/fixups/redundant streams, no migrations. Final mechanical pin refresh
preserves unchanged guide commits, extension767dfd58/library5daae414 and siblings.

Original reviewed ranges remain frozen. Final heads/diffs are handoff-final-heads.json
and handoff-final-REPO.diff. Shared target advanced only by the existing tracking
commit7c6a0378; publication proof handoff-tracking-publication.json. Workspace
integration requires the installed certified tracking-refresh proof, separate
from derivation-based verification reuse. No force/rewrite of master.

Full package/Ruby/host verification and exact final CI follow acceptance. Deploy
same reservation0057b2f2 through new ordinary system/profile jobs. Old zero-job
rund4e6e0ad remains retained; cancel only using reviewed no-submission interface.
Original saved user requests and successful jobs are never replayed. Rollback
requires schema2 and archive contracts, plus documented supervision restrictions.
