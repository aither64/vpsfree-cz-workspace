# KVM additions and correction to the existing conntrack fix

## User authority

On 2026-11-21 the user clarified: "I only wanted to add possible KVM-related
CVEs". The lead withdrew the broader implementation proposal and explained
that the direct-KVM list contains eleven potentially livepatchable CVEs, seven
with unresolved safety conditions. The lead separately explained the missing
upstream follow-up for existing CVE-2026-99283. The user confirmed the original
6.12.113-to-6.12.118 interval and then said **"ok, proceed"**.

In that context, the lead treats this as permission to proceed with the eleven
named direct-KVM sources below and the stated99283 follow-up. This is an
interpretation of the surrounding exchange, not a claim that the user typed
the source hashes. The previous36-CVE approval and four prerequisite objects
remain byte-preserved in [selection-approval.md](selection-approval.md).

The expanded requested scope is47 unique CVEs. The currently authored scope
remains36; this approval does not establish that every conditional KVM source
can safely be delivered as a livepatch. No repeated selection confirmation is
needed for these named sources. A newly required corrective source or material
technical-response change must be reported with its exact scope consequence.

## Frozen target and source scope

- Target Linux: `1dfea587406b7dd79973831d1677fb2418e5e9aa`, configured6.12.113.
- Architecture: AMD/Intel x86_64, including supported KVM use from vpsAdminOS
  containers. Do not backport unused architecture-specific changes.
- Source interval: `v6.12.113` excluded through `v6.12.118` included;
  fixes first released in6.12.114 through6.12.118.
- Application starting head: `c15a03f1c0cc0af8970d5c6547f051b80f508d3f`,
  tree `a8a46b066a6f8057705c7c39c603ab3ba480c532`.
- Source proposal: [selection-reaudit-proposal.md](selection-reaudit-proposal.md),
  SHA-256 `c518ba29ca6073277817a6bb72cbe2cac8c9a9c4083b2f7256f23257fa7d2ccb`.
- KVM assessment: [candidates-virtualization-reaudit.md](candidates-virtualization-reaudit.md),
  SHA-256 `e4170c999af8fa8cc43a4c41d361b563a71ce87b72200b56a4a42fd8a2844393`.

| Additional CVE | Exact stable corrective source | Preliminary result |
| --- | --- | --- |
| CVE-2026-31592 | `25c85d5831201391fb920d51067c6d93cce55348` | Candidate |
| CVE-2026-46032 | `af79992ecdb6817970d757fb5d853b8d9b55a0d6` | Candidate |
| CVE-2026-46059 | `f9197a9dd1408e203147326139122f9c5312ce9c` | Candidate |
| CVE-2026-46071 | `11d347b7edf5093d69aca72317300798a32bfd6b` | Conditional: helper/caller closure |
| CVE-2026-64283 | `e4683654881f3303ab286e45df6f91c0675d867c` | Candidate |
| CVE-2026-64513 | `a7277b66511983b57e345c0fba21f1810fd07c0f` | Conditional: faithful target adaptation |
| CVE-2026-68081 | `f42669f931a6f45e5918cf5e99989b9a6c65e655` | Conditional: common-function union with99176 |
| CVE-2026-98863 | `1e231eedb0c5aafdc8d96a816ec75554aa69004d` | Conditional: existing nested-page state |
| CVE-2026-99082 | `7fd4e64f4bbc8c35ae8f0d2a1fb5b77a76d5b4fd` | Conditional: complete emitted inline callers |
| CVE-2026-99176 | `f0c077c36fda9d498db39199e3997860e985efc8` | Conditional: common-function union with68081 |
| CVE-2026-99312 | `f55a3e4e08dc004b4bab7c1e9323d7e7e96e266a` | Conditional: existing vCPU/MMU state |

Full upstream mappings, target behavior and source limits remain in the linked
packets. Preserve the68081/99176 function union and every named forward/reverse
condition. Source approval is not permission to bypass convergence, repair
already-corrupt state by assumption, or invent a different fix algorithm.

## Existing CVE-2026-99283 correction

The approved source group is expanded in this exact order:

1. Already selected stable `4d39a039d0b7737f8475c2431f18572b3b186a3b`,
   upstream `bf80e6802273a900311b44e47c9b1a59c6d2473c`.
2. Newly approved follow-up `ea9137859d913a21aab5a3fe06414890159793a7`,
   upstream `73df81b38cb7f70a347a97370386378a86e53019`.

Both fixes first appear in6.12.117 and change `nf_conntrack_tcp_packet()`.
The follow-up prevents the first fix from extending a timeout when the
administrator tunes ESTABLISHED below UNACK. It is a correction within the
existing36, not another added CVE. The accepted design brief in
[design.md](design.md#cve-2026-99283-requires-the-later-correction) owns the
faithful payload, provenance, oracle and cumulative-artifact consequences.

## Execution boundaries

Proceed through a sufficient implementation brief, faithful source application,
quick checks, committed independent review, artifact inspection and scoped
qualification. Release independent implementation packages when their contracts
are settled; conditional groups must first resolve the named safety gaps.

The unrelated broader audit, IOMMUFD/vhost proposals74520/74713/97988, three
native-only KVM responses46014/98715/98714, and unselected security-signal
groups are not approved additions. Preserve their findings as reference only.
No native-kernel upgrade, production activation/deployment, default-branch
integration, advisory operation or session lifecycle action is authorized.
