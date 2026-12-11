---
lifecycle: active
---

# 2026-12-11-snajpagent-portal-integration

## Phase

- [x] Scope the implementation-plan request.
- [x] Establish pinned upstream and portal evidence.
- [x] Complete the [implementation and verification brief](design.md).
- [x] Add per-session cgroup and mount namespace, scratch accounting, and the
  exclusion of Pi-specific implementation work.
- [x] Scope subscription enrollment to one CLI sign-in per workspace and shared
  worker credentials. Defer browser sign-in UI.
- [x] Include CLI attachment to the same managed session in full delivery,
  including exclusive control handoff and a shared transcript.
- [x] Finalize the feasibility checkpoints, implementation packages and full
  acceptance scenarios.
- [x] Prove isolated host resources and the managed owner with dual access.
- [x] Prove provider transport and fallback with fixtures, plus live codex-lb.
- [x] Verify managed subscription enrollment, catalog and live acceptance of
  Daybreak during an ordinary availability fallback.
- [ ] Implement native capabilities and portal workflows.
- [ ] Complete independent review, candidate verification, and rollout
  acceptance.

## Next actions

The next milestone is one portal-created lead in a disposable candidate with
an isolated provider. The continuation must prove the native owner and the
original committed `input_received` event before publishing ready. Verify the
exact rendered attachment payload, browser and CLI access to the same owner,
passive history, and recovery after portal restart. An unknown receipt stays
held. A crash after an issued checkpoint and before an observed send requires
separate recovery proof.

1. Compose native history and exact-turn controls on the primary native feature
   branch, then finish the candidate with the combined native and portal heads.
   The packaging smoke build used the earlier passive supervisor snapshot.
2. Wire authorized New and the real owner/initial-input proof through the
   existing portal preparation and progress flow. Add the warm passive history
   transport and authorized native redaction snapshot. Run the disposable proof
   before enabling any user-facing route.
3. Finish the full acceptance scenarios for streaming, composer/Stop, lifecycle,
   Team and opt-in IRC, provider switching and shared goals. Recheck the goals
   and companion Daybreak feature heads before composing those changes. Exact
   native cancellation currently refuses turns whose interruption would pause an
   active goal. Portal Stop still needs the goal pause and exact-turn semantics.
4. Review the complete committed changes independently before long integration
   tests. Obtain separate explicit approval for deployment and default-branch
   integration.

| Package | Owner | Status |
| --- | --- | --- |
| Implementation plan and verification brief | lead | Complete after architect0 delivery timed out before the design turn started |
| Provider, fallback, and authentication evidence | implementer0 | Accepted |
| Portal and goals integration evidence | implementer1 | Accepted |
| Worker and IRC evidence | implementer2 | Accepted |
| Session process and storage boundary, Pi scope revision | lead | Complete after architect0 dispatch exited without a receipt |
| Full scope and release acceptance revision | lead | Complete after architect0 dispatch exited without a receipt |
| Managed owner, CLI control and host feasibility | implementer2 | Exact master proof accepted for the supervised PTY and two native clients |
| Provider routing and fallback feasibility | implementer0, lead live probe | Accepted fixture and both live provider paths |
| Native Daybreak fallback capability | implementer0 | Committed and published at `01a53e2e`, native fixtures and standard-model live probe passed |
| Shared native auth directory | implementer0 | Committed and published at `c9cf0188`, two-owner rotation fixture passed |
| Native composer and queue correctness | implementer0 | Published at `945fa398`; all three baseline reproductions corrected |
| Exact active native turn controls | implementer0 | Committed at `6a9bb867`; exact-turn fixture passed. Owner-restart proof and portal Stop remain open |
| Portal and goals base selection | implementer1 | Accepted source feasibility. Final goals composition pending upstream acceptance |
| Isolated host control and accounting feasibility | implementer3 | Accepted for the two disposable user units |
| Read-only host resource sampler | implementer3 | Accepted and committed as `77b3446` |
| SV/1 session view client | implementer1 | Accepted at `bdf4d4b8`, focused and repeated race tests passed |
| Optional master-derived package | implementer4 | Committed at `197393ea`, sandbox build passed |
| Supervised native owner launcher | implementer2 | Accepted and committed as `5aa6a2af`; native fixture retired |
| Retained identity and predecessor writer proof | implementer5 | Accepted exact predecessor evidence; passive codec committed at `8d169917` |
| Installed host unit and launcher | implementer3 | Host fixture accepted, module and launcher committed at `974a3ff6`; VM composition pending |
| Passive supervisor | implementer2 | Committed at `c0dcca28`, exact command and socket verified |
| Go history projection | implementer1 | Committed at `a8420d86`; focused shared handler and race tests passed |
| Passive native history helper | implementer1 | Committed at `844457e4`; final native, Go projection and browser overlap checks passed |
| Combined native feature head | implementer0 | Composed at `9a88bb9b`; focused combined checks in progress |
| Go private history transport | implementer1 | Implementing warm helper custody and wire validation |
| Portal-side host control | implementer3 | Controller `b9bd9658` and passive observer `a0b23625` committed |
| Lead-only session launch composition | implementer3 | Committed at `36a1ec1a`; focused continuation, hostcontroller and supervisor checks passed with fake peers |
| Native provider configuration in portal | implementer4 | Accepted at `0c3005d4`; exact stock and patched parser checks passed |
| Generation-bound conversation input adapter | implementer4 | Committed at `21f27ce7`; route exposure awaits native corrections |
| Passive tracking manifest | implementer4 | Committed at `94a5fe5e`; focused schema 8 and predecessor checks passed |
| Opt-in portal runtime package | implementer4 | Committed at `e8bbf7f9`; isolated passive smoke build, marker, fixed executable and registered root verified |
| Registered-workspace retained state fence | implementer5 | Committed at `c9ba99ad`, predecessor regression and candidate checks passed |
| Internal creation reservation | implementer5 | Binding reservation `c0d61f00` and fresh registry reader `a3036dee` committed |
| Managed New receipt | implementer5 | Passive schema 6 codec committed at `033bf5b6` |
| Internal New acceptance and continuation glue | implementer5 | Assigned accepted receipt custody, fresh registry proof and the continuation handoff under the existing locks |
| Admitted worker launcher and wire | implementer2 | Launcher `675e14ff`, wire `70e6c396`; final exact native fixture passed after removing an inspect/launch lock race |

## Documentation

- [Implementation plan and verification brief](design.md), including exact
  reference revisions, operation coverage, compatibility, and pilot sequence.

## Repositories

- `dev-workspace`: registered worktree
  `worktrees/2026-12-11-snajpagent-portal-integration/dev-workspace`, branch
  `2026-12-11-snajpagent-portal-integration`, base
  `c360567db432eb33fc7633094ec1f0e0489f7039`. Resource sampler commit
  `77b3446fa24b7f41e741884c7ad33391c0fadc82` passed focused Go tests
  and vet in the project Nix shell.
  Local candidate packaging checkpoint
  `e8bbf7f99a9bae4eed3d0bbd29bf1963698b4904` includes `36a1ec1a` creation
  continuation, `70e6c396` worker wire and `033bf5b6` private New receipt. The
  published feature checkpoint `c9ba99addf449bd1813f13385bb95c1d25a1920d`
  passed GitHub Check in [run 48889219622, attempt 1](https://github.com/aither64/dev-workspace/actions/runs/48889219622/attempts/1).
- `snajpagent`: registered worktree
  `worktrees/2026-12-11-snajpagent-portal-integration/snajpagent`, branch
  `2026-12-11-snajpagent-portal-integration`, base
  `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`, published Daybreak checkpoint
  `01a53e2e1b7745c40bfe73c2e08c40f0c52a81ff`. [The maintained fork](https://github.com/vpsfreecz/snajpagent)
  supplies `origin`, and the original repository remains `upstream`.
  Published checkpoint `945fa39883b0caf940ce5e5e7dd14ac6d6d24ed0` includes
  shared auth and composer/queue fixes. Local exact-turn checkpoint
  `6a9bb8675a6fc0deb188a2a191f3d6b9d039fff0` passed the focused fixture.
  The combined local history and exact-turn head
  `9a88bb9babba15f2af9715e324c8f60e9f860a41` passed staged whitespace and
  style checks. Focused combined runtime checks remain in progress.
- `snajpagent-history` is the separate native worktree and feature branch
  for independent history-reader implementation, based on `c9cf0188`, with
  accepted local commit `844457e4d1611d01215b9457d1b4764307d39b6c`. The
  primary feature branch will carry the composed helper for the candidate.
- codex-web remains a read-only reference until a shared interface slice is
  released.

## Results

- Inspected public snajpagent, the portal package source and the shared goals
  initiative contracts. Checked pinned reference paths against Git objects.
- The architect's same-ID dispatch timed out on `thread/settings/update` and
  then `thread/read`. Read-only diagnostics showed the retained architect
  thread timing out while the lead thread responded. The original retry
  snapshot has no proved turn. The lead consolidated the three investigators'
  reports from same-session records under workspace recovery authority.
- Product verification is planned. No provider, authentication, IRC, build,
  or deployment test was run.
- The runtime revision uses Pi's systemd and resource-accounting code as
  read-only reference. It proposes a distinct snajpagent launch contract and
  additive shared portal capabilities, with no Pi work in the delivery path.
- The final plan requires the same managed conversation in CLI and portal.
  The feasibility checkpoints can stop implementation on demonstrated
  infeasibility. A successful pilot proceeds to acceptance of the full scope.
- The installed host catalog contains a configured codex-lb profile with a
  versioned Responses base and private credential reference. An authenticated
  read-only catalog request returned HTTP 200 with a Responses-style list of
  13 models. An isolated one-shot probe using the source build at
  `a7c2d628`, ordinary API-key transport, and an eligible model returned the
  expected single-word reply with exit 0. No gateway transport patch is
  indicated. Endpoint and credential values were omitted from the evidence.
  The fixture needed a UTF-8 locale. A managed live profile switch still
  needs an end-to-end check.
- The native-owner probe confirmed unprivileged mount namespaces, private
  disk-backed scratch mounts and isolated loopback in a disposable process.
  The separate [host feasibility fixture](feasibility-host.md) passed for
  two registered units, including descendant drain, counters and attributed
  scratch. The real system-service launcher and native owner composition still
  need verification. The host fixtures were retired and cleaned up.
- The default portal and codex-web revisions still match the plan. The native
  upstream has advanced four commits to `a7c2d628`, touching quota recovery
  and gateway fixtures. The user confirmed that upstream `master` is the
  integration base. Keep the earlier master proof attributed to its revision,
  and use the exact verified master-derived pin for the delivered package.
- The goals API reference `0c261a3` remains published. The portal goals work
  has newer local commits and an open live verification step. Use exact goals
  source only as a feasibility reference until the accepted composition is
  available.
- The goals feature refs later advanced to dev-workspace `265bc6c3` and
  codex-web `31c0fd9a`. The latter leaves the shared conversation package
  byte-identical to the inspected API revision. Both defaults remain at the
  earlier baseline. The Daybreak companion's runtime feature ref advanced to
  `390806c6`. Reassess the exact accepted dependency graph before composition.
- Fresh refs at the candidate packaging checkpoint show dev-workspace goals
  `bf576851`, Daybreak `eec37eef`, and codex-web goals `31c0fd9a`.
  Their default branches still match the plan. These are comparison refs
  until the owner initiatives complete their delivery.
- [Portal feasibility evidence](feasibility-portal.md) establishes the
  independent default branch scope, additive adapter seams, and where retained
  lifecycle formats must refuse in predecessor writers.
- [Provider fixture evidence](feasibility-provider.md) passed on both master
  revisions and on the selected head with a disposable Daybreak prototype.
  The fixture proved shared enrollment and concurrent refresh, ordinary
  availability fallback and return to primary, restart, and token isolation.
  The account holder still needs to enroll the actual managed profile for
  the live direct-subscription check.
- [Managed owner evidence](feasibility-owner.md) passed on `a7c2d628` with
  real CLI attachment and a separate SV/1 client across a private scratch
  mount boundary. Old receipts were unknown across owner instances; receipt
  reconciliation, native owner policy and an actual browser restart remain
  implementation work.
- The retained architect has received no activation receipt after the
  original attempt and exact retry. The lead used workspace recovery
  authority to release the independent resource sampler from the documented
  host proof. The provider and native integration stay with their owners.
- The private enrollment directory is prepared and CLI enrollment has been
  completed by the account holder. Native offline status confirms the login.
  An authenticated catalog read returned HTTP 200 and advertises Daybreak
  for `gpt-daybreak-blue-latest` at low through xhigh effort.
- Live Daybreak availability fallback passed in registered disposable fixture
  `4006c2fd-85fa-4f2c-9f8c-dd2565426995`, since verified retired. The primary
  returned one synthetic HTTP 503. The patched exact-master transport binary
  (SHA-256 `f7f230416a534fef29b18c54c312835818971cd69c622e2285cbeb689fda4750`)
  returned the expected harmless response with exit 0. No subscription
  credential reached the primary. This records request acceptance at the
  selected model and low effort. The service supplied no treatment attestation.
  Repeat the managed end-to-end check on the final composed package.
- The companion [Daybreak creation initiative](../2026-12-11-daybreak-new-session/plan.md)
  uses ordinary model selections with the flag. After the user's deprecation
  update, the same native live fallback passed again on ordinary `gpt-6-luna`
  at low effort. The standard-model fixture
  `6f93e7cb-c76a-4a36-9f7d-9279cb361fa4` recorded one availability failure,
  exit 0 and the expected harmless response, with no credential mismatch.
  It is retired. The portal integration does not require the deprecated aliases.
- The [master-derived package](package-source.md) was built and rooted as
  `gcroots/snajpagent-package-a7c2d628-3` on aitherdev for the launch and
  transport fixtures.
  The pinned enrollment bootstrap also stays available
  through the aitherdev GC root `gcroots/snajpagent-bootstrap-a7c2d628` for
  `/nix/store/pbz5x1hmyfv4swhh4h984f0kqrwkac3i-snajpagent-development-env`.
  Retain it until bootstrap and live verification are complete and their
  consumer has a rooted package.
- Host launch research found static systemd bind paths require additional
  privileged work for hot member additions. The design now scopes a native
  shared auth-directory option so every per-worker dotdir can use the existing
  enrollment and its locks, with static scratch binds in the host unit.
- [Host launch feasibility](feasibility-host-launch.md) passed for scratch
  and auth directory semantics and offline unit verification.
- [Retained identity feasibility](feasibility-identity.md) proved existing
  Go and Ruby guards refuse a new kind in the shared binding store. An
  unregistered workspace can evade ordinary inventory by absence, so the
  planned unregister fence must preserve recovery coverage.
- [Native history feasibility](feasibility-history.md) verified passive
  exact live-style bounds and stopped reads through existing native readers,
  with zero warm same-bound payload reads. A bounded reusable reader and
  actual portal paging checks still need implementation.
- Published the sampler checkpoint at `77b3446` on the dev-workspace feature
  branch. The [Check run](https://github.com/aither64/dev-workspace/actions/runs/48884140712)
  passed under runtime observation `30168f3e-01ba-4f66-87ee-d1e405229efe`.
- The [second dev-workspace run](https://github.com/aither64/dev-workspace/actions/runs/48886736116)
  passed at checkpoint `5aa6a2af` under runtime operation
  `a906ea5e-d345-48ee-9535-54cf2bfa8892`.
- The [third dev-workspace run](https://github.com/aither64/dev-workspace/actions/runs/48889219622)
  passed at published checkpoint `c9ba99ad` under runtime operation
  `4a819c83-7aad-4141-9ae5-c86d647c8d49`.
- Local dev-workspace checkpoint `675e14ff522279290e0806b69e5091acfe00df46` also
  includes the bounded Go history adapter `a8420d86`, host-controller
  `b9bd9658`, composer dispatch `21f27ce7`, and internal reservation
  `c0d61f00`. The admitted worker fixture passed against the native shared
  auth build. No portal creation route is enabled yet.
- The explicit shared-auth selector passed a two-owner synthetic enrollment,
  concurrent rotation, reload and cold resume. Published as `c9cf0188`.
- The composer investigation found pinned SV/1 cannot prove exact-turn
  steering and can inherit terminal queue-editor state. Those controls need
  native correction before portal exposure.
- The supervisor wire derives the auth path from the workspace's private
  state root and canonical workspace identity. It reuses the enrolled store
  under administrative state, with no credential copies or checkout secrets.
- The staged worker operation passed a registered fixture from the Ruby
  verifier through the Go supervisor to a real native worker. It exercised
  digest refusal, disconnect, exact passive lookup, retry and stopped resume.
  Final fixture `37e9579e-a78f-4f2e-bfa8-09511b4b9352` passed after removing
  contention between inspection and launch. The worker reconciled a dropped
  reply by exact passive lookup and resumed the same native ID after stop.
  The fixture was retired. Focused race, vet, CLI command and Ruby verifier
  checks passed. The broader Go command suite was interrupted.
- Candidate packaging monitor `74591efb-c1ce-405b-94e1-13799f7e5ead`
  reported exit 0 for base `94a5fe5e`, packaging diff SHA-256
  `a5291c7b2763e69382d61418f4a8606f9f1e2ee4bd76fec882edbf9a82c25998`,
  and native `945fa398`. It built
  `/nix/store/4wpli0rs7lji44y3h15fwdhi2hv24pnz-dev-workspace-0.2.0`
  on aitherdev with verified registered root
  `gcroots/snajpagent-candidate-94a5fe5e-945fa398`.
  Retain for verifying packaging and the marker until the composed pilot
  candidate replaces this output. The build used the passive supervisor and
  exercised credential-free CLI startup and the host marker. Installed systemd
  and the full portal flow still need the disposable candidate proof.

## Open questions

- Show the installed systemd and `LoadCredential` path with the composed
  worker wire, then recheck cross-invocation recovery on a disposable host.
- Integrate authorized history redaction, helper lifetime and live response
  presentation. The native helper keeps one cached prefix and can expire
  earlier live bounds after append.
- Daybreak acceptance was proved with the catalog model `gpt-6-luna` at low
  effort after a synthetic 503. The probe could confirm service acceptance.
  Serving-treatment attestation was unavailable.
