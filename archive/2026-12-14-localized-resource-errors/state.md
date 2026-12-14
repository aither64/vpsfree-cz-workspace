---
lifecycle: archived
---

# 2026-12-14-localized-resource-errors

## Status

- Reproduced the reported Czech banner and English resource detail on the
  original release. The vpsAdmin fix localizes the shared validator and the
  VPS count limit on create and clone.
- Both remote default branches include their exact final feature heads.
  Configuration `master` now pins the merged vpsAdmin revision through the
  `vpsadmin` channel.
- Independent review and exact-head vpsAdmin CI passed. Both API host builds
  passed from the final configuration commit. Production activation was
  outside the requested work.
- [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-localized-resource-errors/)

## Phase checklist

- [x] Trace and design
- [x] Implement and run quick checks
- [x] Review the committed change independently
- [x] Publish the feature branch
- [x] Complete applicable delivery verification
- [x] Integrate vpsAdmin into `master`
- [x] Update, verify and integrate the configuration channel into `master`

## Integration approval

The user wrote “when done, update channel vpsadmin in vpsfree-cz-configuration
and merge it all.” This follow-up in the linked session authorizes merging
`vpsadmin/master` and `vpsfree-cz-configuration/master`.

## Next actions

- No development or integration work remains.

## Documentation

- [Implementation brief](design.md) records the source trace and compatibility
  rationale. The vpsAdmin translation conventions already cover catalog changes.

## Repositories

- vpsAdmin feature branch `2026-12-14-localized-resource-errors` in
  `worktrees/2026-12-14-localized-resource-errors/vpsadmin`.
- Initial base `a2c7a56fdefe35cee716f757d49258659380b62d` from `origin/master`.
- Upstream advanced to `72764a555` during validation. Its catalog changes
  concern OOM-report mail. The validator patch rebased cleanly.
- Branch head `527fb78ef65121524da11dcdf68f617ececc10ab` on
  `72764a5559ca20894feed89fb3252c4b4742f362`. See the [review packet](review-packet.md).
- The portal comparison was captured against that exact base and head.
- Pushed the feature branch over SSH from `nix develop .#vpsadmin`.
  `git ls-remote --heads origin` confirmed the exact published head above.
- Fast-forwarded vpsAdmin `master` from `72764a555` to
  `527fb78ef65121524da11dcdf68f617ececc10ab` via the prepared detached target,
  normal hooks and SSH push. Verified exact remote `master` and released
  claim `86af71ab-568d-4c0c-ad41-4f57f3c9f768`.
- Configuration feature branch `2026-12-14-localized-resource-errors` in
  `worktrees/2026-12-14-localized-resource-errors/vpsfree-cz-configuration`,
  registered at `da9795ae79a9d664ef4084c8253a990b8adcbf60`. Channel
  `vpsadmin`, role `vpsadmin`, maps to `vpsadminServices`. Configuration
  `master` advanced to `af75ea04f72855bfd15e3713255bae48b871ea55` and already
  pins `72764a5559ca20894feed89fb3252c4b4742f362`. That leaves only the
  reviewed localization commits in the input update.
- Configuration final head `c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994` on
  `4790b5177b09d415b55ace4219c725310297fe95`. The one generated ConfCtl
  commit updates only the revision, hash and timestamp for `vpsadminServices`.
- Fast-forwarded configuration `master` to `c3218b8b` via normal hooks and
  SSH push, verified exact remote equality and released claim
  `8dbbd691-d01b-45d7-9251-8c63d96d3c09`. Fresh origin fetches proved both
  exact final heads on their respective `master` branches, and
  `origin/master:flake.lock` pins `527fb78ef65121524da11dcdf68f617ececc10ab`.

## Packages

| Deliverable | Owner | Status |
| --- | --- | --- |
| Trace, affected errors and implementation brief | architect0 | [Accepted](design.md) |
| KB examples and capture impact assessment | implementer1 | Accepted with final-diff review, no KB impact |
| API validator, catalogs and regression specs | implementer0 | Accepted at `d91bb745`, equivalent rebase at `c110ad754` |
| VPS count errors on create and clone | implementer0 | Accepted at `527fb78e` |
| Independent final review | reviewer0 | Accepted, no findings |
| Channel update scope and verification brief | architect0 | [Accepted](design.md#configuration-channel-update) |
| Generated channel update and validation | implementer1 | Accepted at `cfe8fa23` and equivalent rebase `c3218b8b` |

## Commands run

- `dev-session worktree add` created and registered the intended worktree but
  returned an unsigned Overcommit configuration error. Signed in the root
  vpsAdmin Nix shell and confirmed the expected clean branch, base and hook.
  See the [worktree registration note](../../notes/vpsadmin/2026-09-24-overcommit-worktree-signature.md).
- The configuration worktree registered despite an ambient Bundler hook error.
  The declared configuration Nix shell verified both Overcommit signatures.
  Read-only ConfCtl inventory confirmed the service channel mapping and
  consumers. The two API hosts run the changed package.

## Results

- KB contracts at `80dcb9796fe94d11136646cc951420aba860178b` and the relevant
  live Czech and English guides cover successful forms and quota policy.
  The existing form-error detail appears in none of the relevant examples or
  capture scenarios. The API detail is outside the navigation fingerprints.
- The VPS count quota produces the same Czech and English mix for members on
  create and clone. The scope includes both actions. A running-VPS memory
  safety check and administrator-only package assignment use separate flows.
- The focused API test is prepared against the real create chain.
  The first Nix shell attempts timed out during native gem setup, before RSpec.
  The package owner completed setup on retry with Ruby 3.4.12 and an isolated
  MariaDB 11.4.13.
- Baseline reproduction at `a2c7a56f` via `POST /vpses` returned HTTP 400
  with false status and the exact Czech prefix plus English detail. The three
  cases gave one expected failure for Czech and passes for English and an
  unsupported language. No VPS, allocation or transaction chain was saved.
  Reproduction used the unchanged validator with the new request spec
  (RSpec seed `44584`).
- On the validator candidate `d91bb74524142dd1a6c2ac809852f50b79c7a79f`,
  all 230 examples passed (seed `16920`) in the resource model, VPS write and
  API boot specs from `nix develop .#api`. Catalog update and health, RuboCop,
  whitespace and required commit hooks passed. The normal CI selector reported
  resource package assignment, environment defaults, WebUI auth and WebUI
  protocol.
- On `527fb78ef65121524da11dcdf68f617ececc10ab`, all 18 final focused examples
  passed (seed `53836`), including both count actions in both languages.
  Catalog health, RuboCop on four Ruby files, whitespace and hooks passed.
  The full final selector found 24 integration cases and the mock-component
  prerequisite. See the [review packet](review-packet.md) for scope and checks.
- Independent review by `reviewer0` (GPT-6.2 Sol, xhigh) covered general,
  architecture and repetition, scope and proportionality, and risk and
  compatibility at medium risk. Reviewed `72764a555..527fb78e` with no
  Blocking, Important or Advisory findings. No obsolete history, repeated
  dependency update streams or migrations. The reviewer confirmed the API
  declaration assessment and KB applicability from source. Direct browser
  rendering of this regression was inspected in source rather than exercised
  by a new browser test. No remediation or rerun was needed.

## Configuration verification

- Generated `cfe8fa23` with
  `confctl inputs channel update --commit vpsadmin vpsadmin` in the
  configuration Nix shell. Required hooks and `git diff --check` passed.
  The generated changelog lists both localization commits.
- Parsed lock comparison proved equality outside
  `nodes.vpsadminServices.locked.{rev,narHash,lastModified}`. ConfCtl
  `inputs check-update` passed on the base and candidate locks. Both
  existing follows resolve to the new revision. API1 and API2 evaluate
  to the exact approved vpsAdmin pin and its Nix store source, whose
  NAR hash matches the lock. Evidence is under
  `/tmp/localized-resource-errors-config.utgBlXRZ`.
- `reviewer0` (GPT-6.2 Sol, xhigh) confirmed the generated-only content
  exemption and performed the independent history assessment of
  `af75ea04..cfe8fa23`. No findings, superseded commits, repeated streams or
  migrations. One consolidated input update referencing the previously
  reviewed upstream range. The reviewer confirmed both resolved consumers
  and that existing operations documentation still applies.
- The portal comparison was captured for the exact range. Configuration has
  no push-triggered CI for this update. Pushed the feature branch from the
  configuration Nix shell and verified its exact remote head over SSH.
- Both API host builds passed at `cfe8fa23` via
  `nix develop --no-write-lock-file -c confctl build --yes 'cz.vpsfree/vpsadmin/int.{api1,api2}'`.
  The native watcher operation is `750a2b3c-7f86-40ce-a8c0-69f5eeb411a7`.
  The raw log is in `/tmp/vpsadmin-localized-cfg-build.Ma9quk/build.log`.
  ConfCtl reported generation `2026-12-14--20-12-03` for both machines
  and exit 0. The output paths recorded in the generation metadata are
  unavailable in the local Nix store, so treat this as build evidence.
- The fresh merge check refused before mutation because configuration
  `master` advanced to `4790b5177b09d415b55ace4219c725310297fe95`,
  updating only `devWorkspace`. Released the configuration claim
  `3f393b38-5d04-4a05-8b5c-875738ace1c4`. `implementer1` is rebasing the
  unchanged service pin and comparing API derivations before reusing builds.
- Rebased cleanly to `c3218b8b58cfc93b2990ef3b48fb9f2b2ec9d994`.
  `git range-diff` shows an equivalent patch with the generated changelog
  intact, and the stable patch ID and full commit message matched. The merge
  approval and review apply to the equivalent patch. The one change stream
  has no superseded variants or migrations. The new comparison is captured,
  and the published feature branch was refreshed under its exact old-head
  lease.
- Final ConfCtl forward check, parsed lock comparison and host input
  evaluation passed at `c3218b8b`. Both resolved package input graphs and
  rollback derivations are identical to the earlier build. Four system
  derivations per host differ due to the configuration revision metadata.
  The earlier build remains evidence for `cfe8fa23`. The two final-host
  builds passed in 235 seconds under operation
  `5461eabd-5253-446b-99d8-a3ab57d28f19`. ConfCtl reported build-only
  generation `2026-12-14--20-26-17` for both machines, with the expected
  vpsAdmin input. No Linux kernel derivation was built.
  Rebase comparison evidence is in
  `/tmp/localized-resource-errors-config-rebase.AyNi4zqb`, and the final
  build log is in `/tmp/vpsadmin-localized-cfg-rebuild.mojc1N/build.log`.

## GitHub verification

All runs below are attempt 1 at `527fb78ef65121524da11dcdf68f617ececc10ab`.
The runtime registered each exact source with `executionOwner: runtime-ci`.

| Workflow | Attempt | Result |
| --- | --- | --- |
| RuboCop | [49345832175](https://github.com/vpsfreecz/vpsadmin/actions/runs/49345832175/attempts/1) | Passed |
| i18n health | [49345832212](https://github.com/vpsfreecz/vpsadmin/actions/runs/49345832212/attempts/1) | Passed |
| API specs (full and core) | [49345832116](https://github.com/vpsfreecz/vpsadmin/actions/runs/49345832116/attempts/1) | Passed, including topic coverage |
| Selected integration qualification | [49345832357](https://github.com/vpsfreecz/vpsadmin/actions/runs/49345832357/attempts/1) | Passed, including all 37 selected scripts |

The integration job waited for a self-hosted runner from 17:20 UTC until
assignment at 18:04 UTC. Related vpsAdmin and vpsAdminOS workflows showed the
same backlog. The repository has no directly registered runner, and the
organization runner inventory is unavailable with the current account access.
The [upstream base](https://github.com/vpsfreecz/vpsadmin/actions/runs/49339057946/attempts/1)
finished its own qualification successfully after runners became available.

The GitHub selection artifact uses the previous successful cumulative
baseline `a2c7a56f` and selects 37 cases (16 backend, 20 mock, 1 wire).
The narrower review-base selection of 24 reflects the change alone.
A local packaged run uses the same 37-case filter, final head, locked inputs
and native result capture, under watcher operation
`4622a918-89ef-4935-9d6c-239f94a1045a`. Artifacts and the runner GC root
are owned in `/tmp/vpsadmin-localized-native.zluLyn`. The GitHub qualification
receipt still depends on its own run and attempt.
The packaged runner's selected list exactly matches the committed GitHub
selection artifact's 37 IDs. The runner output is protected by the recorded
GC root while the run is active.

Progress concern `parallel-integration-verification`: the exact CI selection
has resolved locally and the runner started 37 scripts in 16 groups at two
groups concurrently. With warm images, expect tens of minutes. Complete
passing local case and input receipts can establish the same integration
test coverage for the approved merge while the GitHub runner is unavailable.
Partial results cannot. Reassess after the first local groups or assignment
of a GitHub runner. Retain the completed selection job and avoid a duplicate
dispatch.

The GitHub runner is now preparing the native batch. Locally the packaged
system and API are running and their initial assertions passed. Once the
GitHub job starts running the selected cases, stop the redundant local batch
through its owned test-runner process and retain completed diagnostics.
GitHub reached the `Run required tests` step. Sent SIGINT to the verified
owned local runner to stop scheduling and to its remaining worker for guest
cleanup. The local suite is incomplete by intentional interruption, with
raw exit 1. The guest shell closed during termination and the test runner
recorded `Interrupt`. Both guest processes shut down and both runner PIDs
were gone. There was no preceding assertion failure in the interrupted case.
`services-up` (34 examples) and `vps/user-data#cloudinit-config` (two examples)
passed before cleanup. GitHub continues the full selected batch.
- Progress concern `duplicate-verification-polling`: the implementer owns
  completion reporting for the running suite. Reuse its passing evidence on
  unaffected behavior and keep the next local pass focused on the count cases,
  catalog health and any coverage affected by the new base.

## Open questions

## Cleanup

- Removed both detached merge targets after remote proof and claim release.
  Both registered feature branches and worktrees are retained and clean.
- Verified the final builds' local Nix store outputs and registered ConfCtl
  roots for API1 and API2. Removed this session's two generations for each
  host with exact local selectors after integration. The logs and build
  identities are retained above. There was no machine claim, copy or activation.
- Local test VM disks were removed by the runner. Released the owned
  runner GC root after all processes exited. The retained local result and
  shutdown diagnostic logs are under 9 MiB.
