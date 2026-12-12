# Session-creation availability follow-up review

**One Important finding remains: the replacement payload guard does not cover
all retained preparation and admission paths.** Address R5, or record an explicit
decision about the affected supported paths, before longer verification and
selection. No new finding was identified in the naming fallback or consumer pins.
This report preserves and supplements the two earlier claims reviews.

## R5 — Important: complete the new collection exclusion boundary

General and risk/compatibility lanes. Introduced by the collection lock change in
`e0b4abb7311fec2a4f594b069d71a2b5b1ae4e2d`; reviewed at runtime
`63f08f42bff243b8059999d607325c34bd778e75`.

`libexec/workspace-coordination-host.rb:294` changes collection's generation
lock from exclusive to shared. The new exclusive preparation lock now supplies
the exclusion that used to come from that generation lock. Ordinary
`coordination_prepare`, direct profile-artifact preparation and new resource
grants take its shared side, but these retained paths still bypass it:

1. **Candidate preparation publication**
   (`libexec/workspace-coordination-host.rb:378`, particularly lines 384–394)
   retains a checkout, publishes its artifact/root and registers its snapshot
   under shared generation/session admission alone. It does not call either
   newly guarded preparation wrapper. The collector's process fallback also
   does not recognize `candidate-prepare`: at
   `libexec/workspace-coordination-gc.rb:164`, it matches the exact arguments
   `prepare` and `coordination-bootstrap`.

   A concrete permitted interleaving is a sweep planning removal of a finished
   checkout for revision H, while candidate preparation reuses that same
   `sources/H/checkout`. After the candidate has validated/read it and published
   metadata, the sweep can remove it. `Retention#register` takes the retention
   mutex only at the end, so it waits behind the sweep and can then publish a
   fresh preparation whose source was just removed. Collection's saved metadata
   and ledger revision checks do not observe that artifact publication. The
   former exclusive generation lock excluded this overlap during the candidate
   publication block. This affects the supported candidate/retained-reservation
   recovery path; it does not require inventing a new compatibility contract.

2. **Legacy scheduler admission**
   (`libexec/workspace-coordination.rb:1357`, called under shared admission at
   `libexec/workspace-coordination-host.rb:694`) can claim a retained job while
   collection holds the exclusive preparation guard. `Engine#claim` does not
   take that guard. Thus a queued legacy job can obtain its common-Git resource
   and start after the sweep's last ledger-revision check, while the collector
   removes another finished worktree in that same common repository.
   `Collector#git_resource_busy?` reads legacy jobs from its saved `@ledger`
   (`libexec/workspace-coordination-gc.rb:564`); unlike new claims, it cannot see
   that newly claimed job. The subsequent revision check stops later actions,
   not the deletion already admitted. This reopens precisely the grant/deletion
   overlap that the new-claim guard at
   `libexec/workspace-coordination-claims.rb:159` is intended to prevent.

Apply the same payload exclusion to retained candidate publication and legacy
grant admission, retaining the established generation/ledger lock ordering and
nonblocking scheduler behavior. Check the other retained publication entry
points while making that narrow correction. No new state format, session adapter,
executor or compatibility registry is needed.

Add focused disposable concurrency cases that hold collection's guard while
attempting candidate payload publication and a retained legacy grant. Also pause
collection after its final admission check and verify that neither path can
enter before removal finishes. Existing new-claim and ordinary-preparation tests
do not exercise these callers. These findings are based on the inspected call
paths and lock ordering; I did not execute a race reproduction.

## Other lane conclusions

The split between shared generation admission and payload exclusion is a
proportionate response to the reported creation outage. Session creation can
share the collection generation lock, while package activation still requires
exclusive generation admission. The inspected new-claim paths queue immediately
or skip a busy collection guard without blocking the coordinator. Existing held
claims, retention records and integration/notification exclusions are preserved.
R5 concerns incomplete coverage of that design, not a need for a broader system.

Production naming remains owned by the portal's private utility adapter. Missing
runtime/socket, utility errors and invalid output return a neutral
`development-session` result through the existing reservation path. The naming
budget includes the semaphore queue, parent cancellation is checked before
fallback, and the ordinary conversation socket is not adopted. Provider/settings
validation remains authoritative. The fallback changes neither the accepted
prompt/uploads/settings nor replay identity, and collision suffixing remains
under the existing creation locks. Existing diagnostic outcome values remain
readable by predecessor preparation readers; there is no new outcome schema.

The generic runtime owns these behaviors. The workspace adds verification
requirements and selects its nested runtime; configuration selects the matching
host module and retains system-before-application deployment guidance. The two
reported availability incidents justify the separate collection and naming
commits. The changes do not add command wrappers, migrate sessions or require
settling another session's records. The previous claims/legacy ownership boundary
and original R1–R4 dispositions remain applicable.

The runtime operations and preparation guides explain the intended behavior.
The new workspace verification guidance correctly requires disposable state,
concurrent collection/creation, naming failure handling and post-selection
conversation continuity. Its preparation-exclusion acceptance needs the R5
coverage before it can be considered satisfied.

## Complete final history, pins and migration lineage

I checked the complete series and final diff artifacts against Git, not only the
latest commit. All inventory heads matched, all three final diff artifacts matched
their actual base-to-head comparisons byte for byte, and the tracked worktrees
were clean.

| Repository | Base | Reviewed head | Complete series, oldest first |
| --- | --- | --- | --- |
| dev-workspace | `74ff349efc9238922a63a47af815504c305c9838` | `63f08f42bff243b8059999d607325c34bd778e75` | `2ae541c8`, `e0b4abb7`, `63f08f42` |
| workspace | `9439f4c5569997f465e51be2fb9459e4afd3e304` | `c081c5ee6e61861717d7b888252776b83f126928` | `a0c87119`, `a8be348b`, `ddc21a5d`, `c081c5ee` |
| vpsfree-cz-configuration | `b748fb08c3f5aac12b302414cc45936f663d1cbd` | `36e4d1811517280219886bf4d71ae9eeca36d308` | `2f903442`, `36e4d181` |

The whole-branch history is coherent. Original claim remediations remain folded
into the claims feature; the two availability corrections have independent
reported triggers. No superseded executable wrapper implementation, abandoned
claim schema or obsolete fixup series remains. The unchanged shared-master
tracking checkpoint `a0c87119` contains historical evidence, not an alternative
runtime implementation.

Repeated runtime pin streams remain consolidated into one final update per
consumer: workspace `c081c5ee` and generated configuration `36e4d181`. No
intermediate pin is retained. Both select
`63f08f42bff243b8059999d607325c34bd778e75` with
`sha256-+og9Sy+JhLADCIi9wSMSurjOzXK90lndsRnzGDx9nfE=`.
Structural lock comparison found only workspace's `dev-workspace` node and
configuration's `devWorkspace` node changed. The direct nested URL, extension
`767dfd587e346168e1443e65ccdb67ce748f3fe3`, sibling inputs and follows are preserved.
The configuration commit retains its generated changelog.

**No migrations.** Claims schema 1 remains a separate additive store and package
capability. The new corrections do not change legacy ledger, snapshot,
preparation or lifecycle formats. There is no migration lineage through an
abandoned branch iteration. The packet reports these feature revisions as
unmerged, unreleased, unselected, undeployed and not externally consumed; I made
no live deployment probe.

## Verification and remaining work

The packet reports claims 21 tests / 99 assertions, selected collector tests
9 / 54, actual host admission 1 / 4, focused Go creation/naming/preparation checks
in 10.56 seconds, naming launcher checks in 0.537 seconds, matching deployment
contract and generated-pin hooks. I inspected the changed tests, source,
documentation, history and lock graphs, and the focused whitespace check passed.
I did not rerun test suites, deploy, mutate sessions, edit source or delegate.

After R5 is reconciled, the lead still owns final-head packaged verification,
authorized system/application rollout, live collection/creation and naming
acceptance, conversation continuity, and removal of the temporary runtime-only
collection mask. No default-branch integration is authorized by this report.
Preserve predecessor-owned rollout records and the user's other session.

Reviewer: retained independent `/root/claims_final_review`,
`gpt-6-astra` / `xhigh`, all four lanes, using the previously selected installed
review-purpose fallback and catalog
`ffaf9deb97720995ad1d662badae7645eba1fede5068eef529c9024efa7e7376`.

Phase checklist: review complete; naming, history and pins assessed; R5 unresolved;
long verification and rollout pending; next action is the lead's narrow guard
correction and focused verification.
