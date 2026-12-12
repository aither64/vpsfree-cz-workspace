# Aitherdev deployment and live acceptance

The authorized system and application rollout succeeded. The collection and naming availability corrections are selected and verified. Automatic collection is restored. The user's custom-named session was not renamed or edited. No default branch was integrated.

Selected runtime: fdb13f8381946347da6301218cdf591e98ca4693.
Application composition: 0dc25ef77fd38432653484b6e5fe2de39f6de362.
Configuration: 2d7e3550582765c416ea35c5623d08902199ce9e.
Final runtime branch: 2c29b8019f35f86563ef9725aba7073533eafe67, adding only a test synchronization correction after its selected fdb13f8 ancestor. One final runtime pin remains in each consumer; no migrations or superseded wrappers remain.

The live system and system profile both resolve to /nix/store/w7abv0qzz7xwv837wsvbq1f3bdd17w51-nixos-system-aitherdev-26.05.20261019.f3a73bc. The selected user profile and final application build root both resolve to /nix/store/i2q0yyjkyvd0x3qa3cy9jafr1jmgxc70-dev-workspace-0.2.0. Original prepared profile coverage binds the composition, runtime, unchanged extension 767dfd5 and codex-web 738b064a. The selected package installs the previously missing integration guide.

## Verification

- Final CI 39477256388 passed fast, browser/native creation and archive recovery at 2c29b80; the branch-only host job was skipped by its declared condition.
- Exact selected-runtime VM/browser acceptance with the corrected harness passed every scenario, finishing its test script in 1475.30s. Nix registered the complete output. Original capture was lost when its utility returned prematurely; recovered logs and the registration proof are retained without inventing an original client exit code.
- Actual signed Overcommit 0.73.0 fixture passed. Exact shell derivation and unchanged Ruby fixture/runtime inputs support its retained result, bound in claims-signed-fixture-input-receipt.json.
- Final exact configuration and application builds passed; no unexpected kernel build or cancellation occurred.
- Portal, router, coordinator, Codex and tmux are active. Codex PID 3387667 and tmux PID 435397 are unchanged. Internal health reports ok; authenticated HTTPS with the configured public CA returns 200 and renders the new-session form.
- The private naming helper completed an isolated ephemeral inference in 2102ms and unsubscribed its thread.
- During the ordinary automatic collector's shared generation lock, invalid creation input reached its normal 400 validation in 28ms, with the collector still holding the lock afterward. No session was created. The exact owned runtime mask was removed; the completed transient collection unit is inactive/not-found and no mask remains.
- Live repository claim d2e7b32c-bb82-4f2b-b4ee-e1a7b14783c5 held ownership, conflicting af685b3a-e43f-4549-acad-b06e64564f3e waited, then was granted after release. Native event 2b857c4f-fcce-2be5-05ee-e754e0d9bd6f was delivered to the retained owner. Both claims were released; exact acquire retries remain released. No Git mutation was performed by this acceptance check.

## Ownership and recovery

Actual authorization: “you can deploy aitherdev using vpsfree-cz-configuration and verify that it is working”. Both exact snapshots have separately recorded approvals; no reboot was requested or performed.

Managed thread: 01a15a2b-861b-7cf3-a819-bf815bd75167; ledger owner: 4b2c8f3c-1e37-4cf8-b1f5-82f9d332f371.
Machine reservation: 275bf75a-977f-487f-abac-38f37d0015f1, state deployed_review.
System job: 8825d1ec-febd-4df8-8a23-6c85202460fa; attempt 22c6f85a-d8bc-4279-8cd1-69990c100846, succeeded.
Profile job: f0ff8744-352f-4b9c-a847-7ece677b8a4d; attempt 98a42d2e-c631-4252-878b-b3aa4459dac4, succeeded, explicitly dependent on the system job.

Keep original snapshots, approvals, attempts, artifacts, roots and the reservation for review and forward recovery. New resource claims cannot release this predecessor reservation. Its normal completion still needs exact integration proofs and explicit deployment/review completion. No integration is authorized. Existing sessions use the new claims instructions directly; no per-session migration or command adapter was added.

Evidence: claims-final-live-status.json, claims-live-deployment-health.json, claims-live-collection-admission-result.json, claims-live-https-result.json, claims-live-naming-probe.log, claims-live-grant-and-notice-status.json, claims-browser-exact-result.json, claims-browser-final-ci-result.json, claims-corrected-build-results.json. Detailed prior work is in claims-verification-and-rollout-history.md.
