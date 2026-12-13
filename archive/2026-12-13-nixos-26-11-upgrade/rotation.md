# Post-rollout generation rotation

Preparation for the lead's post-integration maintenance. The read-only
profile snapshot came from the existing builder checkout
`/root/dev-session-2026-12-13-nixos-26-11-upgrade/checkout`, configuration
`a754571a238879eeb4346bcc61b95e05e595c88d`, pinned confctl
`a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`. Wait for exact final deployment,
fleet health and remote integration proof. Verify the held claim and physical
target for each covered guest before its maintenance. See [rollout](rollout.md).

## What the flags do

`confctl generation rotate -lr --gc` without a selector considers all 13
machines from this checkout, including the untagged builder. `-l` prunes
confctl build generations in this checkout on the builder. `-r` prunes each
guest's `/nix/var/nix/profiles/system-*-link` via `nix-env --delete-generations`
for the listed IDs. Both default to keeping at least 5 and at most 30, with a
180-day age threshold. This configuration supplies no overrides. Confctl
walks generations oldest first and protects the current generation. A
particular previous generation has no independent exemption. On each guest,
confctl identifies current by the system profile's resolved path. Verify
that it agrees with the live, booted and intended next-init systems before
rotation. [Defaults](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/nix/modules/confctl/generations.nix) · [Scan and pruning](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/cli/generation.rb#L182-L270)

A nonempty plan prints one combined deletion list and asks for one
confirmation. Review the exact host/type/ID list before answering `y`. Enter
`n` to abort a mismatched plan. If the plan is empty, the command prints
`No generations to delete` and skips both confirmation and GC. Once all
planned deletions succeed, GC runs on eligible changed selectors, including
selectors with only a local build-generation deletion. This pin's GC gate
reads the machine's `buildGenerations.collectGarbage` or the global
`hostGenerations.collectGarbage`, which is true here. It invokes plain
`nix-collect-garbage` on those guests, by default up to five at once. There is
no separate Nix GC on the builder merely for `-l`. Its own remote selector
can independently qualify for GC. A failed remote query can be omitted from
`generation ls` or the plan, so a missing row requires direct SSH evidence.
[Rotate and GC gate](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/cli/generation.rb#L55-L105) · [GC command](https://github.com/vpsfreecz/confctl/blob/a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17/lib/confctl/nix_collect_garbage.rb#L37-L59)

## Profile snapshot

At 17:12:28 UTC on December 13, all 13 direct SSH profile checks succeeded.
Each selector had two builder-local generations and therefore zero predicted
local deletions. The remote predictions below use numbered links and their
mtime, as confctl does. At sampling, runners 2 and 3 had active workers and
job markers and were still on their prior deployed systems. Refresh every
row against the accepted final rollout and again before its batch.

| Selector after `org.vpsadminos/` | Current ID | Profiles | Predicted removed IDs | Prior role-capable ID to preserve |
| --- | ---: | ---: | --- | ---: |
| `int.builder` | 47 | 9 | 39–42 | 45 |
| `int.cache` | 77 | 10 | 68–72 | 75 |
| `int.docker-registry` | 12 | 12 | 1–7 | 11 |
| `int.images` | 60 | 10 | 51–55 | 59 |
| `int.iso` | 65 | 10 | 56–60 | 64 |
| `int.www` | 73 | 11 | 63–68 | 72 |
| `proxy` | 93 | 12 | 82–88 | 92 |
| `int.gh-runner1` | 49 | 17 | 33–42 | 48 |
| `int.gh-runner2` | 49 | 16 | 34–43 | 49 |
| `int.gh-runner3` | 9 | 9 | 1–3 | 9 |
| `int.gh-runner4` | 7 | 7 | None | 6 |
| `int.gh-runner5` | 5 | 5 | None | 4 |
| `int.gh-runner6` | 3 | 3 | None | 2 |

The snapshot predicts 62 profile deletions across ten guests. None includes
the recorded prior role-capable IDs. The active and prior numbered links
resolved and their paths passed `nix path-info` on all 13 in a follow-up.
The prior paths are emergency references subject to the [rollback policy](design.md#interrupted-boot-rollback-and-integration).
Review any further recovery closure or transient consumer against the actual
plan. If a necessary profile generation enters the plan, defer that exact
host until the lead resolves whether the numbered generation or a separately
registered root for its closure is required.

An initial preparation probe used `nix-store --query --roots`. Its combined
stderr showed hundreds of dangling auto-root link cleanup messages. The
auto-root directory timestamps correlate this to runners 2, 3 and 5 at
17:14:01 UTC and runners 4 and 6 at 17:14:02 UTC. Runner 1's directory stayed
at 17:02:18 UTC. Parallel stderr did not identify per-host counts. Nix's
root traversal unlinks automatic links only when their immediate target is
missing. That branch does not delete a store object or unlink an existing
root target. The follow-up above used `readlink -e` and `nix path-info`.
Use those checks here. [Nix root traversal](https://github.com/NixOS/nix/blob/2.35.6/src/libstore/gc.cc#L242-L266)

## Lead execution and proof

The user clarified that all six runners should have generation rotation
without GC. This confctl pin enables GC by default for remote rotation,
so the runner command explicitly passes `--no-gc`. This avoids starting
maintenance GC during a CI job. The
pinned builder checkout and existing SSH settings are recorded in the
[builder staging receipt](rollout.md#builder-staging-and-build-preflight).

```sh
confctl generation rotate -lr --gc 'org.vpsadminos/{int.builder,int.cache,int.docker-registry,int.images,int.iso,int.www,proxy}'
confctl generation rotate -lr --no-gc 'org.vpsadminos/int.gh-runner{1,2,3,4,5,6}'
```

The two selectors cover the full fleet without overlap. Check strict SSH and
the refreshed system profile inventory for each host. Inspect the combined
plans before confirming, and preserve the current and known emergency
reference profiles. Check that the cache's periodic GC is idle before running
the non-runner batch. Verify the planned deletions, per-host GC completion
where requested, absence of runner GC in the rotate output, and exact
retained active and prior paths. Recheck common services, public cache and
the runner listeners after maintenance.

The pinned confctl text-mode GC progress reader references a missing
`Progress#line` method. A local fixture using the pinned classes reproduced
the failure and verified that the real TTY path reports remote success or
failure correctly. The GC batch uses builder SSH with a genuine PTY.
The runner batch can stay in text mode because it explicitly disables GC.
Review each batch's exact plan before confirming and retain the host
results plus the command exit status.

## Execution and verification

Both batches completed after the verified `master` fast-forward. They ran
from the builder checkout at the deployed revision `a754571a`. Confctl
exited zero for both batches. The non-runner TTY reported `done` on all
seven hosts. The runner preview explicitly showed `Garbage collection: no`,
and the runner command did not start a collector.
[Non-runner GC receipt](rotation-gc-receipt.log) · [Runner command log](rotation-runners.log)

| Batch | Remote generations pruned | Garbage collection |
| --- | ---: | --- |
| Seven non-runners | 39 | Passed on all seven |
| Six GitHub runners | 23 | Disabled on all six |

Runner 1 pruned 10 generations, runner 2 pruned 10, and runner 3 pruned 3.
Runners 4–6 had no generations eligible under the retention policy. The
26 builder-local generations remained available. Active and recorded recovery
profiles resolved and passed store checks on every host. The fleet kept its
accepted boot markers and exact running closures. Post-maintenance checks
passed for SSH revocation, common services, and all host roles, including the
public cache signature and NAR, the ISO, nine proxy TLS names, and the runner
listeners.
[Non-runner profile delta](rotation-delta-non-runners.log) · [Runner profile delta](rotation-delta-runners.log) · [Fleet health](post-maintenance-health.log)
