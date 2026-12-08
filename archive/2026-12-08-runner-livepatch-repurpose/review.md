# Independent final review

Reviewer0 reported final review on 2026-12-08, retained model `gpt-6.1-sol`,
effort xhigh, read-only and independent. Session identity verified. Risk high
because activation changes persistent GitHub registration on a live runner.
Lanes: general, architecture/repetition, scope/proportionality, risk/compatibility.
No nested agents or runtime mutations. This record preserves the report supplied
through the session's reporting transport; lead saved it without modifying source.

## Findings and disposition

- Important, risk: rollout's DELETE of old ID12459 could delete the successfully
  repurposed runner because replacement can retain its ID/name. Remove obsolete
  deletion instruction. Owner removed it; lead inspected removal. Resolved.
- Advisory, risk: stock GetAgentsAsync(name) searches all pools before replacement
  into selected pool. Correct wording, exact-FQDN uniqueness assumption and
  ID-retention caution. Owner corrected; lead inspected. Resolved.

No configuration-source findings. No Blocking or unresolved Important findings.
Final source review passes; proceed to required targeted build, then authorized
deployment and integration gates. This does not claim deployment succeeded.
Narrow operational text corrections need no review rerun.

## Scope and whole history

Reviewed `git@github.com:vpsfreecz/vpsadminos-org-configuration.git`, branch
`2026-12-08-runner-livepatch-repurpose`, complete base
`2ddbd78421772bdf0ae793f64ec609876ba26711` through head
`121793fecde95ab4f4a01d36b88558d158f1cebd`. Independently inspected complete
series, merge base and final diff: one commit, one file, five added lines. No
obsolete unmerged history, follow-up fixes, abandoned compatibility paths,
migrations or transitional migrations remain. No repeated dependency/channel/
input/generated update streams; no consolidation or migration provenance needed.

Smallest conventional solution: follow AMD runners4/6, noDefaultLabels=true and
extraLabels=[intel-kvm], preserving name/group/stateVersion/imports/shared
behavior. Qualification selects group vpsAdminOS runners plus intel-kvm;
inspected general vpsAdminOS/vpsAdmin jobs require self-hosted. No workflow,
container recreation, pin, shared module or new subsystem warranted. Delivered
scope/milestones show no unnecessary growth; active working time not independently
known (team initialization around 19:38 UTC, source commit around 19:53 UTC).

## Correctness, architecture and transition

Reviewer inspected adjacent/shared config, effective-option evidence, pinned
nixpkgs module and stock Runner2.338.2. Module fingerprints labels, clears local
registration on change, configures --labels intel-kvm and --no-default-labels.
Replacement clears existing labels before applying requested set. Name/group
unchanged; no new duplication, abstraction or cross-project interface.

Stock CommandSettings accepts ACTIONS_RUNNER_INPUT_REPLACE=true. One nonsecret
runtime drop-in for first registration is reasonable with stopped-service/current
system preconditions, exact-name uniqueness assumption, selected-pool/name proof,
immediate drop-in removal and stopped-service recovery. Rollback restores general
CI config, so keep service stopped until deliberately reconciled. Preserve /ci
evidence and recovery roots.

## Verification and identity limits

Accepted final-head owner evidence: Nixfmt/Overcommit hooks, confctl buildPlan/
toplevel, effective projection all passed. Effective name/group/enabled/default
label/custom label/replace/stateVersion values match intent. Projection and
confctl produce same final drv:
`/nix/store/i46mws43vfd4zkiqj4hd784a7pba9r1a-nixos-system-gh-runner5-26.05.20261205.3c1b4ae.drv`.
Reviewer independently inspected history/diff/source semantics/whitespace, did
not duplicate tests or build.

Existing confctl unsuffixed lock-node bug affects revision metadata, including
generation.inputs_info and /etc/confctl/inputs-info.json. Actual input selection
uses flake objects/outPaths; container consumes correct logical input name. No
wrong-source selection/activation defect found for target. Bind rollout to actual
drv/output and complete source/input graph, not displayed revision metadata; no
confctl repair belongs here.

Remaining deployment checks: build/copy/exact live output, current/profile paths,
token validity, registration/listener readiness and drop-in removal. Org API
unavailable; do not claim remote labels/duplicate inventory verified. Generated
arguments, persisted registration/config and stock replacement provide bounded
evidence. Real Intel qualification would additionally prove functional VM behavior;
KVM access alone does not. Limits explicit.

## Documentation placement

Appropriate: source comment owns durable routing rationale, AMD convention;
configs/gh-runner/README.md remains reusable cleanup/evidence guide, unchanged.
No root README/new bundle useful for two existing options. Design/review packet
own session design/verification; rollout owns execution/preconditions/partial
failure/rollback. Prepared/executed claims distinguished. No move, broken prior
entry point, upgrade retirement or preservation loss. Operational inaccuracies
corrected; no broader product documentation needed.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-runner-livepatch-repurpose/).
