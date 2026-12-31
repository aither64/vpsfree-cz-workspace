# Released implementation brief: start the OS build after checkout

**Released to implementer0, December 31, 2026.** Remote HEAD and `staging`
rechecked at 19:46 UTC: unchanged at `fe901826eb3dbaefdbe354491afea97a68790d4d`.
No design blockers. Implementer0 may edit both workflows now on the registered
`2026-12-31-ci-build-prioritization` branch; wait for lead confirmation of the
initial tracking commit before committing source. The lead alone publishes the
branch and controls CI cancellation. No default-branch integration authorized.

Keep **CI** as `build (OS → cache copy → branch profile) → test`. Move all
seven preliminary checks to one standalone **Nix checks** workflow with three
independent jobs on separate capacity. Even moving checks *after* the copy
inside `build` would still make `test` wait for them.

## Why

On December 31, 2026, `git ls-remote --symref` identified remote HEAD as
[staging](https://github.com/vpsfreecz/vpsadminos/blob/fe901826eb3dbaefdbe354491afea97a68790d4d/.github/workflows/ci.yml#L102-L168)
(`fe901826eb3dbaefdbe354491afea97a68790d4d`), not the older local bare HEAD.
[CI #1623](https://github.com/vpsfreecz/vpsadminos/actions/runs/53008248989/job/164131279385)
ran on `2026-12-31-nfs-retry-final` (`0347ee37f5427be4771cea0807afae2117cc100a`).
The workflow, Makefiles, check entry points and flake wiring match at both refs.

[Attempt 1](run-evidence.md): the build job started 1s after creation, but
steps 3–9 occupied **29m30s of 31m16s**. Building the closure took 1m33s,
copying it 2s. `test` was created at build completion (17:58:03 UTC), still
queued at the 17:59 snapshot. This is measured serialization, not predicted
savings: store warm-up, queue time and fleet load may change.

## Two workflow files, no build or test code changes

* [`.github/workflows/ci.yml:102–168`](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/.github/workflows/ci.yml#L102-L168):
  remove lines 116–135 only. Keep checkout, branch selection, `make OUTPUT=ci-toplevel toplevel`,
  `BUILD_OUT`, `nix-copy-closure` and `push-ci-generation` together. The
  [CI package](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/nix/flake/packages.nix#L22-L30)
  retains kernel build inputs; it consumes none of the [check outputs](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/nix/flake/checks/default.nix#L37-L56).
  Keep `test.needs: build`, dispatch options, suite selection, prebuild, logs
  and cleanup unchanged. Build, copy or profile failure still blocks tests.
* **New `.github/workflows/nix-checks.yml`:** same push/PR paths plus its own
  file, same event revision, independent manual dispatch. Manual CI alone
  no longer runs these checks. Give each job a distinct failing status; no
  `needs`, failure masking, shared cancellation, publishing or cache secrets.
  Use `permissions: contents: read` and ordinary `pull_request` trust.

  | Independent job | Original `ci.yml` lines; retain flags | Observed |
  | --- | --- | ---: |
  | Guest compatibility | 116–120: image repository + guest modules/generated flakes | 12m09s |
  | Persistent activation | 125–126: `nixos-container-persistence` | 14m00s |
  | Image and package checks | 122–123, 128–135: squashfs, both disk-reuse checks, ZFS parity with IFD disabled | 3m21s |

  This overlaps both long checks without seven cold setups. The [guest script](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/tests/nixos-container-eval.sh#L20-L23)
  repeats the image-repository eval; keep its explicit step initially for diagnostics.

## Capacity and acceptance

Use GitHub-hosted x64 Linux (`ubuntu-latest`) for all three jobs. Each checks
out the event revision and installs Nix with public cache reads, as in
[RSpec](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/.github/workflows/rspec.yml#L59-L83).
Do not fall back to the shared self-hosted pool if hosted capacity proves tight.
Both critical jobs request `self-hosted`. More jobs on that label can delay
either; separate slots may still share the Nix daemon, CPU, RAM or I/O.
[Test sizing assumes an uncontended worker](https://github.com/vpsfreecz/vpsadminos/blob/0347ee37f5427be4771cea0807afae2117cc100a/docs/os/testing.md#L574-L583).

**A cache generation may now be published even if checks fail.** Keep CI
names and independent failing statuses; require both results for acceptance,
not for test start. Public [branch](https://api.github.com/repos/vpsfreecz/vpsadminos/branches/staging)
and [rules](https://api.github.com/repos/vpsfreecz/vpsadminos/rules/branches/staging)
reads showed no active `staging` protections. Check external consumers and
path-filter behavior before requiring new contexts; `image-scripts.yml:32`
already shares the build label.

## Bounded verification and recovery

1. Implementer: verify latest compatible action refs from official upstreams,
   check hooks, lint both workflows and compare to base. Confirm unchanged
   critical steps, names, triggers, inputs, secrets and `test.needs`; all seven
   original commands with flags appear once across the three hosted jobs.
   Check auxiliary paths, permissions and independence. No expensive Nix builds.
2. Provide exact base/head, files, final diff, full series, comparison capture,
   quick-check commands, results and gaps for independent final review after
   commit and passing quick checks. No migrations, node rollout or runtime changes.
3. **Do not dispatch or wait for full integration CI.** On publication the lead
   promptly cancels costly CI triggered for this session branch and records the
   run, SHA, attempt and outcome. Cancellation is not a pass. Hosted resource fit,
   timing, cache substitution and end-to-end testing remain unverified unless
   demonstrated separately; they are not reasons to extend this verification.

Revert both YAML changes together to restore serialized checks. Reverting does
not undo previously published generations.
