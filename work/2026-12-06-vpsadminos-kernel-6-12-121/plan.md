# 2026-12-06-vpsadminos-kernel-6-12-121

## Goal

# Update vpsAdminOS to Linux 6.12.121

Update the vpsAdminOS stable kernel from 6.12.120 to the released Linux
6.12.121 target, following the repository's kernel-update and publication
procedures. Use the `2026-12-05-gc-affinity-regression` session as read-only
reference for the already-reviewed affinity defect, source patch, tests, and
verification limits; do not mutate or take ownership of that session.

The 6.12.121 kernel source must include the agreed CPU-affinity correction
natively. Port the accepted short-buffer behavior to the exact 6.12.121 source
rather than reusing, relabeling, or depending on any 6.12.113/6.12.120
livepatch artifact:

- cover native and IA32/compat `sched_getaffinity` syscall paths;
- accept a userspace buffer smaller than the host kernel cpumask when it is
  large enough for the container's virtual/visible affinity mask;
- retain `EINVAL` when the buffer is too small for the virtual mask;
- preserve wide-buffer success, complete zeroing/copy semantics, `EFAULT`
  behavior, namespace/container authorization, and the existing in-kernel
  helper contract;
- prevent disclosure of host-only CPU bits or uninitialized bytes;
- retain ordinary host behavior when no CPU virtualization applies.

Create a design and verification brief before implementation. Establish the
exact upstream/downstream 6.12.121 source revision, archive hash, config,
toolchain and ZFS compatibility. Inspect whether 6.12.121 already contains any
related upstream change and adapt only with evidence. Publish the exact kernel
source on the repository-prescribed Linux version branch and bind the
vpsAdminOS catalog to that exact revision/hash.

Exercise the native fix in the existing relevant CI path. Add/adapt the
version-owned 6.12.121 `kernel/cpu-view/short-affinity` selection so ordinary
CI for the stable 6.12.121 kernel runs that existing CPU-view contract and
expects short-buffer success natively. Keep exact-version selection
unambiguous, retain native and IA32/compat raw probes plus wide-buffer controls,
and do not hide the coverage in a bespoke workflow or only in livepatch
qualification. Preserve the older version-owned native-failure/livepatch-pass
contracts for kernels where they remain applicable.

Do not pollute general product documentation with the test inventory. The
acceptance evidence must also cover virtual topology/quota behavior,
ordinary-host controls, kernel identity, module/ZFS compatibility, and the
repository's required kernel-update checks. Reuse shared probes where suitable.
Run quick checks, independent mandatory review, then the justified focused/CI
lanes. Stop unexpected or unexplained kernel/producer builds and preserve exact
build/cache identities.

Keep history coherent and reviewable. Push development branches over SSH.
Do not merge into a default branch, deploy, activate on production, or retire
the existing livepatch releases without separate explicit authorization.

Report exact revisions, branches, checks, remaining qualification limits, and
the stable session portal URL.

## Affected repositories

- `linux`: downstream 6.12.121 source, exact version-branch publication.
- `vpsadminos`: stable catalog selection and version-owned CPU-view CI contract.

## Approach

Follow repository `skills/update-kernel/SKILL.md`, kernel update process and patch-series policy. Architect owns the design and verification brief before implementation; retained implementers own complete source and OS/CI packages. Run quick checks, independent mandatory final review, then justified focused/CI checks. Publish development branches over SSH and the validated exact Linux version branch.

## Decisions

- Later conditional approval authorizes vpsAdminOS→staging after corrected tests/workflows pass. No Linux default/series integration, production deployment/activation, livepatch retirement or session lifecycle action is authorized.
- Reference material remains read-only. Sensitive reference content stays in chat or verified ignored, untracked local files; tracked deliverables use the user requirements and independently inspected public sources.

## Compatibility and deployment

Preserve older kernel entries and their version-owned native/livepatch contracts. Keep source/config/toolchain/ZFS identities exact, retain helper and host contracts, and assess mixed-version and rollback limits. Deployment is out of scope.

## Documentation

Design, checks, revisions and qualification limits belong in session records. Test rationale belongs in owning registration/source comments; general product documentation will not become a test inventory.

## Testing plan

Design brief will select bounded checks for native and compat affinity, virtual topology/quota, ordinary-host behavior, identity and modules/ZFS. Unexpected or unexplained producer/kernel builds must stop for diagnosis. Preserve exact evaluated derivations, inputs and cache identities.

## User correction after initial publication

The user explicitly superseded the earlier .121 version-owned selection: native short-affinity success must be a general stable-kernel contract in normal CI, following stable updates. Preserve older version-owned failure/livepatch-pass behavior with unambiguous legacy selectors. Remove the .121-specific native test. The user also requested proof that the published Linux branch actually contains the affinity fix; perform a bounded fresh public-source/ref verification and explain its folded logical-owner location. No other authorization changes.

Further user clarification: no standalone test. Integrate native short-buffer assertions into existing CPU-view testing in normal stable CI; remove the separate .121 test and do not replace it with a new standalone generic selector. Preserve existing legacy failure/pass tests.

## Conditional integration approval

Current user instruction: “yup, ok. so, after you fix the test... and workflows are passing, this can be merged. if you're going to have to rebase, then do just targetted verification, not the whole run again.” This authorizes vpsAdminOS integration into its default `staging` after corrected existing CPU-view coverage and successful workflows. It does not authorize deployment, production activation, old-livepatch retirement, Linux default/series merge or session lifecycle actions. A needed patch-equivalent rebase uses targeted affected verification and retained applicable review/CI evidence, not another full run. Material source/scope changes retain affected-review requirements.
