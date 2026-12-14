---
lifecycle: active
---

# vpsAdminOS stable kernel 6.12.122

Current phase: product verification. The independent final review of OS
`e45fff3c7085e992a370f3afac89a5315f411485` and Linux
`36e5266936bce294612791d92b1b0c56ea85a8fe` completed with no findings.
The [review packet](review-packet.md) records the exact source and tests.

- [x] Identify the exact predecessor and target and release the Linux brief.
- [x] Prepare downstream Linux source and vpsAdminOS catalog and pass applicable quick checks.
- [x] Complete independent final review.
- [ ] Pass product build and focused runtime verification.
- [ ] Publish the verified Linux version branch and fast-forward
  vpsadminos `staging`.

The remote default is `staging` at
`4150aa5a9d529d190cbd6780fd080666b4f35110` at initial inspection.
Its stable selector is 6.12.121. The downstream
`refs/heads/vpsadminos-6.12.122` was absent at the initial remote check.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| [Linux replay and dated candidate](linux-replay.md) | implementer0 | Accepted | Candidate SHA and archive bytes established. Independent review and product verification pending. |
| OS catalog and quick checks | implementer0 | Accepted | Exact final two-file update, trusted hooks and both-mode metadata checked. |
| Independent final review | reviewer0 | Accepted | No findings. Both complete histories, exact inputs and staged scope accepted for testing. |
| [Focused verification execution brief](verification.md) | implementer1 | Accepted | Use exact-head CI evidence or the bounded native fallback after final review |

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

Progress response `nfsv3-lock-release-wait`: The existing timeout fired.
Implementer1 preserved the original guest logs and is narrowing the
reproduction with the exact base result. Implementer0 independently
examines the exact Linux increment and possible causal path. The current
runner continues through independently useful guests without a duplicate
run.

## Integration preparation

Saved the portal comparison for vpsAdminOS at
`4150aa5a9d529d190cbd6780fd080666b4f35110..e45fff3c7085e992a370f3afac89a5315f411485`.
Prepared the session-owned detached target at
`/tmp/vp-612122-integrate.reNu1n/vpsadminos`, verified its clean baseline
against fresh remote staging, compared hook sources across the exact range,
and signed the integration worktree's trusted Overcommit configuration.
The target checkout is disposable once the integration receipt is complete.
Recheck the remote and target under the claim before making changes.

Next action: retain the three independent guest results and resolve the
NFSv3 lock reacquisition failure with a targeted check. Publish the exact
version branch and merge staging only after the relevant failure is
corrected or shown unrelated with positive verification.
