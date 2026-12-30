# Retained-kernel ucount limits: bounded feasibility assessment

**2026-12-30 · implementer1 · planning evidence for lead acceptance.**

## Decision and scope

The enforcement hook is a credible investigation candidate on all six supplied
source pins. **Defer every actual backport.** A code-only redirect does not supply
the proposed runtime interface and state lifecycle. Neither a companion module
nor an extension of the livepatch framework is proved safe or supported by the
inspected producer, admission rules and manager. No ordinal is selected or
reserved, and the simpler lineage of 6.12.121 is not an execution decision.

This assessment owns only this file. [plan.md](plan.md) remains unchanged;
[design.md](design.md) owns the proposed feature contract. Exclude 6.12.48. Keep
the node default of 256 and all other defaults unchanged; 1024 is only an example
for a later disposable test. No customer, node, requested value or usage is known.
No product edits, prototypes, builds, tests/CI, module loads, qualification,
activation, release, integration, rollout or customer changes were performed.
Technical feasibility would not authorize any of them. A blocked backport stays
deferred; no native update or reboot fallback is proposed.

## Evidence boundary, provenance and freshness

- Identity was verified with `dev-session current` as
  `2026-12-30-ucount-limits`, matching the trusted workspace binding. There are no
  session product worktrees. Source inspection used the existing bare
  `repos/vpsadminos.git` and `repos/linux.git`; compiled inspection used existing
  local Nix store outputs only. This is not a running-host or deployed inventory.
- The catalog baseline is cached vpsAdminOS `origin/staging`
  **`f5686f310b1f58af0f0ca6e2d9377489cd35fd25`**, the supplied survey revision.
  Local `staging` is `36f2e581d38ecff760b6319e88159bbae91ba3fc`, an ancestor:
  `rev-list --left-right --count staging...origin/staging` returned `0 162`.
  The local branch lacks several retained catalog entries; it is not a newer
  authority. At the baseline, `os/packages/linux/available-kernels.nix` selects
  6.12.123 as stable and 6.18.49 as unstable. Neither ref proves current remote or
  deployed state.
- Before any later execution, lead must coordinate fresh catalog/source/ordinal
  ownership and inspect exact target pages, producer identities and contiguous
  predecessor lineages. This note deliberately retains no identifying evidence
  from sensitive source sessions. Historical baseline ordinals below reserve
  nothing and must not be used to calculate a new release number.
- **Boundary deviation:** an early Linux object lookup lacked
  `GIT_NO_LAZY_FETCH=1`, stalled and was terminated. The repository is a partial
  clone, so an implicit object fetch may have occurred. A contemporaneous shared
  pack has no established attribution. No explicit fetch/ref update was
  requested, and absolute “no fetch” is not claimed. Subsequent Git inspection
  used `GIT_NO_LAZY_FETCH=1`; there was no shared-pack cleanup or ref
  reconciliation. Missing objects or proof are gaps, not permission to fetch.
- Workspace HEAD at finalization start was
  `f36939ed7fb7ce68b1cd82b2b5f1a703141e10e3`; it advanced independently during
  this shared-checkout assessment. No commit, staging, branch/ref change or
  history operation was performed by this package. No migration or generated
  product artifact exists. Earlier published producers and boot identities must
  remain immutable in any later implementation.

## Exact targets and bounded decisions

All six catalog definitions are build 1 at the baseline. Recipe names are the
catalog recipe families, not proof of a reproduced build or complete artifact
closure. Source objects were inspected locally. Qualification statements below
describe baseline documentation, not qualification performed by this session.

| Target | Exact Linux source | Recipe / nixpkgs input |
| --- | --- | --- |
| 6.12.113 | `1dfea587406b7dd79973831d1677fb2418e5e9aa` | `retained-113` / `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` |
| 6.12.120 | `51d3bf4c5324ac7d915770e82bba230dcd67959d` | `retained-113` / `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` |
| 6.12.121 | `06c6191d104083b0d667f12bc3b7e9df20f2c397` | `v1` / `3c1b4aef12b6d7161428c0a4caf721a9ebc69277` |
| 6.12.122 | `94fd94e70368d92109f5191be0ca9c37cbf208fd` | `v2` / `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978` |
| 6.12.123 | `22b531a15b21fb6631fecb059e1684163570d626` | `git-tar` / `1fbe61b5b2777efca71359c92e61e1a638760997` |
| 6.18.49 | `a770f5086fc500ca258852aea1cb3e209a342d2b` | `v1` / `64ac961a07ffd23b52f06ae9f6e6fc84dad7906e` |

| Target | Baseline lineage / available evidence | Decision and next missing proof |
| --- | --- | --- |
| 6.12.113 | Authored through .8; canonical qualification recorded through .5 with limitations; .6–.8 pending. Preserve the separate legacy .1 path. Two existing dev outputs. | **Defer.** Resolve lifecycle gates below, fresh lineage/ownership and exact canonical-versus-legacy artifact/producer closure. Prior qualification does not transfer to a new feature. |
| 6.12.120 | Authored through .2; both unqualified. Two existing dev outputs. | **Defer.** Same lifecycle gates, exact target closure and full predecessor qualification; do not infer support from sharing the retained recipe family. |
| 6.12.121 | No numbered baseline predecessor. One existing dev output. | **Defer; simpler candidate for a later authorized feasibility check only.** Prove lifecycle/dependency support and exact producer/target closure first. |
| 6.12.122 | Authored through .1, unqualified. Two existing dev outputs. | **Defer.** Same lifecycle gates plus predecessor qualification and exact v2 producer/target closure. |
| 6.12.123 | No numbered baseline predecessor; stable selector. Two existing dev outputs. | **Defer.** Same lifecycle gates, fresh source/catalog ownership and exact existing-boot artifact closure; stable selection is not qualification. |
| 6.18.49 | No numbered baseline predecessor; unstable selector. Source evidence only; no matching local dev output found in the bounded survey. | **Defer.** Same lifecycle gates plus compiled hook/export/config evidence, exact artifact closure and line-specific proc/syslog behavior. |

## Hook and existing compiled evidence

The complete `inc_ucount` function, from its declaration through the text before
`void dec_ucount`, is identical at all six Linux pins. Its SHA-256 is
`3ce4fad31a5758e84a98dae8a67bb1305cff8a25251d34efef3aefb7d77cd83b`.
The ordered `UCOUNT_ENTRY` names also match: the nine namespace keys through
`max_syslog_namespaces`, two inotify keys and two fanotify keys listed in the
plan/design. Keys must stay symbolic at the ABI; build-conditional enum ordinals
are not a stable protocol. Separate ucounts/rlimit and lifetime internals differ
outside this function, so the hash does not establish whole-file equivalence.

Preserve the ancestor loop, `READ_ONCE(tns->ucount_max[type])` fallback,
increment-below operation, failure unwind, counter references and decrements.
Only the ceiling at `init_user_ns` for **`iter->uid`**, not caller EUID, is the
proposed override point. Keep existing structure layouts, child checks, resource
exceptions and attribution. Inotify/fanotify aliases, the privileged fanotify
marks exception and root-charged syslog remain as described in the design;
6.18's distinct syslog accounting needs its own tests. No hot-path lookup
allocation is proposed. Baseline numbered payload searches found no reference
to `inc_ucount` or `kernel/ucount.c`; emitted overlap still needs checking for
any later candidate.

The nine inspected outputs below are `/nix/store/<name>`. `nm --defined-only`
on each output's `vmlinux` found one global `T inc_ucount`;
`objdump --disassemble=inc_ucount` showed an entry `__fentry__` call. Each saved
build `.config` enabled `CONFIG_LIVEPATCH`, `CONFIG_DYNAMIC_FTRACE`,
`CONFIG_MODVERSIONS`, `CONFIG_INOTIFY_USER`, `CONFIG_FANOTIFY` and
`CONFIG_SYSLOG_NS` with `y`.

| Version | Existing dev output names |
| --- | --- |
| 6.12.113 | `hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev`; `hhb7dm3r3rppwgf5nc8b4d5mvmfqzx3b-linux-6.12.113-dev` |
| 6.12.120 | `20cd59j90r23rnpiixqvsvv709w4w3nj-linux-6.12.120-dev`; `lnv22g6ag2pvj5nmfrw45sic6kp6dfnm-linux-6.12.120-dev` |
| 6.12.121 | `p9v8q2mcrglgkp1wqn2bkdz77mlc1r46-linux-6.12.121-dev` |
| 6.12.122 | `kwdqdp0n7fszkgncxif49qpzk4rjidp7-linux-6.12.122-dev`; `3vkv0b60kr8xd34rrbij8gc4al98300j-linux-6.12.122-dev` |
| 6.12.123 | `iv6syfvrhnyqapsly319rgjxdd67l58a-linux-6.12.123-dev`; `vcnmzhkzjhj1xv29pv1alk2fchvbfv6a-linux-6.12.123-dev` |

Their `lib/modules/<version>/build/Module.symvers` files contained exports for
`proc_mkdir`, `try_module_get` and `module_put`, but not `inc_ucount` or
`proc_vpsadminos`; target CRCs differ. These samples were **not** linked to exact
catalog derivations, deployed boots or candidate modules. A global symbol and
ftrace entry are prerequisites, not proof of replacement safety, ordinary module
importability, complete symbol closure or target qualification. No 6.18 compiled
export claim follows from this survey.

## Why an ordinary code-only batch is insufficient

At all six pins, `kernel/vpsadminos.c` creates the `vpsadminos` proc parent from
an initcall and stores it in the global `proc_vpsadminos`. The initcall has already
run on the intended older boot; replacing that code does not invoke it again,
and init text may have been discarded. Redirecting `inc_ucount` alone cannot
register and retire a new endpoint or establish policy ownership.

At OS baseline `os/livepatches/lib.nix:1154–1162,1183–1185`, the numbered
normalizer rejects payload-authored callbacks, livepatch states, shadow imports
and nonempty state lineage. The release framework owns its callbacks. This is
not a blanket ban on ordinary static module data; it is a specific missing
supported lifecycle for the proposed feature.

`os/packages/livepatch-module/default.nix` accepts `batch`, `kpatchBuild` and
`targetBuild`, copies and checks the **original target** `Module.symvers`, uses
the non-replacing build path, and strictly inspects functions, imports,
relocations, callbacks, states, manifest and target identity. No accepted
companion-symbol input or dependency contract was established. Do not append
symbols, allow unresolved imports, relax inspection or modify a published
producer as a shortcut. `retained-113` also protects producer/tool/source inputs;
its distinct target and ZFS constructions must be reproduced, not transferred
from another target because names or hook bodies match.

The manager in `os/modules/services/livepatches/live_patches.py` preflights exact
identity/prefix under its mutation lock, records intent, then uses **`insmod` on
one exact livepatch file**, waits for convergence and verifies before publishing
success. Reversal is tip-only/newest-first. Its boot/artifact/predecessor-bound
receipts and cancellation recovery do not establish a companion lifecycle.
`insmod` is not automatic dependency orchestration. Service restart or userspace
activation is not module loading or verified convergence. Preserve default
`loadOnBoot=true` and `loadOnSwitch=false`; do not infer older-boot/newer-manager
compatibility without testing the exact pair.

## Conditional lifecycle paths and missing proof

**A · Code-only payload alone: defer.** The current boot-time setup proposal
cannot be delivered by the inspected ordinary numbered-batch contract alone.

**B · Target-bound companion: hypothesis, not a supported implementation.**
Before selecting it, require all of the following in a reviewed design:

1. A safe way to locate/create the privileged endpoint under the existing proc
   parent without importing an unexported symbol, creating a duplicate parent,
   using unsupported relocations or silently changing the ABI. Any usage lookup
   needs separately proved safe access on each kernel line.
2. Exact versioned dependency/CRC and module-linker provenance, immutable
   target-bound packaging and manifest/capture binding for companion plus patch.
   Demonstrate producer acceptance and complete symbol closure through an
   explicitly approved interface, preserving all earlier producer identities.
3. Explicit pinning while any livepatch code, endpoint operation, reader or
   deferred callback can reference companion text/data. Linux livepatch core's
   `try_module_get(patch->mod)` pins the livepatch itself; it does not prove a
   companion dependency's lifetime. `proc_ops` has no owner field to assume as
   a substitute. Prove proc rundown and RCU reclamation, including pending
   callbacks/module-text lifetime; a grace period alone may not drain callbacks.
4. Admission/manager handling of missing, wrong-version or partially initialized
   dependencies, exact boot identity and state. Start empty. Withhold readiness
   and writes until full forward convergence; do not advertise a capable target
   from endpoint existence alone. Enforce initial-namespace authority at open
   and every read/write, including passed descriptors.
5. Explicit reverse ordering: stop writes/admissions, reconcile authoritative
   policies to approved empty state, block unsafe loss of restrictions, converge
   reversal, then detach/drain endpoint operations, references, readers and
   deferred frees in a proved safe order. Unload only when no remaining caller
   can reach code/data. Persist recovery evidence; a lower override can be a
   restriction, so silently deleting state is not rollback.
6. Failure/recovery evidence for failed init, absent/wrong dependency, partial
   forward and reverse transitions, cancellation in both directions and races,
   manager restart, retries/reapplication, concurrent readers/writers, held FDs,
   stale records and UID reuse. Keep workloads running and preserve a known
   healthy predecessor or explicitly report uncertainty; no forced convergence
   or forced unload.

**C · Explicit framework lifecycle extension: a wider reviewed change.**
Alternatively scope callback/state ownership, lineage, normalizer/schema,
producer recipe/versioning, inspector, manager/admission/receipts, fixtures,
capture and regression/recovery coverage together. Estimate that work before
choosing it. Do not merely remove a validator or reuse framework-owned release
callbacks for feature state. Preserve old artifact and producer identities.
This assessment chooses neither B nor C and releases no authoring brief.

## Later verification gates, not work executed

Follow the exact target pages, `skills/manage-livepatch/SKILL.md`,
`docs/os/livepatches/process.md` and `docs/os/patch-series-policy.md` at the
accepted execution revision. Require exact source/build/config/toolchain/ZFS
and BTF/symbol inputs, artifact closure, contiguous predecessor provenance,
review/capture and ordinary target CI. Require full AMD and Intel/KVM lifecycle,
busy, release-aged, failure/recovery and inherited operation profiles. Prove the
older boot with newer userspace, automatic switch loading disabled, isolated
tip activation/reversal and a healthy unchanged predecessor. Preserve strict
unknown-identity, gap and partial-state refusals.

Separately test functional limits with two host UIDs, inheritance at 256 and an
isolated override, every available key/alias/exception, nested stricter ceilings,
zero/lower/clear, live defaults, unwind/reference leaks, host/guest and passed-FD
authority, concurrency and hot-path overhead. UID retirement/reconciliation and
the full API-to-kernel path remain other package gates. Functional success is
not livepatch safety qualification. No long check, build or candidate execution
was started here.

## Assessment checks and handoff

Read-only checks used exact-revision `git show`, local ref comparisons, function
hash/key comparison across six pins, baseline payload searches, and the existing
`nm`, `objdump`, `.config` and `Module.symvers` inspections above. An initial
wrong build-directory `vmlinux` lookup was corrected to `<dev-output>/vmlinux`;
it was not counted as evidence of absence. Wrong guessed catalog/framework paths
were corrected, not treated as missing supported features. Missing 6.18 compiled
evidence and unproved target-to-output linkage remain explicit gaps.

Document-only checks passed: unchanged supplied plan SHA-256
`ec99e14892475e55fe5a8885e0986fcb4ed86a9090ec7b4907bc00e0363f435c`,
local Markdown links, six exact-source/nixpkgs rows and six defer decisions,
nine distinct existing dev-output references, exclusion and whitespace. The
first checker counted rows in the compiled-output table too; narrowing it to
the target matrix corrected the checker and passed. Scoped status showed this
file untracked; the shared index was empty. Nothing was staged or committed.
Lead owns acceptance, tracking and any later commit window. Next dependency is
acceptance of this bounded assessment and the architect-owned design; any
implementation or lifecycle proof needs separate authorization and fresh
ownership/target evidence.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-30-ucount-limits/>
