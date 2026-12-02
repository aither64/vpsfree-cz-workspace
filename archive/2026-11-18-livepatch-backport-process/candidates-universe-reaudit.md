# Stable-fix universe re-audit

## Current scope

This record closes the mechanical universe behind the Linux 6.12.113 livepatch
selection. It includes every stable commit first shipped after 6.12.113 through
6.12.118. The lower endpoint is excluded and the upper endpoint is included.

The current selection scope is vulnerabilities. An ordinary correctness fix is
not a standalone livepatch candidate unless primary evidence establishes a
security issue or the fix is an exact prerequisite for a selected
vulnerability. This supersedes the short-lived request to assess ordinary bugs
as standalone candidates. The complete ledger is retained because it is needed
to find unassigned security fixes, dependencies, corrections, reverts and
duplicate source groups.

The path partitions below route later source review. They do not decide whether
a commit affects the target, is reachable from a container, has security impact
or can be livepatched safely.

## Frozen inputs

| Input | Frozen identity |
| --- | --- |
| Stable source | Retained bare Linux repository; `v6.12.113` peeled to `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e`; `v6.12.118` peeled to `b869a5313cbfe7102873d3de318ddb68675146d0` |
| Intermediate releases | `v6.12.114` `85d82e0d7c2dfd3e75d34f35b7ebbf41f45c9c4e`; `v6.12.115` `03bae623ec326c2738198739625832aab0eb120a`; `v6.12.116` `5c40a1750f44dd6c7292d8c8d0b4ffff1734576e`; `v6.12.117` `d3417611a3b40b7f04a29e558cebac2bf69889d7` |
| Exact downstream target | `1dfea587406b7dd79973831d1677fb2418e5e9aa` |
| Frozen current-CNA join | `evidence/candidates.json`, SHA-256 `c1c9a30090c953b2581c4d4bc2aefbe4699f7627670eb5bfcc5f7e35adcec47d` |
| Frozen join analyzer | `evidence/analyze_candidates.py`, SHA-256 `1d17a85a9b785518585a096aef382b1beaa2ea33e702f281da2f5fe74ae85134` |
| Accepted selection record | `candidates.md`, SHA-256 `1f3ca7f7704dc73d38c45325ccb27437f5b234d045e51f368ca5e98c8692feea` |
| Historical screened appendix | `candidates-screened.md`, SHA-256 `a866a5f8ca0dc1164ee67b7ae1887203fec6c9e478dec9c466d76ffa7f960a04` |

The offline reader re-resolved every tag and commit from the retained Git
objects. It found 3,301 commits with an explicit upstream source reference, 15
stable-only commits and five release-marker commits. Every ledger row has at
least one changed path.

## Count closure

| First stable release | All commits | Current-CNA joined fixes | No current CNA join |
| --- | ---: | ---: | ---: |
| 6.12.114 | 856 | 549 | 307 |
| 6.12.115 | 246 | 103 | 143 |
| 6.12.116 | 4 | 3 | 1 |
| 6.12.117 | 1,535 | 63 | 1,472 |
| 6.12.118 | 680 | 12 | 668 |
| **Total** | **3,321** | **730** | **2,591** |

The 730 current-CNA records map one-to-one to 730 distinct stable fix commits.
They comprise 120 historically detailed rows and 610 historically screened
rows. Those labels record provenance only. They are not semantic coverage of
the stable universe.

The accepted selection contains 36 of the 730 joined fixes. Four additional
ledger commits are approved non-CVE prerequisites:

- `45dd007c6a06b193ede8592f2fed3b24f0490e7b`
- `ac18f999a73a0c4307ab03701119d2265b0f6bd5`
- `dbc88b9d63ad3d99b3c2888a41af062ef86719da`
- `4a52a339587ed193e1d956c9d609283ae3f7a377`

This gives 40 selected source objects without double counting: 36 joined CVE
fixes plus four unjoined prerequisites. The optional SCTP group remains outside
the selection. Existing many-to-many source ordering and shared-function groups
remain defined by `candidates.md`; this ledger does not turn a closure overlap
into a selection prerequisite.

## Deterministic review ownership

Every commit has one primary partition. The rules run in this order: release
marker, no changed runtime path, virtualization, network and BPF, storage and
filesystems, core memory and security, hardware and architecture drivers, then
miscellaneous runtime code. A commit that touches several runtime domains stays
with the first owner and records every overlap.

| Primary partition | All commits | Current-CNA joined | No current CNA join |
| --- | ---: | ---: | ---: |
| Release marker | 5 | 0 | 5 |
| No changed runtime path | 31 | 3 | 28 |
| Virtualization | 114 | 25 | 89 |
| Network and BPF | 633 | 229 | 404 |
| Storage and filesystems | 833 | 189 | 644 |
| Core, memory and security | 323 | 60 | 263 |
| Hardware, architecture and drivers | 1,371 | 223 | 1,148 |
| Miscellaneous runtime | 11 | 1 | 10 |
| **Total** | **3,321** | **730** | **2,591** |

The file boundaries are:

- Virtualization: `arch/*/kvm`, `virt/kvm`, `drivers/vhost`, `drivers/vfio`,
  `drivers/iommu/iommufd`, the matching KVM, vhost, VFIO and IOMMUFD headers,
  and KVM selftests. A commit needs a runtime path to enter the primary
  virtualization partition.
- Network and BPF: `net`, `drivers/net`, `include/net`, `kernel/bpf`, BPF
  headers and BPF selftests.
- Storage and filesystems: `fs`, `block`, `io_uring`, and the block, MD, NVMe,
  SCSI, ATA, UFS, MMC and MTD driver trees.
- Core, memory and security: `kernel`, `mm`, `ipc`, `security`, `crypto`,
  `certs`, `init`, `lib`, and otherwise unclaimed generic Linux headers.
- Hardware, architecture and drivers: remaining `arch`, `drivers` and `sound`
  runtime paths.
- Miscellaneous runtime: remaining runtime paths.
- No changed runtime path: documentation, tools, samples, tests, build scripts,
  project metadata and commits that only change Kconfig, Kbuild or Makefiles.

There are 133 multi-domain runtime commits. Their overlap combinations are:

| Runtime-domain overlap | Commits |
| --- | ---: |
| Core + network/BPF | 54 |
| Core + hardware/architecture | 33 |
| Core + storage/filesystems | 21 |
| Hardware/architecture + virtualization | 17 |
| Core + hardware/architecture + network/BPF | 3 |
| Core + hardware/architecture + virtualization | 2 |
| Network/BPF + storage/filesystems | 2 |
| Hardware/architecture + network/BPF | 1 |

The exact virtualization universe is 114 commits: 25 current-CNA joins and 89
without a current joined CVE. This replaces the provisional 111-row path screen.
It is the input for the separate source and container-reachability review, not
its conclusion.

## Non-code and correction-chain handling

Thirty-six commits have no changed runtime path. Five are release markers and
31 are documentation, tool, test or build/configuration-only commits. Three of
the 31 have current CNA records:

| CVE | Stable commit | Changed path |
| --- | --- | --- |
| CVE-2026-23217 | `f8b8ec0ddde74066d4452a7a961da544f193e00f` | `arch/riscv/kernel/Makefile` |
| CVE-2026-63825 | `4575852c23a10abc7648d31e4c12cf79d7391637` | `Makefile` |
| CVE-2026-98228 | `8a9a8dfab8f6fb3b85859fb021e4275fadd59ad1` | `arch/mips/Kconfig` |

The flag means only that the diff has no runtime source path. Build and
configuration changes can still alter runtime behavior and need a reasoned
disposition.

The ledger has no merge commits. It has 17 subjects explicitly marked as
reverts. Nine reverts resolve to an earlier source or stable commit within this
same interval, so both sides are marked as one exact supersession pair. The
other eight revert a commit outside the interval or lack an exact in-range
mapping. Across all messages, 184 commits participate in at least one exact
in-range reference. Ninety-three commits fix an earlier ledger commit, while 82
earlier commits are fixed by at least one later ledger commit. These counts are
commit roles, not distinct vulnerability or bug counts.

## Vulnerability-only disposition of the 2,591 unjoined commits

No current CNA join is not evidence that a commit is either safe or a security
fix. The bounded message and retained-record cross-check divides the 2,591 rows
as follows:

| Mechanical disposition | Count | Meaning |
| --- | ---: | --- |
| Approved prerequisite for a selected vulnerability | 4 | Already part of the accepted 40-object source scope |
| Named unjoined security record | 1 | Stable `e8f1f1ac434f24604d93ea3c8cbac513b2dead69`, the retained CVE-2024-21963 AMD IOMMU mitigation |
| Message has a security or CVE signal needing primary validation | 38 | Review the primary source before calling it a vulnerability; a keyword is not enough |
| Analogy-only CVE references | 1 | Stable `021d9c95a79b55cd21ae085a8e919b251a329b3d` cites other fixes as examples, not as its own CVE assignment |
| No security evidence in this bounded join/message check | 2,547 | Preserve for correction and prerequisite joins; do not select as a standalone livepatch under the current scope |
| **Total** | **2,591** |  |

The 38 signal rows include source changes with security-relevant wording, such
as vmbus ring bounds, ksmbd descriptor validation, CIFS use-after-free, RDS
out-of-bounds walks and SCTP key lifetime. Each still needs a primary-record and
source assessment. This packet does not promote them to vulnerabilities.

## Historical rule findings

The old run mechanically enumerated every stable commit, but its candidate join
and semantic work concentrated on the 730 current-CNA rows. The remaining
commits received only a bounded message reference check. That process could
find a named CVE or a conspicuous security term, but it could not establish that
an unjoined fix was or was not security relevant.

Several old exclusion rules also mixed target applicability with operational
defaults:

- The 16 `Non-default host virtualization` rows cannot remain excluded merely
  because the host does not normally run a guest workload. Supported KVM paths
  reachable from containers require source-level review. Their exact IDs remain
  in `candidates-screened.md`; the full replacement boundary is the 114-commit
  virtualization partition.
- The 107 `Unconfigured hardware / non-boot module` rows need a source and
  configuration distinction. Code absent from the exact target can support an
  exclusion. A facility that is optional, loaded for a service or reachable
  from a container cannot be excluded only because it is not in a default boot
  list.
- The detailed records contain the same default-module assumption for
  CVE-2026-90083, CVE-2026-99112, CVE-2026-99211, CVE-2026-99282,
  CVE-2026-99221, CVE-2026-99222, CVE-2026-99224 and CVE-2026-99230. These
  need the corrected optional-facility test. This does not imply that all eight
  are reachable or suitable.
- The 21 architecture-mismatch rows may remain excluded only when the changed
  code cannot execute on the exact x86_64 target. An architecture label by
  itself is not a substitute for checking mixed generic or shared paths.
- The two AppArmor-disabled and one PSI-disabled rows can use exact target
  configuration as applicability evidence. The conclusion must remain scoped
  to that source/configuration, not to every deployed machine or future profile.
- The historical 463-row bounded-screen defer group plus three detailed defers
  gives the current 466 deferred vulnerability records. Deferred means
  unresolved, not unaffected.

These corrections broaden the relevance test for vulnerabilities and optional
facilities. They do not restore ordinary correctness bugs as standalone
livepatch candidates.

## Machine-readable evidence and limits

Disposable evidence lives in `.selection-reaudit/universe/`:

| File | SHA-256 | Purpose |
| --- | --- | --- |
| `universe.json` | `d2c55b3417d6e2d1df53981e33f6bc87e6b38d168c5417b40fbee20e9d82aa04` | Complete 3,321-row ledger |
| `universe.tsv` | `176ef687ba090c748dbf5da8a4cbd0b601b2fb8213b5a842814ae9eabc859228` | Compact sortable ledger |
| `summary.json` | `dfd0caf02fc017a10bb93ac7e51a861dc6e8d05489ae90d2572dbab9f715fff8` | Count closure and boundaries |
| `domain-virtualization.json` | `f0fb6543b9457dd190941207075afaaeeedde505f006127b406e1aa1f679fc5e` | Exact virtualization rows |
| `special-no-runtime.json` | `521859b7fff7f4ef68b03367dae72895cb50154616896a2e388f680f00cea6f8` | Release and no-runtime-path rows |
| `special-relations.json` | `079e0904bab13d160c73a3ddd7fe28ebe1fdd5063a718a80d854f4a0eb5ad0bb` | Revert, correction and supersession relations |
| `selected-source-objects.json` | `c68679cac5bc66a62c91376d253e2a60894419e2ab0cf27d90e35f9563302f51` | Exact 36 plus four selected source objects |
| `manifest.sha256` | `695e5012e7f8749e41433db68419334d2b2de2c318302ee6ed60b49945fbdd8f` | Evidence manifest |

The frozen current-CNA scan covers Linux CNA records from 2024 through 2026.
It is not an all-years, all-assigners or full-history CVE census. Historic
removals and other assigners can still be missing. Message terms are triage
signals, not primary security records. Path ownership does not establish target
presence, container reachability, livepatch suitability or runtime safety. No
new source applicability review, build, payload, module, qualification,
production read or advisory action was performed for this re-audit.
