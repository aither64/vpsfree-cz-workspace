# KVM existing-state contract

This note narrows the already accepted
[virtualization selection audit](candidates-virtualization-reaudit.md) to the
pre-existing-state questions for four approved KVM source groups. It is
source-contract evidence for implementation design, not payload, artifact,
qualification, activation, or rollout approval.

## Authorities and boundary

| Authority | Verified value |
| --- | --- |
| Downstream target | Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`, tree `98b471c891dfbc27ef5dcd9d1149f01564bd65b1` |
| Target config | SHA-256 `8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`; `KVM`, `KVM_X86`, `KVM_AMD`, and `KVM_INTEL` are modules, `KVM_SMM=y`, and nested SVM defaults on when `kvm_amd` is loaded |
| Stable interval | `v6.12.113` `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e` excluded through `v6.12.118` `b869a5313cbfe7102873d3de318ddb68675146d0` included |
| Source approval | `selection-approval-kvm.md`; source approval does not waive transition, existing-state, emitted-closure, or qualification gates |
| Prior audit | `candidates-virtualization-reaudit.md`, SHA-256 `e4170c999af8fa8cc43a4c41d361b563a71ce87b72200b56a4a42fd8a2844393` |
| Historical note revision | SHA-256 `93c88049d7b93eabd2bb02dd996cf2c5075894b3015c856d61c76d5b6b98fc01`; its source findings remain accepted, while this revision corrects the generic forward-transition inference |
| Prior transition revision | SHA-256 `8a95953b040c41e6e95122f70e0c3da3e264b22ccdc8ccdcccf0651050bc33b1`; this revision retains its source facts while removing routine intervention in user-owned container workloads |

The source review used the exact target tree and locally retained stable and
upstream objects. No fetch, build, producer, VM, fleet, or runtime inspection
was performed.

## Corrective source and source closure

| Group | Corrective source | Target object and module | Source replacement closure |
| --- | --- | --- | --- |
| [CVE-2026-99312](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99312.json) | [stable `f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a), first in 6.12.118; [upstream `c7c288d178cb0b78d3464a616b16b1aa0b316049`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=c7c288d178cb0b78d3464a616b16b1aa0b316049) | `arch/x86/kvm/x86.o` in `kvm.ko` | `kvm_vcpu_reset()` |
| [CVE-2026-98863](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/98xxx/CVE-2026-98863.json) | [stable `1e231eedb0c5aafdc8d96a816ec75554aa69004d`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=1e231eedb0c5aafdc8d96a816ec75554aa69004d), first in 6.12.117; [upstream `10180a277549339020b08000206092c07e0bff5a`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=10180a277549339020b08000206092c07e0bff5a) | `arch/x86/kvm/x86.o` in `kvm.ko` | static `vcpu_enter_guest()` |
| [CVE-2026-68081](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/68xxx/CVE-2026-68081.json) and [CVE-2026-99176](https://github.com/CVEProject/cvelistV5/blob/a7f798cc8a46e7a097b9e059df6e4d7e9719deb5/cves/2026/99xxx/CVE-2026-99176.json) | [stable `f42669f931a6f45e5918cf5e99989b9a6c65e655`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=f42669f931a6f45e5918cf5e99989b9a6c65e655), first in 6.12.114, [upstream `2f2312c422fd2695da772cecb30c69994b795964`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2f2312c422fd2695da772cecb30c69994b795964); [stable `f0c077c36fda9d498db39199e3997860e985efc8`](https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=f0c077c36fda9d498db39199e3997860e985efc8), first in 6.12.115, [upstream `c8f4cfe1cf93bce924e27f2abead7a4c4a487505`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=c8f4cfe1cf93bce924e27f2abead7a4c4a487505) | `arch/x86/kvm/vmx/nested.o` in `kvm-intel.ko` | one union replacement of `nested_vmx_enter_non_root_mode()` containing both corrections |

These are source and link-unit facts. Exact emitted symbols and positions,
inlining, imports, relocations, clones, and framework closure remain producer
and artifact-inspection gates.

## Existing-state findings

### CVE-2026-99312: stale SVM MMU role after reset

The target `kvm_vcpu_reset()` leaves `kvm_mmu_reset_context()` inside the old
`CR0.PG` conditional. The correction keeps the conditional TLB request but
resets the MMU context unconditionally after clearing CR0, CR4, and EFER. This
prevents an INIT received while nested SVM L2 has paging disabled from returning
to L1 with the L2 page role.

KVM calls this function for initial vCPU creation and for INIT-class events,
including accepted APIC INIT and the protected-state reset request. There is no
generic public KVM vCPU-reset ioctl. `KVM_SET_NESTED_STATE` is migration-state
restoration, not a substitute for this reset.

The source-supported targeted repair choices are:

- prove that every uncertain vCPU receives a VMM-supported, accepted INIT after
  the replacement has fully converged; or
- close all VM and vCPU file descriptors and destroy/recreate the VM after
  convergence.

A vague VM reset, module-state observation, or absence from a process listing
does not establish either condition. These are optional responses for an
actually suspected stale role, not routine activation or qualification gates:
vpsAdminOS does not control the KVM workloads owned by containers. An active VM
is not itself a forward-transition blocker. After convergence, the new reset
path prevents future stale roles; the livepatch does not claim that every old
role was clean or retrospectively repaired. Suitability remains subject to the
ordinary active-workload transition and artifact gates, not a mandatory INIT,
VM recreation, or historical-state census.

### CVE-2026-98863: cleared nested-page request with stale PFNs

In the target `vcpu_enter_guest()`, `kvm_check_request()` consumes
`KVM_REQ_GET_NESTED_STATE_PAGES`; a failed `get_nested_state_pages()` exits to
userspace without restoring the request. The correction re-pends the request
before that exit, so a later `KVM_RUN` cannot reuse PFNs left valid-looking but
stale and unpinned by the failed attempt.

Both VMX and SVM nested-state setters queue this request after accepting nested
migration state. Reissuing the exact accepted nested state after convergence is
therefore a source-supported repair only where the VMM already implements and
qualifies a lossless `KVM_GET_NESTED_STATE`/`KVM_SET_NESTED_STATE` round trip for
that VM. Otherwise destroy/recreate the uncertain VM. No generic current-state
query proves that an old failed request did not leave stale PFNs.

Those procedures describe possible targeted recovery when a workload owner is
able to use them; they are not routine activation gates. A currently active VM
does not by itself block forward activation, and convergence protects future
attempts. The livepatch does not claim that an old failed request was absent or
repaired. Suitability depends on clean active-workload transition and artifact
qualification, not a required nested-state round trip, recreation, or state
census.

### CVE-2026-99176: nested MMU left active on failed state load

On the target's `!from_vmentry` failure path,
`nested_vmx_enter_non_root_mode()` switches back to `vmcs01` and returns without
calling `nested_ept_uninit_mmu_context()`. L1 can therefore resume while
`vcpu->arch.mmu` and `walk_mmu` still select nested MMU state. The correction
restores both pointers to `root_mmu` before returning.

`vmx_set_nested_state()` begins by leaving nested operation, but
`vmx_leave_nested()`/`free_nested()` free the nested allocations and mappings;
they do not repair this already-wrong MMU pointer when guest mode has already
been left. A generic `kvm_mmu_reset_context()` is not a proven substitute: its
choice depends on the current nested-MMU indication and can preserve the wrong
context. No supported in-place generic reset has therefore been established.

Destroy/recreate can discard an uncertain VM when its owner chooses that
recovery, but vpsAdminOS cannot require it for user-owned container workloads.
Nor does routine activation require proving that no old affected
`KVM_SET_NESTED_STATE`/RSM path ran. The union prevents future instances after
convergence without claiming to repair an old wrong pointer. An actually
failed or unreliable system follows the ordinary fence/reboot recovery
boundary. Suitability remains conditional on the same-function union's clean
active-workload transition, not on workload intervention.

### CVE-2026-68081: nested-VMX map references can outlive VM teardown

The target maps APIC-access, virtual-APIC, and posted-interrupt pages into three
stored `kvm_host_map` values while preparing VMCS02. The old invalid-guest-state
failure path returns without unmapping them. Repeated old retries can call
`kvm_vcpu_map()` again and overwrite a stored map without first releasing its
prior PFN reference. Later corrected cleanup, `free_nested()`, or VM destruction
can release the maps still recorded in the vCPU, but cannot recover a reference
whose only record was overwritten.

The correction unmaps all three current maps with the appropriate dirty flags
and clears `pi_desc` on the failure path. It prevents new leaks after full
convergence, but it cannot prove or repair a previously lost reference.

Stopping or recreating VMs cannot recover a reference that was already lost.
That source fact does not require a historical-state census or routine
workload intervention: after convergence, the new failure path prevents future
leaks even for active VMs, without claiming that prior retries were harmless.
An actually observed unexplained resource loss follows clean-host or
native-fixed recovery. Suitability remains **conditional** on prospective
active-workload transition and artifact qualification, not on proving the
absence of every prior retry or imposing a clean boot before activation.

## Common transition contract

All vCPU ioctls, including `KVM_RUN` and `KVM_SET_NESTED_STATE`, hold
`vcpu->mutex`. That serialization prevents concurrent ioctl execution on one
vCPU; it does not roll back state left by a completed old-generation call.
Ordinary KLP active-frame consistency keeps an executing function on its old
implementation. These corrections change no persistent structure layout or
public state format, so active VM objects can cross forward convergence without
a representation or mixed-generation incompatibility. An old call can finish
and leave old bad state; after full convergence, the replacements prevent
future faulty executions. The inability to repair historical damage is not a
routine INIT, state-round-trip, recreation, no-active-VM, admission-denial or
clean-boot prerequisite for applying these preventive fixes.

The supported transition contract leaves user-owned container workloads
running. Qualification starts ordinary disposable KVM workloads before forward
activation, proves their progress and system stability across every converged
stage, and keeps them running through supported reverse convergence. A separate
late-module-load case proves that KLP applies the exact replacements before a
target module becomes usable or that the module load fails closed. It may also
exercise ordinary VM creation, nested entry/exit, state save/restore, INIT,
teardown and recreation, but none is a prerequisite imposed on customer VMs.
It does not reproduce the vulnerable failures or claim historical-state
cleanliness.

Reverse replacement is representation-compatible. Reopening a vulnerability
does not by itself prove a mixed-generation crash hazard or justify stopping
user workloads. Supported reversal therefore also requires ordinary active-VM
continuity, convergence and fatal-noise refusal. If exact source or artifact
evidence reveals that a particular correction cannot transition safely with
an active workload, that correction is unsupported as a livepatch instead of
being qualified by customer intervention. An actually failed or unreliable
system, unexplained KVM Oops, stale MMU/PFN symptom, suspected lost reference
or failed convergence uses the existing fence/failover/native-fixed reboot
recovery; loading or reversing the livepatch is not recovery. The four source
groups do not by themselves establish runtime safety.

## Already-established mappings for the implementation brief

The accepted virtualization audit also established the following source
mappings without producer or artifact proof:

| CVE | Source function(s) | Object/module and remaining closure gate |
| --- | --- | --- |
| CVE-2026-31592 | `sev_mem_enc_register_region()` | `arch/x86/kvm/svm/sev.o` in `kvm-amd.ko`; exact emitted symbol/import closure remains open |
| CVE-2026-46032 | `nested_svm_vmexit()` | `arch/x86/kvm/svm/nested.o` in `kvm-amd.ko`; exact emitted closure remains open |
| CVE-2026-46059 | `nested_vmcb02_prepare_control()` | `arch/x86/kvm/svm/nested.o` in `kvm-amd.ko`; exact emitted closure remains open |
| CVE-2026-46071 | `svm_copy_lbrs()`, `nested_vmcb02_prepare_save()`, and `nested_svm_vmexit()` | `arch/x86/kvm/svm/svm.o` plus `svm/nested.o` in `kvm-amd.ko`; all three helper/caller functions are required. No source-proven inline gap is known, but the linked module must confirm the union. |
| CVE-2026-64283 | `kvm_gmem_bind()` plus its declaration | `virt/kvm/guest_memfd.o` in `kvm.ko`, with `virt/kvm/kvm_mm.h`; the header and implementation must agree, and linked caller/import closure remains open |
| CVE-2026-64513 | correction centered on `apic_update_ppr()` and the sregs/LAPIC setter ordering | `arch/x86/kvm/lapic.o`, `regs.o`, and `x86.o` in `kvm.ko`; the exact target adaptation and emitted caller set remain unassessed and must not be inferred from source filenames |

No exact symbol positions, inlining, imports, relocations, clone set, or complete
module closure are claimed for this table. Those are explicit implementation
proof gates.

No kernel source, vpsAdminOS source, payload, catalog, Git ref, index, runtime,
fleet, advisory, or production state was changed by this investigation.
