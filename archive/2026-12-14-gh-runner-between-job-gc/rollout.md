# Runner rollout

User direction covers graceful rolling activation and subsequent merge of
vpsfreecz/vpsadminos-org-configuration into master after all six verify.
Preserve existing jobs and retained /ci data. No input updates. Use the
exact feature commit and its flake.lock (confctl a5f0d8aa, nixpkgs ff8c1669,
vpsadminos 9f346619). The previous systems were observed on both
/run/current-system and /nix/var/nix/profiles/system. Keep their profile
generations as rollback roots and recheck before each switch.

| Host | Previous profile | Previous system in /nix/store |
| --- | --- | --- |
| gh-runner1 | 49 | 8x9gspd4dc6dfr9fd51rjh8kl18i2bb1-nixos-system-gh-runner1-26.11.20261212.ff8c166 |
| gh-runner2 | 50 | ihjdj1qv0zbvbls7bmlpf6pgm8yrixhy-nixos-system-gh-runner2-26.11.20261212.ff8c166 |
| gh-runner3 | 10 | grf5k4r2rz3dsxin8xa6h6m8n7xzhiff-nixos-system-gh-runner3-26.11.20261212.ff8c166 |
| gh-runner4 | 7 | v3vfhinfpm6im27w4v5x851xb2iskb1c-nixos-system-gh-runner4-26.11.20261212.ff8c166 |
| gh-runner5 | 5 | n50a4002kiqi7nml78r8rh3bmivk9fx6-nixos-system-gh-runner5-26.11.20261212.ff8c166 |
| gh-runner6 | 3 | nkgjfbs6qccj0qfjfvsmjlgkqc68ampr-nixos-system-gh-runner6-26.11.20261212.ff8c166 |

Prepare confctl builds and copies, reserve exact targets, verify mappings.
Gate starts with an owned runtime drop-in (Restart=no, reset
RestartForceExitStatus, negative ConditionPathExists on the drop-in
itself) and reload. Verify settings. Let a busy --once invocation finish.
An idle poll alone is insufficient. Fence dispatch before checking for
an acknowledgement, acquisition or worker. If uncertain, wait for a normal
--once exit. Require no remaining process or scheduled restart before
activation or rollback.
Stop the timer and verify no running collector before activation. Inspect
the dry activation. Keep the listener gated until expected system and
profile are live. Remove only the owned condition, reload systemd, start
the listener and check its journal for the GC decision and reconnection.

On a failed activation keep new jobs out, check system/profile and
restore the saved system and profile generation if necessary. Reenable
the matching timer if reverting. If work has already started, drain it
before rollback. Resolve pending operations before touching another host.

## Build outputs

The native build watcher for 87a433b ran the six-host confctl build
successfully (generation 2026-12-14--22-30-58). The first root check found
all six output paths absent. Re-realized the identical derivations with
nix-store --realise --add-root, then verified all six explicit roots and
six confctl roots using nix-store -q --roots. The service for each system
has the 60% pre-start check and neither legacy unit. Both sets of roots
on aitherdev protect the candidate during rollout. Remove the explicit
work/2026-12-14-gh-runner-between-job-gc/gcroots/restored/system{,-2..-6}
links and local confctl generations when all hosts are verified and the
source is integrated. Preserve prior and active remote profiles.

| Host | Candidate system | Explicit root |
| --- | --- | --- |
| gh-runner1 | /nix/store/2bwbsl5qmlbsj8798pzvpp0nnw06i0a1-nixos-system-gh-runner1-26.11.20261212.ff8c166 | system |
| gh-runner2 | /nix/store/w42268sy9mhxqvi4kxiw4vdm6pwaj3zk-nixos-system-gh-runner2-26.11.20261212.ff8c166 | system-2 |
| gh-runner3 | /nix/store/q9mhc4yl5bik4dv2j141xs4pfkjg2zdd-nixos-system-gh-runner3-26.11.20261212.ff8c166 | system-3 |
| gh-runner4 | /nix/store/gs9n556651ihwj6palsagpy0c3mnnpzf-nixos-system-gh-runner4-26.11.20261212.ff8c166 | system-4 |
| gh-runner5 | /nix/store/wi6hk2y3sya0kjis9lpk3xsrqfgj9q70-nixos-system-gh-runner5-26.11.20261212.ff8c166 | system-5 |
| gh-runner6 | /nix/store/ykkxgs9qzimf48908bvj6wdi0b93c4nq-nixos-system-gh-runner6-26.11.20261212.ff8c166 | system-6 |

## Execution

Confctl copied all six systems without activation. For each host i the
temporary remote root is /nix/var/nix/gcroots/2026-12-14-gh-runner-between-job-gc-i
with i replaced by the number. It points to the candidate shown above and
is removed after verifying the system profile root. Use dev-session
coordination for claims in this installed runtime. The workspace-host
wrapper supports status and guide only.

The lead selected gh-runner2 first to avoid another job at 93% usage.
Job 151997754071 was active when the runtime drop-in was applied. Both
generations mask sys-kernel-debug.mount. The NixOS dry switch lists the
existing container mount along with the intended runner and timer changes.
The three livepatch listeners have no matching workflow pending. For an
idle listener exclude dispatch on its single idle TCP poll, check its log
and empty receive queue again while stopped, then request graceful exit
and immediately release the temporary exclusion once the poll loop exits.
Verify no dispatch, listener, worker or residual rule.

At 21:49 UTC the 155/155 counter proved to be the examples within one
test of 107, not completion of the suite. Keep the existing worker on 2
running with restart blocked. Use the wait for serial switches of idle
specialists in the other pool. Keep one activation at a time and verify
it fully before moving on.

At 21:51 UTC gh-runner4 verified profile 8, skip at 7% and listening on
GitHub. Claim 7d546b95-7d56-46b6-a917-dc287f963903. The NixOS switch
unmounted the masked /sys/kernel/debug read-only projection provided
by the container host. Restored its sole symlink tracing -> ../tracing
on a read-only 4 KiB tmpfs with nosuid,nodev,noexec. Verified from the
listener's mount namespace. /sys/kernel/tracing remained available.
The runtime mount lasts until reboot or a later NixOS switch. For the
remaining runners save the original projection in a temporary bind
mount and restore the same source immediately after activation.
gh-runner6's dry run, drain, switch, health check, preservation and restore
succeeded. At 21:52:57 it began collection at 64%.

At 21:57:11 UTC gh-runner6 completed GC in 254 seconds (8,365 paths,
71.8 GiB freed, 64% to 3%). Listening at 21:57:15 on profile 4.
Claim 7c1ec7fe-c138-4a5f-92e6-7606087c2ca7. gh-runner5 on profile 6
skipped GC at 56% and was listening at 22:00:46. Claim
fc7b2321-0d11-41be-b85d-08e6e4806bc8. Preserved original tracing mount
on both. Each of 4, 5, 6 confirmed no acquired job before or during
graceful SIGINT exit, no temporary socket exclusions left, no timer or
GC service, no override, new system and active profile match, previous
profile retained and temporary remote GC root removed.

gh-runner2 claim 84fc29e8-68a6-4f93-a90c-4f679db50fbe. gh-runner3
claim bd8eaecc-9a24-47b6-8e9f-65e848f02b2a for job 151914596742.
Both accepted the runtime restart block with existing workers intact.
gh-runner1 finished job 151914596483 successfully and took 151881167724
at 22:00:26 before that host was scheduled. Let these finish normally.

At 22:09:38 UTC gh-runner1 was running job 151881167772. Blocked
restart and verified a normal exit and GitHub success at 22:10:02.
Claim ba0b2482-849b-412b-a48a-10fea15e0157. Preserved mount and profile
49. New profile 50. GC skipped at 52% at 22:11:02, connected and
listening at 22:11:06. GitHub and the live worker confirmed pickup of
151881167761 at 22:11:08. Original job 151927906170 remained queued at
this point with 32 queued jobs across the three kernel workflows.

At 22:22:59 UTC GitHub and gh-runner3 confirmed success for job
151914596742. Drained, switched, passed confctl health checks, restored
the original tracing projection and started GC at 61% at 22:23:33.
The still-running gh-runner2 job logged test failures incus/arch at
21:59 and driver/rspec at 22:17 UTC before activation of this feature.
No runner stop, job cancellation or test cleanup performed.
gh-runner1 meanwhile completed repeated successful handoffs with skips
at 52-53% between kernel jobs.

At 22:26:25 UTC gh-runner3 completed GC, 16,743 paths, 67.4 GiB freed,
61% to 42%. Profile 11. Listening at 22:26:28 and accepted job
151914596540 at 22:26:30. Temporary root removed after profile validation.

Original reported GitHub job 151927906170 succeeded on the new
gh-runner1 between 22:32:25 and 22:32:56 UTC. On runner2, driver/rspec
passed on its own second attempt. incus/arch#latest was an unexpected
success (the suite treats a mismatch of expectations as a failure).
At 22:38:41 UTC the suite reported 105 as expected, 1 unexpected and
1 still running. This precedes rollout on this host.

At 22:50:08 UTC GitHub reported failure for gh-runner2 job 151997754071
in Run tests and Evaluate test results. The listener deactivated at
22:50:09. The old timer started collection at 85% at 22:50:21. Stopped
the timer, left the service alone and held activation as planned. At
22:50:36 all three original kernel workflows had zero queued jobs.

At 23:01:05 UTC gh-runner2 completed its old collection successfully.
The old collector reported 31,813 paths and 211.8 GiB. Activated and
checked new profile 51 and previous 50. Preserved original tracing mount.
New service skipped at 35% and connected and started listening at 23:04:20.
All six passed confctl health checks. Final SSH audit at 23:04:39 UTC
verified the exact six candidate systems and profiles, active listeners,
60% startup check, absent timer/service and hooks, normal restart policy,
no drain or temporary rule or temporary root and working tracing links.
Prior profiles remain available. No job was interrupted by this deployment.
Complete inputs are pinned by the deployed 87a433b flake.lock, including
confctl a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17, nixpkgs_3
ff8c1669a92f2e940794464130164ea73ed8c9a6 and vpsadminos_2
9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2. The confctl display shows
e4bae1bd from a different nixpkgs node. The effective system is ff8c166.

At 23:09 UTC the repository claim 7a3191e7-5df3-4255-8722-56c311a64699
protected the fast-forward and SSH push. Fresh git ls-remote confirmed
refs/heads/master and the retained feature branch at the same final head
05f5b9b1da61be5e59a5812e7dc311f5e56a6b54. Local origin/master also
matches. The repository claim was released and verified. Integrated
lineage is via an identical patch and verified identical generated runner
units on top of e8a9f4cf8c8d345575f0590338f401ab58ce166d. The old
87a433b deployment is not itself an ancestor. See state.md for reviewed
equivalence, inputs and final tests.

Verified all six machine claim states and deployed bindings before
release, released and confirmed all six as released by 23:09:50 UTC.
Removed only the clean temporary merge worktree, the six session
confctl generations with --local --no-remote --no-gc, their dangling
current links and the six explicit local roots. The session, feature
worktree and local and published feature refs remain. The live and
rollback profiles remain on each host. No evidence cleanup or global
GC was run during local teardown. Final remote proof repeated at
23:10:33 UTC on 2026-12-14.
