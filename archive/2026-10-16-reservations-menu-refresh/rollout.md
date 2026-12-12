# Reservations menu deployment to aitherdev

## Final verified outcome

Completed at 2026-10-16 19:00:06 UTC. User explicitly authorized merging all three
affected branches to master and releasing aitherdev. Integration run
5410b72b-07d4-4a54-90c4-7ed50f134c71 is complete; reservation
340a034c-4dc3-473f-af80-3a25344beb19 is released, revision 7.

Final integrated sources: runtime a6d1be855e8941a4d96edb3063c622cb0baedf97;
workspace 7de36b7a0818fcc691238e06ef4b3ccdf981cab7; configuration
12c32c68e71196617ef607f1eb6bef264b716797. The exact final branch diffs equal the
independently reviewed diffs. Each series has one commit and no migrations.

Final system job 657a3be8-81d6-4774-b35e-82fae62ba3c0 and dependent application
job 13ce8736-fba9-4dc0-9486-db399b1ed7b3 both succeeded. At native completion:

- Running system and system profile: /nix/store/68ip4lbyhkbhncgxr6rn6i4sgxrqs7hv-nixos-system-aitherdev-26.05.20261015.26f4107.
- Workspace application: /nix/store/ghcfvc0v2610dw2vy4b48by8lh2yzb4x-dev-workspace-0.2.0.
- Application profile token: 7b3c6547417b79f512f1a8aaf09f2b0c86a7066cdfbae3e7bcf6b8686e64ff30.

Actual served coordination.js v5 matched reviewed bytes. Live browser acceptance
passed with Reservations (1), Codex selected, and continued polling. Managed
DeepSeek schema validation, native executable hash and isolated strict-config
provider acceptance passed. Codex remains 0.163.0; no reboot was performed.

Native finish verified every exact owned head against freshly fetched master,
all unowned deployed inputs, certified workspace replacement lineage and live
system/profile identities. All owned jobs succeeded and all notifications are
delivered. Proof: final-coordination-status.json; operation summary/result and
equivalence receipts: integration/5410b72b-07d4-4a54-90c4-7ed50f134c71/.

A rejected completion payload had object-form evidence where native finish needs
a text reference. Only the never-accepted cached evidence field was normalized
under locks, preserving its path/hash, original request ID and all proofs.
No ledger was edited and no activation replayed. The same stable integration run
then finished normally. Audit: completion-evidence-format-recovery.json.

Session, feature refs and recovery evidence remain. Other sessions may use the
released machine; these native receipts identify this rollout independently of
later live package selection.

## Earlier rollout checkpoints

The following records describe the sequence before final integration and release.


## Authorized scope

User requested implementation of the accepted plan and stated aitherdev can be
deployed through vpsfree-cz-configuration. Applies to a no-reboot system switch
and workspace application profile activation. No default-branch integration
authorized.

## Reviewed sources

- Runtime: d6514f972b8376083b61b21fc3c483dc7f3a637c (base 2b22de8d).
- Configuration: 0c72c3eeabdbec8591a6f3147d66cf90c7c75961 (base ae98e9db).
- Workspace: adf87dd784494abe382d2988324d3cdea6a91706 (pin patch from e61fb0bc,
  proven equivalent over coordination-only master 52dc0984).
- Final independent review: review.md; no Blocking/Important findings.
- Matched lock deployment checker passed. No migrations or state format changes.

## Ordered execution

Build composed workspace application and exact configuration generation. Prepare
system and profile through prepare-deployment.sh, retaining exact snapshot JSON.
Record real user direction in approvals bound to those snapshots. Reserve
vpsfree:aitherdev with all three registered integration obligations. Submit
machine_activate, then profile_activate dependent on the system job. The adapter
owns dry activation and receipt-verified no-reboot switch. Never bypass claims
or reservations. A changed baseline requires refresh and applicable checks.

Activation has not happened. Do not infer outcome from these prepared steps.

## Acceptance and recovery

Verify system/profile identities, served coordination asset v5, and portal access.
Run live-menu-smoke.cjs using a read-only local socket proxy in Chromium, with
Codex selected. It compares the menu against the exact holder summary, observes
another polling interval without opening Reservations, then opens cached details.
Save compact JSON and screenshot as evidence. It blocks browser POST requests.

Retain the machine reservation during feedback. On uncertainty inspect the
original attempt, phase and result receipts and reconcile through the selected
coordinator. Never replay an uncertain activation. Profile recovery is forward
to the admitted package or a reviewed compatible successor. Preserve recovery
roots and journals. Do not release before exact final integration proofs and
explicit deployment/review completion.

## Actual outcome

Both reviewed builds passed and exact runtime CI38913824480 passed. Application
candidate msjqfzp1hwlfaxslk5ybzp0fs07p1la5 and configuration toplevel
syb0p29h6hlx03dqza7342flis2958jy built successfully; exact generation metadata
in configuration-generation.json. System snapshot prepared successfully
(fae205fa28ce290fcb5f9c5f1d19a107c604da6bdcc7ac8951a0922755546484).
Profile preparation refuses unfinished archive + archive-cleanup for another
session, 2026-10-12-streamline-vpsadminos-config-imports. No system/profile
activation, deployment approval or reservation was submitted. Those lifecycle
files still exist at the final read-only check.

Isolated Chromium acceptance passed exit0 against the current real template/API
with only the reviewed local coordination asset substituted in the browser;
result in candidate-browser-result.json. This is candidate verification, not a
claim that the server serves the new asset.

After that session's owner settles its archive recovery, reread selected runtime
and configuration baseline, finish snapshot preparation and refresh any changed
head/artifact evidence. Submit the already-authorized no-reboot system/profile
deployment through the retained coordinator. Preserve both original snapshots
and logs. Integration remains separately unapproved.

## Resumed rollout after archive repair

Archive/cleanup blocker cleared on user instruction to proceed. Re-read selected
package and native status: Codex0.163 rollout is now deployed with its review
reservation still held. Preserve deployed runtime3c57e2e, codex-web a0561fad,
workspacea158608e and config107255f8 rather than selecting the old0.160 package.
Runtime fix cleanly rebased asa6d1be85; own generated pins regenerated as
workspace19cc0649 and config45ad5e7b. Focused checks and composition checker
passed. New independent composition review precedes longer rebuild. Queue
authorized activation after fresh preparation; do not bypass existing holder.

Composition review completed with no Blocking/Important findings across all four
lanes. Current final sources are runtime a6d1be855e8941a4d96edb3063c622cb0baedf97,
workspace 19cc0649f7743c3801fc02433e096b6c9020ab73 and configuration
45ad5e7b84f3bb8662f575e4834585d275110a02. Previous preparation files preserved
under pre-codex-refresh-*; fresh requests bind composition-review.md.

Refreshed application/config builds and runtime CI run 38930134210 passed. Fresh
preparation succeeded (104 seconds): system a4e157f4, profile 72e75166. Candidate
application xlz6f7ab4rqam1cr9cpfh6pq0v0skdyp. Lead submitted approved deployment
batch 5045a72d-9afd-4313-962d-1b9f8e1ea818 under reservation
340a034c-4dc3-473f-af80-3a25344beb19: system 78b91230-df1c-43c5-af89-98253c3dc510,
then profile e9ded906-98c1-45d4-9381-817371618cb8. Activation outcome is pending;
see deployment-status.json and deployment-watch.jsonl.

## Integrated frontier refresh

The previous owner completed integration and released aitherdev. Our system job
was admitted, then returned needs_refresh before activation because its prepared
source omitted newly integrated configuration coverage. Own reservation is held.
Clean consumer rebases now select workspace d1626521 and config 12c32c68, preserving
integrated aed7d507 DeepSeek changes; runtime remains a6d1be85. Each unmerged series
contains one commit. Same independent reviewer passed affected general/risk lanes
in frontier-review.md. Parent fallback owns the fresh build/preparation batch
because native utility sandbox could not access Nix daemon/network. No activation
occurred in these failed launch/validation attempts.
