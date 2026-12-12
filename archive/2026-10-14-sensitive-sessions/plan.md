# Sensitive sessions

Implement the approved conversation plan: immutable creation-time sensitivity for session records only, normal work/archive paths with local Git exclusions, visible portal badges, inherited forks/plans, journal-safe local archive/revive/delete, trusted agent instructions and coordinator compatibility. Project code retains normal Git workflows. No conversion of existing sessions.

Affected repositories: dev-workspace (runtime/portal/docs/tests), vpsfree-dev-workspace (handoff guidance), workspace (agent procedures). Documentation readers are operators and future maintainers; feature behavior belongs in runtime session/archive/portal docs, site policy in workspace procedures.

Compatibility: omit fields on ordinary sessions and preserve their identities. Sensitive metadata must survive retries, archive/revive and package transitions; older readers must refuse rather than strip it. Existing ownership, coordination fences and machine reservations remain authoritative. No database, guest/node protocol or configuration format change. Recovery restores a capable matching CLI/portal package; no coordinated node updates. Activation stays in the user profile.

Verification: focused Ruby/Go/browser tests, committed-deliverable independent review, then packaged checks using the verification watcher. Exercise ignored staging, interrupted lifecycle, inherited creation, local evidence and coordinator identity. All default-branch integration or deployment goes through prepare/approve/submit/status using actual user authorization. Merges need no reservation; authorized deployment requests aitherdev near readiness, retains reservation during review and uses finish after exact integration proofs. Implementation initially carried no merge/deploy authorization. The later deploy-first direction below authorizes aitherdev review deployment only.

## Deploy-first review

User direction: "don't merge yet, deploy aitherdev first for review". Prepare a matched runtime/application composition and configuration feature branch for aitherdev, using the reviewed published runtime and extension heads. Activate system contract then application profile through coordinator jobs under a deploy-first reservation, without reboot. Keep the reservation for user review and iterations. Do not merge any branch. Any newly required configuration/pin edits stay on this initiative's feature branches; perform review of final composition and verify deployment-contract checks before builds/activation. Preserve ordinary live state and recover forward through original jobs.

The initiative originally had tracking only. Its own idle notification conversation was established using the supported retained-tracking start path; do not adopt this external thread into private runtime metadata or borrow another owner. The initial notification-only prompt forbids edits, deployment, merges and team changes. Keep the parent as the active implementation/deployment coordinator in this conversation.

## UI refinement and final integration

Implement aligned sensitivity controls, main creation control below Starting team and above Options, read-only Sensitive: Yes/No in Settings, and compact index badges. No change to immutable sensitivity, storage, APIs or lifecycle. Verify desktop/mobile ordinary/sensitive active/archived views in disposable fixtures, independent review and final pin consolidation; deploy the fixes under existing aitherdev reservation.

Subsequent explicit user direction: "after you deploy these fixes, you can merge the changes and release aitherdev". After successful UI deployment and live checks, integrate the four initiative repositories dev-workspace, vpsfree-dev-workspace, workspace and vpsfree-cz-configuration into their configured master targets through coordinator jobs. Further user review pause is waived. Prove all exact final heads and deployed revisions (with independently reviewed replacement lineage for consolidated pins), settle jobs/deliveries, then coordination finish releases the machine. Do not archive, delete or stop the session.
