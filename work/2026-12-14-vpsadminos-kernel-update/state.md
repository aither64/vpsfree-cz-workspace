---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.122

Current phase: repaired-head product verification passed and Package V is
accepted. The repaired OS head
`78f9de38f373ee729a2f54e35d753974e79d98f1` passed independent re-review
and was published on the dated feature branch. Its exact Linux source is
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`. Both exact matrix builds, their
814-path signed remote closure union, exact local roots, static ABI checks and
the required repaired-head focused guests passed. The immutable Linux version
branch is published. Staging integration remains lead-owned and pending renewed
user approval for the material lockd compatibility repair.

- [x] Identify the exact predecessor and target and release the Linux brief.
- [x] Prepare downstream Linux source and vpsAdminOS catalog and pass applicable quick checks.
- [x] Complete independent review of the original candidate.
- [x] Prepare the NFSv3 compatibility change and re-review the new exact heads.
- [x] Pass product build and focused runtime verification.
- [x] Publish the verified Linux version branch.
- [ ] Fast-forward vpsadminos `staging` after renewed integration approval.

The remote default is `staging` at
`4150aa5a9d529d190cbd6780fd080666b4f35110` at initial inspection.
Its stable selector is 6.12.121. The downstream
`refs/heads/vpsadminos-6.12.122` was absent at the initial remote check and is
now published at `94dbb72c4b3a0c0dff5062e710206b688087d0ad`.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| [Linux replay and dated candidate](linux-replay.md) | implementer0 | Accepted | Candidate SHA and archive bytes established. Independent review and product verification pending. |
| OS catalog and quick checks | implementer0 | Accepted | Exact final two-file update, trusted hooks and both-mode metadata checked. |
| Independent final review | reviewer0 | Accepted | No findings. Both complete histories, exact inputs and staged scope accepted for testing. |
| [Focused verification execution brief](verification.md) | implementer1 | Accepted | Exact matrix/cache identities, local equality, roots, ABI and all required focused native coverage passed. Ordinary broad CI tail remains supplemental and in progress. |

Both projects have registered worktrees under
`worktrees/2026-12-14-vpsadminos-kernel-update/` on the same-named branch.
Linux started at the packaged 6.12.121 source,
`06c6191d104083b0d667f12bc3b7e9df20f2c397`. The OS worktree started at the
initial staging SHA. Its post-checkout hook requested a normal Overcommit
signature after the worktree and registration were created. Implementer0
inspected and signed the current configuration with Overcommit 0.76.0 in the
vpsAdminOS Nix shell. The actual post-checkout, pre-commit
(including KernelEntryCorrectness), and empty-input pre-push hooks passed.

The [Linux replay record](linux-replay.md) accounts for all 50 predecessor
commits. The full changed lines, file modes, order, author metadata and
messages carry forward. The scratch continuation recovered from the partial
clone stall at pick 44. The dated Linux topic was published over SSH, and
its fresh remote SHA matched `36e5266936bce294612791d92b1b0c56ea85a8fe`.
The canonical Nix prefetch recovered from HTTP 429. Its flat SHA-256,
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`, matches an independent hash of the same archive. The archive's Makefile
reports 6.12.122. The temporary
source root is recorded with its path and consumer in the replay record.

The kernel-build fixture's incompatible-`osPkgs.hello` negative case fails
the same way on initial staging and on the candidate under Nix 2.35.6.
The fixture and the module producing the missing `kernelBuild` attribute
are byte-identical across those trees. Keep this baseline failure in review
and require the candidate-specific selection, source and CI input checks.

GitHub has no required staging contexts. Verification still requires both
target build closures, the exact-target guest checks in the brief, and
resolution of relevant failures. The older-boot transition is part of
future rollout qualification.

Progress response `quick-check-status-polling`: The implementer's completion
report supplied the exact committed candidate and quick results. The lead
verified its clean status and one-commit selection diff, then dispatched
independent review.

## Independent review outcome

Retained reviewer0, GPT-6.2 Sol/xhigh, completed all four lanes. Overall
risk is high due to host behavior, tenant boundaries, the module ABI and
ZFS. Linux review covered the old and new exact ranges and all 50 logical
commits. The sole context difference around the BPF declaration preserves
both declarations. The OS result is one atomic, two-file catalog change.
The reviewer found no obsolete history, repeated update streams or
migrations. Existing permanent docs own maintenance, versioning and
rollback guidance. The reviewer independently reproduced the baseline
negative fixture failure at both OS commits and confirmed the selected
derivation metadata. No findings or remediation.

## Feature publication and checks

The reviewed OS head was published through the normal pre-push hook on the
dated vpsAdminOS branch and verified by fresh SSH remote equality. Staging
still matched `4150aa5a9d529d190cbd6780fd080666b4f35110` before the push.

| Exact-head run, attempt 1 | Selected evidence | Runtime observer |
| --- | --- | --- |
| [49362826894](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894) | The full kernel matrix passed. Jobs 151914596483 (external) and 151914596742 (built-in) both built and published signed closures. | `2a8434c3-389c-487c-899d-08b23aabed34` |
| [49362826700](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700) | The toplevel build failed to fetch the Linux archive (HTTP 429). The VM job was skipped. | `3cd5130b-e9b1-42ae-b738-83389682fa2f` |
| [49362826952](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952) | Livepatch qualification passed. Discovery confirmed zero affected numbered sets for the exact two-file range. | `cf9912d0-c69b-4e31-b57b-b99b80611ee4` |

Livepatch discovery job `151914336925` passed. Artifact `16801885931`
has the exact OS source revision and two-file push range. The selected
and affected qualification plans both report zero sets and empty matrices.

Ordinary CI job `151914336940` failed before kernel compilation while
fetching the exact reviewed Linux archive. The job logged four HTTP 429
responses and the fixed-output dependency failed. Its preceding checks
passed and the downstream VM job was skipped. The fetcher and workflow
match staging, which selects the prior source archive. The pinned
candidate source is rooted locally, and an independent fresh byte hash
matches the catalog. See the [CI diagnosis](verification.md) for the
failed log and exact comparisons. No rerun was initiated.

All three acknowledged runtime-owned CI observation. Durable observer records
bind the exact run, attempt and OS commit. Implementer1 owns job-level evidence
and preparation of the local fallback under the accepted verification brief.
The lead launches any long local commands through the watcher workflow.

## Local target build

The exact matrix rows and ordinary OS build were still queued at the
pre-launch recheck. Both expected toplevel cache queries returned 404 and
no matching local compiler was visible. The exact two-installable dry run
reported 47 builds and three small fetches. The new Linux source warrants
the verification procedure's intentional-kernel-build exception. Use two
12-core slots in one daemon request so both modes share dependency work.

Monitor operation `8f511ea2-c967-4f90-bd7d-84824cd6135a` acknowledged native
GPT-6 Luna/low execution with the selected full-access policy and native
launch receipt. It owns the exact closure invocation at OS
`e45fff3c7085e992a370f3afac89a5315f411485`. The two planned local roots are
under `gcroots/package-v-e45fff3-local1/`; log output is under
`artifacts/package-v-e45fff3-local1/`. The operation uses the same pinned
flake output targets as CI and expects only the two new 6.12.122 kernel
variants, their source/packaging dependencies and their paired ZFS build.

The local closure operation completed with exit 0. Both realized
toplevels match the exact pre-reviewed identities and the two links
under `gcroots/package-v-e45fff3-local1/` are registered roots.
The [verification record](verification.md) identifies the kernel, dev
tools, configuration, source and ZFS inputs for each mode.

## Focused guest verification

Native VM operation `ba42cef1-dedb-4651-a1ca-981a5c4d01ee` failed before
selection or guest execution. The command adapter did not preserve the
multi-line shell quoting. The clone and VM state remained clean. Put the
same verified command in an ignored script and checked its syntax with
`bash -n`. The new native operation
`320de3fc-b48c-4c1c-aa41-e5f329234ac8` invokes that script at exact clean
detached clone `/tmp/vp.SrJ9Yd/os` with state under `/tmp/vp.SrJ9Yd/vm`.
It runs the repository CI config and verifies the four selected cases
before testing. A fresh GPT-6 Luna/low utility and launch receipt were
verified. Both exact matrix jobs were active at initial VM launch.

Local ABI inspection passed for both rooted outputs. Built-in ZFS is
`CONFIG_ZFS=y`, has built-in module metadata and has no loadable ZFS
module. The external package resolves to the selected 6.12.122 provider
and has exact vermagic. All 327 imports supplied by its kernel's symbol
table match CRCs. All retained input links resolve within their respective
closures. Implementer1 owns remaining signed cache and guest evidence.

The exact external matrix job published its signed closure and profile.
All 799 store path names and reference lists match the local build.
The Linux out, Linux dev and initrd paths have different NAR hashes due
to build-generated signing keys. The comparison matched the extracted
kernel outside the certificate list, all 4,899 unsigned module payloads,
all 69 changed initrd module payloads, and the complete ZFS/SPL outputs.
Representative signatures verified against their respective compiled-in
certificates. The [verification record](verification.md) retains the
exact audit and the distinction between local booted and signed bytes.

The built-in matrix job also published the expected signed toplevel and
profile. All 803 paths and references match. Six NARs differ, including
the two shared plain-kernel/development paths. The built-in boot kernel,
development output and initrd differences follow the same kernel-module
signing comparison. The retained ZFS configure output differs only in
build environment metadata and probe-log ordering. Its generated
configuration header matches byte-for-byte. Both exact target jobs and
their signed publication checks passed.

## NFSv3 runtime finding

The local NFS suite passed cases 1–54. Case 55 timed out at about 15
minutes after the holder was told to release the lock. The candidate
shell trace shows a successful FIFO release followed by repeated failed
nonblocking flock acquisition and exit 124. Later immediate cases in the
same fixture appear to cascade from the stopped container. Preserve their
individual results until diagnosis concludes. The case and the complete
NFS test passed on exact staging/6.12.121, run `49343406268`, attempt 1,
job `151997754071`. An upstream NLM notification path changed in the
candidate. Merge remains gated on a resolved relevant finding.

The focused batch is terminal, exit 1. CPU affinity (native and 32-bit),
module autoload, and the two ZFS boot modes all passed. Their actual guest
input paths are being recorded for reuse. The NFS test failed in case 55,
with immediate failures in the same fixture after the timeout. The final
NFSv3 forced-stop/restart example passed, as did cases 60–65.

Progress response `nfsv3-lock-release-wait`: The original watcher has
joined. Released the pre-reviewed seven-case candidate diagnostic using
the already rooted image. Native operation
`98b5f8c5-ecbe-41bb-9033-ff9b0b650cbf` runs the reviewed fixture and unchanged
assertions with a host-only observation overlay. It compares release,
peer ownership and RPC behavior with the exact staging pass available
as control. Implementer1 owns diagnostic evidence. The architect's
conditional resolution in [design.md](design.md) remains gated on a
causal trace or other sufficient evidence.

The candidate trace shows that the surviving client successfully released
its original lock on tmpfs. With the waiter stopped and no matching server
CANCEL received, lockd granted the same deferred request to the departed
client. The new server lock persisted, the notification RPC was attempted,
and the surviving peer's reacquisition kept failing. Independent source
and trace checks agreed. No matched baseline trace was needed given the
intact candidate trace and the exact staging pass.

The lead released the repair to implementer0. It restores the prior
server-side NLM polling route for generic filesystems. It preserves
explicit filesystem async opt-ins and the existing downstream client
cancellation. Healthy Linux waiters can again take up to a poll interval.
Callback-only clients retain the predecessor's limitation.

The targeted diagnostic finished, exit 1. Its six setup/dependency
cases passed. The original seventh NFSv3 lock reacquisition case failed
after 953 seconds. The command separately flagged a dirty marker caused
by the wrapper's generated symlink. Exact tracked snapshot, fixture and
guest identities matched the first VM batch.

The repaired Linux head is `94dbb72c4b3a0c0dff5062e710206b688087d0ad`,
tree `55cbc2f6b84b872a82545a48f85d1d76489bddfe`. It adds one lockd
commit on top of the exact 50 previous downstream commits and is the
verified SSH head of the dated Linux candidate. The canonical flat
archive hash is `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`.
The repaired OS head is `78f9de38f373ee729a2f54e35d753974e79d98f1`, one
commit over the same staging base, with only the source rev/hash changed
from the first catalog candidate. The first heads are retained at
local backup refs. Normal catalog, package and hook checks passed.

Reviewer0 retained GPT-6.2 Sol/xhigh and all four applicable lanes for
the updated committed ranges. No long repair checks have started.

## Integration preparation

Saved the portal comparison for vpsAdminOS at
`4150aa5a9d529d190cbd6780fd080666b4f35110..78f9de38f373ee729a2f54e35d753974e79d98f1`.
Prepared the session-owned detached target at
`/tmp/vp-612122-integrate.reNu1n/vpsadminos`, verified its clean baseline
against fresh remote staging, compared hook sources across the exact range,
and signed the integration worktree's trusted Overcommit configuration.
The target checkout is disposable once the integration receipt is complete.
Recheck the remote and target under the claim before making changes.

At 2026-12-15 05:10+01:00, the lead published the immutable Linux version
branch `refs/heads/vpsadminos-6.12.122` by a non-force SSH push. Fresh remote
reads show both the dated candidate and version branch at
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`.

The user's initial instruction explicitly authorized vpsAdminOS default-branch
integration after verification. The later lockd compatibility policy materially
changed the reviewed patch. The Git procedure therefore requires renewed user
approval before the `staging` fast-forward. No repository claim is held while
that approval is pending.

## Repaired-head review and feature publication

Reviewer0 completed all four lanes on Linux
`d55bde4653692400e0cbb40c5400b295da34bf82..94dbb72c4b3a0c0dff5062e710206b688087d0ad`
and vpsAdminOS
`4150aa5a9d529d190cbd6780fd080666b4f35110..78f9de38f373ee729a2f54e35d753974e79d98f1`.
Risk remains high due to NFS lock ownership across tenant shutdown.
There were no Blocking or Important findings. One advisory noted that the
prepared native evidence collector could accept missing guest records.
Implementer1 owns the acceptance correction. Require each tested guest's
booted source and payload evidence before crediting its runner result.
The reviewed histories have no obsolete commits, repeated streams or
migrations. See the [repaired review packet](review-packet.md).

Replaced the dated OS feature ref with a lease bound to the exact first
published head, after preserving the first candidate in its own local
backup ref. The normal pre-push hook ran. Fresh SSH equality proves the
repaired OS head, and the saved portal comparison now uses that head.
The old history remains traceable through the backup and original CI.

| Repaired-head run, attempt 1 | Selected evidence | Runtime observer |
| --- | --- | --- |
| [49432037018](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037018) | Full matrix passed. Exact targets 152159573809 (external) and 152159573831 (built-in) published the expected signed 799-path and 803-path closures. | `decf4391-156d-4c64-b2a2-3085b403dcb7` |
| [49432037012](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037012) | Exact-head Build OS job 152159359599 passed all checks, build, cache and profile steps. Broad test job 152199010203 remained in progress at the 05:11+01 read. | `d2c3aec9-a037-45b0-98ce-53dc95dd79bd` |
| [49432037123](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037123) | Qualification passed. Artifact 16828443787 confirms zero affected sets on the repaired pin-only branch update. | `dd488d8f-0aab-4c46-81af-04184dba2d40` |

Runtime-owned observer registrations are durable and bind the exact repaired
OS SHA, workflow, run and attempt. The lead-owned native batch completed once
with `batch.exit` `fullNfs=0`, `secondary=0`; every phase's runner and evidence
collector exited zero. Connected NFSv3 handoff passed 1/1, the unchanged NFS
suite 66/66, CPU view 165/165, module autoload 16/16 and both ZFS boot modes
2/2. Eight machine logs have exactly one launch, exit, direct-boot marker and
zero status; seven stable receipts bind the exact repaired Linux head and the
auxiliary cgv2 receipt binds its expected unstable pin. The connected trace
has zero overruns or drops and proves contention, holder release, waiter
progress, exclusion, relinquish and final peer reacquisition. See the
[verification record](verification.md#repaired-exact-head-native-batch-passed).

All 93 regular batch evidence files are covered by
`artifacts/package-v-lockd-repair/all/SHA256SUMS`. Exact signed roots, source
root, `/tmp/vpr.Sy3sPU` scratch and evidence remain retained; no cleanup has
run. Next action: lead acceptance and delivery sequencing. Keep tracking the
supplemental broad CI tail and diagnose any later relevant failure before
promotion.
