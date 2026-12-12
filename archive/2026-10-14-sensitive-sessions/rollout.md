# Aitherdev sensitive-session review deployment

User authorization: "don't merge yet, deploy aitherdev first for review".
Deploy-first, no reboot, no merges. Keep reservation through user UI review and
iterations. Use coordinator prepare/approve/reserve/submit/status and preserve
original attempts if interrupted.

Published selection: runtime 273a08cd99db9a271db14d4687856c5307dd4a98,
extension 3f0777ffb020b5d02c21c65ee7bcd46804768ff1, workspace
aab8b8268432a5bd4e8e6463ba0cef56d2439b06, configuration
e5c899e62c4d0e976ae70e9193ea4c15cfd0048c. Runtime feature rebased
patch-equivalently onto 92b2576; workspace policy rebased onto e3627ce7.
Retained notification-only root: 01a13c0a-f95b-7091-9733-002f33ea696f.

Deployment contract passes for matching runtime locks. Runtime changes retain
original independent review; rebase is patch-equivalent. New application and
configuration pin changes are mechanical exact dependency selections, so the
mandatory review content exemption applies. Workspace branch has one policy
commit plus one final composition commit; config has one pin commit. No repeated
update streams, obsolete pin commits or migrations. Existing final code review
and sensitive-state compatibility/forward recovery rules remain in effect.

Preparation builds and copies immutable artifacts outside claims. Machine job
performs dry activation then no-reboot switch; dependent profile job selects the
matching user application. Verify current-system/profile, candidate package,
portal badge/creation checkbox and continuity. Do not release reservation until
user review is complete and exact final integration is separately authorized
and proven. No private-state deletion or package rollback.

## Preparation result

Machine snapshot prepared successfully (exit 0):
sha256:8f048f4dbd5010b9cdc17a067ed42e61d63d90d23190e0afd1c2bac867ffd4a9.
Machine artifact: sha256:41f962bc8f2e0909cc5ef2475dc048cdbcfff7ca43c0034f6494da5f99317698.
Coverage includes configuration e5c899e6 and runtime 273a08cd. Expected running
and system profile identities were equal at preparation. Exact user approval
record: 33150916-a84a-44d0-b78f-96e7121500a6. No activation submitted.
Focused deployment-head verification passed (12/242 plus Go sensitive/preparation).
Application snapshot and runtime CI38629856051 pending.

## Activation submitted

Application preparation passed with matching Codex protocol and semantic
observation contracts (Codex 0.160.0). Candidate package:
/nix/store/3hvz0a558d9vwfp8p29mff34d57fgfh6-dev-workspace-0.2.0.
Profile snapshot sha256:10116458b401fe3097c282afe8e2c8c6c21570f6d9a6964dce89a5dd30402828.
Exact runtime CI38629856051 passed and logs are retained in deploy-ci.log/json.

Deploy-first aitherdev reservation: 93fe198e-de04-4303-9361-8d0ee1d4807d.
Machine job 067103c9-0700-40fa-bdf7-8f5c435dfab0 is running.
Profile job 4705c6cc-e060-41c2-aec8-ccf7a3c16268 depends on that machine job.
Both snapshots have exact approvals using the actual user quote. Initial machine
submit returned75 for a busy session admission; the same request retried after
status confirmed no original job. No uncertain job was replaced. Reservation
is now held and must remain through review. No merge or reboot authorized.

## Applied and verified

Both original jobs succeeded, with applied/verified receipts. Machine original
attempt2292c8ed-7e9a-42fe-ba1d-e15886b4c610 selected system
yd4dpkqpxvmy8gkj3cjf90zdm0n6cqx3. Profile original attempt
3af007b8-a8f9-4321-ad04-0395c58d090f selected the exact candidate above.
System running/profile identities agree. Portal and router health pass; creation
form contains the Sensitive session checkbox; own session page returns200.
Runtime contract advertises sensitiveSessionsPolicy=1. See live-verification.json.
No live test session was created. Both jobs are settled, with no uncertain effects.
Reservation remains deployed_review. User visual/end-to-end review is open; no
finish/release or feature merge was performed. Keep roots, receipts and source
refs for continued review and future exact integration proofs.

## UI refinement iteration

Requested checkbox alignment and placement, read-only sensitivity Settings, compact badges are implemented in runtimeba8669b. Independent affected-content and complete four-repository history review passed with no findings (ui-review.md). Desktop/mobile browser verification passed, including ordinary/sensitive active/archive states. Matching selected inputs and final heads: ui-final-inventory.json. Earlier rollout remains above; do not overwrite its jobs, roots or receipts.

Machine snapshot e9b5d4d10f89930e37ff790cdfed7509c5e3ccde5f17e79396335d7716ade88a prepared with coverage config661236f0/runtimeba8669b and original live system identity. Exact new snapshot approval records existing user deploy-first iteration authorization. Application preparation and current CI continue; no UI iteration activation submitted yet. Existing reservation93fe198e-de04-4303-9361-8d0ee1d4807d remains held.

Subsequent user authorization: "after you deploy these fixes, you can merge the changes and release aitherdev". Deployment/live verification precede coordinated integration of the existing four default-branch targets, then finish/release. Further user UI pause waived.

UI iteration preparations/CI passed; machine job0b550663-c926-4f6d-96a5-e6ebd3374d62, dependent profilef1335bff-b1d5-4c15-856a-8123c9166cbb submitted. Exact approvals ui-machine-approve.json/ui-profile-approve.json. Candidate /nix/store/3yl7b6brn7xj5h1kxmnk7sqw4irna2za-dev-workspace-0.2.0. Keep original jobs and reservation during verification/integration.

UI iteration activations succeeded and live checks pass. Systemwal57id5, app3yl7b6; live creation1280/375 checkbox13px and centerDelta0, afterTeam/beforeOptionstrue, SettingsNo. Conditional user integration/release direction now fulfilled at deployment gate; four merge snapshot preparations next.

## Integrated and released

All four final heads integrated through coordinator jobs; workspace final2f28b46e is a clean patch-equivalent refresh over published tracking-only18ccec1e. Exact final profile7288caae succeeded with identical app3yl7b6. Original deployedaab8b826/316ecaf6/e5c899e replacements accepted through checksummed independent-review/rebase/range evidence. ui-final-replacements.json and associated receipts preserve exact tuples and approvals.

Finishdb8345ce-a1e8-480b-a98a-02e09f48cc1d succeeded: reservation93fe198e-de04-4303-9361-8d0ee1d4807d released at revision8. All jobs succeeded and notifications delivered, live identities unchanged and portal/router health passed. See ui-finish.json/ui-final-status.json. No remaining operations; no session closure or branch removal.
