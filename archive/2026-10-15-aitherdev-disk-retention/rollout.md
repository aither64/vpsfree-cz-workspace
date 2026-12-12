# Aitherdev retention rollout

Approved scope: user requested “Implement the plan” and “you can deploy aitherdev
using vpsfree-cz-configuration on your own”. Covers aitherdev system switch and
matching application profile activation, without reboot. No default-branch
integration was initially authorized. The later user direction “when you'll get
the reservation, you have deploy and merge approval, then release it” now covers
this initiative's three master targets (`dev-workspace`, configuration and
workspace), conditional on our reservation being granted. Deploy, verify,
integrate through ordinary jobs, then finish/release using exact final proofs.
Do not archive, delete the initiative, remove feature refs or reboot.

Exact independently reviewed sources:

- dev-workspace 2deb7d73a124dafa3d57b430ae7aeaa76429f4d1
- configuration e93bd9d61555e7f8e6211d144f812d823c54e6b1
- workspace de2aab8f0eaa339b541d01c1416a16d6633ea1a8

Review: review.md and review-remediation.md. New bookkeeping is additive; old
ledger/artifact formats retained. No migrations. Deleted disposable data is not
recoverable through software rollback.

Longer verification: fresh Luna/low watcher owns verify-retention.sh and runtime
CI run 38771321630. Authoritative completion comes from per-command status files
and workflow conclusion, not log silence.

Activation must use native prepared machine_activate followed by profile_activate
under this exact session’s reservation for vpsfree:aitherdev. Current holder is
2026-10-14-i-d-like-the-dev-workspace (deployed_review), with another queued
reservation. Do not bypass or release another initiative’s ownership.

Pre-deployment cleanup is separate authorized administration, not configuration
activation: two retired ndns test trees removed (28.8 GiB); reviewed helper
preview selects 11 additional terminal inactive tests and 19 old profile
generations. Preserve managed runtime package history. KB guests all exited
after native stop, but socket cleanup refused; private data is preserved for
manual retirement. Confctl rewrite fixtures and old .osvm-qemu data untouched.

Prepared request IDs, snapshots, approvals, reservations, results and post-switch
checks will be recorded here when available. No activation has occurred yet.

Host helper apply completed: 11 test trees/root registrations removed and 19
old profile generations pruned, no errors. Available bytes observed afterward:
139,235,176,448. Concurrent builds/background GC prevent attributing the net
change solely to this command. Exact two-directory reclamation remains 28.8 GiB.

Configuration final head updated only for the /tmp test fixture correction;
production code/pins match the independently reviewed version. Packaged check
passes. Rebuild from final e93bd9d6 is required because confctl embeds self.rev.
Runtime and workspace package/CI evidence remains exact and reusable.

Live collector preview guard: this initiative created runtime mask
/run/user/1000/systemd/user/workspace-coordination-gc.service through systemctl
after verifying no override existed and unit LoadState=not-found. The selected
predecessor has no automatic collector, so this does not affect its behavior.
After native profile selection, run installed coordination gc --dry-run --json,
inspect references/actions, apply, then systemctl --user unmask --runtime
workspace-coordination-gc.service. Preserve the mask if preview exposes a fault.
The initiating external conversation owns these steps; management root must not
duplicate administration without a later explicit assignment.

Native batch admitted with exact snapshot approvals. Reservation
c5f45df7-fb17-4aff-b6ef-7d1b277c28f3 (owner
10e2b64a-6df3-45f2-9772-5298d655f811). System job
3fb4d0ab-dd92-449c-9809-08fa102addf4; profile job
8d7fc8aa-0bcf-48c2-a5e6-13b08ba9548b depends on it.
Machine snapshot sha256:30c121ea67f02398ea5949d3d6f071e749f7e7147b7606f25d645626136cc47d;
profile snapshot sha256:6a50dce3080f1c96c6fa788f346fcff50544c9a0197ead570591ece6a7a05afa.
Candidate application /nix/store/1dgfq5qa9n8ii2aap8ija6shyzsgx63a-dev-workspace-0.2.0.
Keep review.md and pre-deployment-verification.json frozen: their hashes are
sealed into both submitted snapshots. State/rollout updates remain safe.

At 20:36:35 UTC the first holder released aitherdev. The earlier queued
`2026-10-14-session-slug-quality` reservation now holds it (ledger 799).
Our system job is revision 3, still waiting_resource; profile remains
waiting_dependency and our reservation remains requested. The selected profile
has advanced to `/nix/store/mng4ibsyn17yihqgms6l8y3znkl7j2mz-dev-workspace-0.2.0`.
Existing prepared-generation identities therefore require fresh preparation
before activation can succeed. Preserve the original snapshots and evidence.

Refresh candidates published while waiting:

- Runtime 94b414e950c00fea28dde02ea85f75a5ee8346d8 over 8cb1c0e5.
- Configuration 58da362ee65cdb6f6f751181528c59a36d9b3be2 over 228ec563.
- Workspace 84c0c6601059d1b5af4858a253f0972e7c7a0387 over 9cc85f8e.

Retention code and policy rebases are clean and patch-equivalent. Superseded
pins were removed and regenerated through the ordinary channel/nested-input
commands; each consumer retains one final update. Focused quick checks pass
(16 GC tests / 64 assertions; 12 host tests; deployment contract; diff checks).
Configuration hooks pass. Runtime CI 38804083462 passes at 94b414e9.
Original reviewed refs and evidence remain retained. The next holder may advance
the baseline again, so defer final composition review, package/system builds
and snapshot refresh until it settles. Current jobs still seal original sources;
refresh them through ordinary native commands before they can execute.

Our reservation was granted at 21:25:46 UTC (ledger 867), revision 2, state held.
Original machine attempt f46c4bf0-9e4f-4956-b9a5-6aa2eabb2058 returned
baseline_changed before activation because the selected catalog changed.
No mutation needs replay or uncertain-effect reconciliation.

Settled final source ranges are recorded in settled-heads.json and
*-settled-series.txt / *-settled.diff / *-settled-range-diff.txt. Native comparisons
are captured. Runtime 2370232f, configuration 177fb8ab and workspace 5d77c184
are published; patches are unchanged and each consumer has one regenerated pin.
GC 16/64, host tests 12, diff checks, configuration hooks and deployment contract
pass. Same reviewer is checking final composition under review-settled-packet.md.
New package/system batch and CI 38809866768 must pass before snapshot refresh.

Predecessor live identities:
- System and system profile: /nix/store/pwcx8cz09xpxaxzrnki3sj711h0lksvm-nixos-system-aitherdev-26.05.20261013.a033e66
- Application: /nix/store/acndpv1l8y18bil6psc8k8fa8d7z5hsl-dev-workspace-0.2.0
- Runtime GC mask remains /dev/null; unmask after installed live preview/apply.

Settled review accepted with no new required findings (review-settled.md), followed
by fresh Luna/low verification batch: all package/deployment/host/system checks
exit 0; runtime CI 38809866768 passes at 2370232f. No local kernel compilation.
Frozen review-settled.md and verification-settled.json now supply preparation.
Profile snapshot sha256:78468ab62662272ca936d499bc5f8532fea8fb6c9573652015f797eda5bff921
uses candidate /nix/store/7gr1y56cc22yk6ciy01l4gwk21kpvxs2-dev-workspace-0.2.0;
new approval baac2000-917b-445f-baab-08130b7c18b3 refreshed the original profile
job, preserving its system dependency. Initial final machine preparation failed
on retained checkout hook gems before a snapshot; pinned nix develop + bundle
install + ordinary checkout repaired it without bypass. Exact retry is running,
with all failure/repair/retry logs retained. Fresh activation_watch observes it
and the original jobs; implementation remains with the initiating conversation.

Final machine snapshot sha256:3a63e4b98225d96a63a1d8e848a999a77fc585a0051c2f16ac94c9c1681e5206
uses current selected catalog adapter, rooted environment fksawdg6 and system
/nix/store/sxzpx5xhzhxavyn0cwrnmzkfbim1hc8c-nixos-system-aitherdev-26.05.20261013.a033e66.
All source/coverage/artifact/evidence identities were inspected. Approval
71364c76-557d-49d2-a833-50c97436b894 refreshed the original system job. Both original
jobs succeeded at ledger 886. System attempt 93ffb108-7a1e-4012-97f1-4b9285f21ad0
applied; profile candidate 7gr1y56c verified, token
567f10f39685496772e39435ec60fe55c073a284f90bb8399b102666f5870ca3.
Reservation remains deployed_review. Launcher/backup and both timers verified;
no failed units, portal/router/coordinator/Codex/tmux running. Installed live GC
preview running with the rollout's temporary mask retained. Integration request
d818507e-4525-46ef-a5ca-81e9d70cf3b6 is prepared but not submitted yet.

Installed live GC dry-run passed with retry=false: 85 collectible retired
worktrees and 701 roots. Path/common-Git identities and protected final source
heads were inspected; live references and unknown roots are retained. Eligible
payload allocation measured before deletion: 42259800064 bytes.
Native apply is running; mask remains until successful result inspection.

Native apply completed exit0, retry=false: 85 retired worktrees and 701 roots
removed. All removed paths are gone. Measured removed allocation is
42,259,800,064 bytes (39.4 GiB), additional to the earlier 28.8 GiB ndns cleanup.
Live work/preparations (36 payloads), live roots and 12 unknown roots preserved.
The rollout's exact /dev/null runtime mask was verified and removed. Direct
systemctl start returned not-found because collection is a scheduler-created
transient unit; await its next dispatch for automatic-service verification.
The initial local sudo start could not authenticate noninteractively; root SSH
through the existing machine target is used for the normal locked cleanup/GC.
Pre-merge inspection confirms all three full histories/diffs exactly match the
independent final review, with unchanged upstream bases and no migrations.
Merge-only driver d818507e-4525-46ef-a5ca-81e9d70cf3b6 launched through native commands.

Integration first invocation stopped exit75 before submitting jobs: another
initiative's tracking-only commit 77bfc407 advanced workspace master, and the
pin-only recipe rebuilt the pin while omitting this branch's reviewed policy
file. Its complete-file verifier correctly refused. In the exact owned scratch
checkout, retained the rejected pin ref, replayed the unchanged reviewed policy
and generated pin as two logical commits over 77bfc407. New candidate ac19d7ce
preserves one final pin; no source behavior or inputs changed. Installed recipe
verification passes; merge-tree reconstruction exactly matches the reviewed
patch over tracking-only incoming changes. Evidence: workspace-recovered-* and
workspace-refresh-verifier.json. This uses the existing certified-equivalence
exception to retain original independent review; no product code or recipe was
changed. Same driver resumed with its original journal and request identities.

Automatic coordination GC was successfully dispatched by the scheduler after
unmasking at 23:54:22 local time; it deferred collection for active preparation
(retry=true), correctly preserving the integration. Normal locked root system
cleanup/GC was started via existing root SSH and is being observed separately.

Final native integration run completed at 22:00:20 UTC. All three merges succeeded:
runtime2370232f, configuration177fb8ab, workspaceac19d7ce. Original feature refs
remain retained. Driver published tracking checkpoint453932593b64a284606c6f34e78d63cc8dfa534b.
The system cleanup journal reports six store paths deleted, 1.5 GiB freed; exit0.

Finish request c6dc189f-70f0-45e8-97fb-922f247ca4fb declared deployment/review
complete with checksummed acceptance and certified workspace lineage. It passed
exit0: reservation c5f45df7-fb17-4aff-b6ef-7d1b277c28f3 released at revision5.
Final native ledger924 confirms all five jobs succeeded. Available bytes observed
176,631,320,576 (about165 GiB). Runtime GC mask absent; system/application identities
unchanged since accepted deployment. No archive/delete/reboot, feature refs retained.
See acceptance-settled.json, release-workspace-equivalence.json,
finish-reservation-result.json, released-status.json and final-observation.json.
