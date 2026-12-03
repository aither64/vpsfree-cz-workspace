---
lifecycle: archived
---

# 2026-12-02-contracts-update-guidance

## Status

- Complete: all intended instruction changes merged into remote master in
  workspace, vpsadmin and vpsfree-kb-contracts at exact final heads below. All
  four feature CI checks and required hooks passed; independent final review
  found no issues. All three repository claims released and verified.
- No deployment or production KB changes were needed. Session remains open;
  no archival, deletion, stopping, branch removal or worktree cleanup requested
  or performed. Historical packet snapshots are superseded by this final state.
- User integration approval received: "ok, you can merge it when done" in this
  conversation immediately after the final implementation report. Scope:
  workspace, vpsadmin and vpsfree-kb-contracts feature branches into master.
  Approval is conditional on completion/checks; no lifecycle action authorized.
- Existing Full team (4 implementers) retained; one implementer planned for
  this narrow package. No integration, deployment or lifecycle action authorized.

## Phases

- [x] Investigation and design
- [x] Instruction implementation
- [x] Quick checks
- [x] Independent final review
- [x] Integration (approved by user; exact remote final heads verified)
- Deployment/usability: not applicable to instruction-only scope.

## Packages

| Deliverable | Owner | Acceptance / dependency | Status |
| --- | --- | --- | --- |
| Pin purpose, relevance triggers, design.md | architect0 | Canonical evidence; minimal sufficient instruction brief | Accepted; design.md released |
| Instruction edits/checks/commits/evidence | implementer0 | Sufficient settled design.md | Accepted; retains findings/fixes |
| Independent final review | reviewer0 | Intended commits and quick checks pass | Accepted; no findings at original exact ranges |
| Workspace baseline refresh | implementer0 | Preserve patch equivalence; fresh quick checks/push/comparison | Accepted; lead independently reconstructed final tree |
| Merge-target/hook preparation | implementer0 | Fresh target refs, clean independent targets, exact hook/command evidence | Accepted; all final merges completed by lead |

## Next actions

- None for this request. All runtime observers delivered authoritative passing
  outcomes; all merge commands exited and remote effects are reconciled.

## Documentation

- [Settled design and evidence](design.md): assessment-first policy, exact-pin
  purpose, five instruction targets, protected invariants and acceptance matrix.
- [Final review packet](review-packet.md): exact ranges, complete history, routing
  and fidelity inventory, passing quick/hooks evidence, publication and CI.
- [Independent final review](review.md): no findings; exact original ranges and
  documentation/history conclusions, plus accepted equivalent refresh receipt.

## Repositories

- Workspace, vpsAdmin and contracts feature branches/worktrees registered under
  this slug. Exact final ranges belong in review-packet.md.
- vpsAdmin initial post-checkout hook requested a trusted Overcommit signature;
  implementer0 owns normal hook setup and registration recovery, with no bypass.

## Commands run

- dev-session current and environment identity check: matched bound session.
- dev-session team list: retained design/implementation/review owners verified.
- Initial tracking committed as `1f4bfc45923691ef3ad473a3c4d44564fb0d9892`;
  no declared workspace hook framework, shared index initially empty.

## Results

- Final review planned under mandatory-change-review: low-risk reversible
  instruction-only changes; general lane. Retained reviewer0 is independent,
  read-only, gpt-6.1-sol/xhigh, thread
  `01a238c5-0143-76c0-8ba1-825f59ceb4dd`. Assignment follows intended commits
  and passing quick checks. Assigned after package acceptance at exact packet
  ranges. Reviewer confirmed its exact thread, saved model/effort/read-only
  settings, bound identity, capacity and independence. Report recorded in
  review.md by lead because reviewer remains read-only.

- Architect confirmed the pin selects vpsAdmin for semantic checks, screenshot
  clusters and managed-page runtime tests. Exact matching remains necessary
  when regenerating affected artifacts or deliberately qualifying dependencies.
- Proposed direction accepted: assess impact before registering/editing the
  contracts repository; unrelated changes need no pin-only update.
- Architect settled the minimal authoritative instruction brief; no checker,
  CI or runtime changes were needed.
- Implementation diffstat currently matches the five-file boundary; the
  canonical workflow carries the criteria and routing paragraphs remain small.
- Lead sampled the canonical workflow factual diff: no-impact exit precedes
  branch/pin edits, actual consumer qualification remains required, and exact
  pin/provenance/publication safeguards remain. Draft diff --check passed.
- Required vpsAdmin commit hooks rejected missing fresh-worktree gettext/API
  bundle setup; implementer0 owns bounded declared Nix environment setup. Hooks
  remain enabled; no tooling changes or bypass authorized.
- Setup watcher failed its initial identity check from shared root before
  launching the command. Implementer0 uses the monitoring skill's visible
  parent fallback for the bounded setup; no uncertain duplicate launch.
- Declared API Nix setup installed disposable API gems; WebUI i18n, Nixfmt and
  MigrationSpecs passed. API i18n hook additionally needs MariaDB binaries for
  its isolated test DB; implementer0 owns the pinned-shell retry.
- Workspace instruction branch published at
  `f54131279d7695eb51a881aafb1990f97984eac2`, rebased onto initial tracking
  `1f4bfc45923691ef3ad473a3c4d44564fb0d9892` with range-diff equality.
- All five intended instruction changes committed/published. vpsAdmin head
  `26f577873875f5c402d0b665467b5c3f81421fa5`; contracts head
  `80dcb9796fe94d11136646cc951420aba860178b`. Required hooks passed using the
  declared pinned Nix dependencies; no bypass.
- Existing vpsAdmin CI runs registered with acknowledged `runtime-ci` ownership
  at exact head/attempt 1: API Specs 46983865783/workflow 234996228, operation
  `9b20a15ac19d49fd94a284b6a4658836`; migration 46983865758/workflow 303487942,
  operation `5c89c87502584560b11121322cb94d91`; i18n 46983866032/workflow
  307073542, operation `54ed44673e914fb0b4c43d605fc81284`. Last confirmed queued.
- Existing contracts Check 46983913365/workflow 330789667/attempt 1 registered
  at exact contracts head with `runtime-ci` ownership, operation
  `05f5ea2b49664ba4b5c56375e2cf6409`; last reported in progress. All four
  observers have exact source records; vpsAdmin durable status reread confirmed.
- Hosted migration CI passed at exact vpsAdmin head/attempt 1, delivered by
  runtime operation `5c89c87502584560b11121322cb94d91`:
  https://github.com/vpsfreecz/vpsadmin/actions/runs/46983865758/attempts/1.
- Hosted contracts Check passed at exact contracts head/attempt 1, delivered by
  runtime operation `05f5ea2b49664ba4b5c56375e2cf6409`:
  https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46983913365/attempts/1.
- Hosted i18n health passed at exact vpsAdmin head/attempt 1, delivered by runtime
  operation `54ed44673e914fb0b4c43d605fc81284`:
  https://github.com/vpsfreecz/vpsadmin/actions/runs/46983866032/attempts/1.
- Hosted API Specs passed at exact vpsAdmin head/attempt 1, delivered by runtime
  operation `9b20a15ac19d49fd94a284b6a4658836`:
  https://github.com/vpsfreecz/vpsadmin/actions/runs/46983865783/attempts/1.
  All four original feature CI runs passed. No reruns were needed.
- Independent final report received through reviewer0-to-lead transport and
  recorded in review.md; no report retries required. Observer concern
  `review-report-transport-loop` resolved by recording the complete delivered
  report and advancing to freshness/CI. No review defect/fix was found.
- Workspace refresh found another tracking-only shared-master advancement during
  rebase. Implementer0 stopped before publication, preserving unchanged patch;
  use the actual fresh baseline after proving its tracking-only ancestry. No
  repeated chasing of unrelated tracking commits before integration is needed.
- Final workspace refresh accepted:
  `6722bc23f2c2214cb9d902b17e24c073a4ba2100..774f2bb0139867a9270eba5f5e33b21d915debfe`.
  Original review retained; lead's independent reconstructed final tree equals
  `5cfb2f8cd29dfa0aec5906fdc1a846ba18d26907`. Equivalence receipt in review.md;
  owner supplied exact remote equality, focused quick checks and history proof.
- Portal comparison refresh initially refused a busy-session lock; lead's final
  supported capture succeeded at exact final head (comparison base a216d51c).

## Open questions

## Integration evidence

- vpsAdmin approved target master: fresh base
  `ddfc1510b31c5023205f36deb52b47813c86d28a`, reviewed/final head
  `26f577873875f5c402d0b665467b5c3f81421fa5`. Complete one-commit series and
  exact two-file diff matched review; no obsolete history/migrations/streams.
  Detached target was clean, hook trust/environment prepped by implementer0.
- Claim `56c599d0-03ac-48be-923d-a205649858b3` held only for fresh
  target/head/path checks, ordinary fast-forward merge, SSH non-force push and
  fresh remote master equality. All succeeded; no command effects uncertain.
  Authoritative release verified `state: released` before records/next repository.
- Contracts approved target master: fresh base
  `cd939375d64870264f2a934125001326699771e7`, reviewed/final head
  `80dcb9796fe94d11136646cc951420aba860178b`. Complete one-commit series/two-file
  diff matched final review; no obsolete history/migrations/streams. Ordinary
  fast-forward and SSH push succeeded; fresh remote master equality verified.
  Claim `3f21ed5e-876e-4bb1-879d-85f7de8c3ca8` released and authoritative
  `state: released` verified after all effects settled, before records.
- Final workspace approved preparation range
  `1157c931f82d23bab4c53d4768109f0de58ebcce..1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`
  accepted. Lead independently reconstructed exact final tree
  `bf18fa56a4df2e6b386859adf25f9aabd9ec74b2` from original reviewed patch/new
  base; equivalent-refresh receipt appended in review.md. Full one-commit final
  series, source-only diff and no-migration/stream conclusions match review.
- Workspace ordinary fast-forward merge/push completed from shared master at
  exact final head `1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`, with fresh remote
  equality proof. Claim `424730c2-70fc-4163-92d7-5e80b4c7238c` taken first,
  then tracking.lock acquired without waiting. Held both only across fresh
  base/head/remote/path/history checks, merge, SSH non-force push and proof.
  All unrelated tracked working-tree/index state preserved. Claim released and
  authoritative `state: released` verified before records/handoff.
- Final remote master proofs: workspace `1ebd3e4f4b42eb96a556aaf12e411e17e1cfc415`,
  vpsAdmin `26f577873875f5c402d0b665467b5c3f81421fa5`, contracts
  `80dcb9796fe94d11136646cc951420aba860178b`. Each registered exact final
  feature head is its approved remote default, not merely an equivalent ancestor.
- Feature-branch checks already passed at unchanged project final heads;
  workspace final history refresh preserved the reviewed patch and exact
  reconstructed tree. No changed product inputs justify redundant tests/review.
- Fresh `git ls-remote origin refs/heads/master` returned exact vpsAdmin final
  head above. Feature branch retained; no cleanup or lifecycle action.

## Cleanup

- Preserve unrelated shared checkout/index changes. Leave session open.
