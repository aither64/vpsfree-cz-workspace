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

In the pinned builder checkout, export the existing `CONFCTL_SSH_CONFIG`
and `NIX_SSHOPTS` from [builder staging](rollout.md#builder-staging-and-build-preflight).
Use the existing pinned Nix shell and review the current machine list. The
following batches are disjoint and cover all 13. Their brace patterns were
checked against confctl's `File.fnmatch?` with `FNM_EXTGLOB`.

```sh
confctl generation rotate -lr --gc 'org.vpsadminos/{int.builder,int.cache,int.docker-registry,int.images,int.iso,int.www,proxy}'
confctl generation rotate -lr --gc 'org.vpsadminos/int.gh-runner{4,5,6}'
confctl generation rotate -lr --gc org.vpsadminos/int.gh-runner1
confctl generation rotate -lr --gc org.vpsadminos/int.gh-runner2
confctl generation rotate -lr --gc org.vpsadminos/int.gh-runner3
```

1. Run the seven non-runners first. Check that the cache's periodic `ci-gc`
   and other store maintenance are idle. Capture the full plan, GC results
   and exit status. Preserve current and required recovery targets.
2. With a fresh empty-deletion prediction, process runners 4–6 together.
   If any becomes eligible for GC, move it to its own fenced slot and
   rebuild the group selector from the remaining exact names.
3. Process GC-eligible runners one at a time in whichever order they drain.
   The command bypasses the repository's job marker and flock. Before
   confirming an eligible runner, ensure no active job or GC and prevent new
   dispatch for the full operation. Use provider admission control if
   available or the lead's [idle-stop-reconcile gate](design.md#runner-maintenance-and-proxy-activation)
   under its documented residual race decision. Restore and verify that
   runner's listener before moving to the next eligible one. If a runner is
   busy or there is no verified maintenance window, defer its own command
   until safe. An idle sample alone leaves a job-admission race.
4. Record the exact selector set and pre/post profile IDs, pruned IDs, and
   per-guest GC status or reason for no GC. For a legitimate no-op prove
   strict SSH, a fresh readable profile list, no eligible host or local
   deletions and unchanged state afterward. For a pruning result compare actual
   deleted IDs and GC completion to the accepted plan. Capture plain per-host
   CLI summaries via non-PTY output when practical. If interrupted or a host
   is missing, reconcile actual links and command effects before retrying.
5. Verify the same exact active, booted, profile and next-init paths and
   valid retained recovery objects. Recheck the relevant
   [service probes](health-probes.md), including cache HTTP, signed narinfo
   and a rooted NAR, and restored runner connectivity. Record space reclaimed
   where available and release settled ownership through the lead.

The lead accepted disjoint batches to avoid running the direct GC while a
runner has a job. The exact command with these selectors still covers all 13
systems. The upgrade will merge before any rotation command is confirmed.
