# Pinned nixpkgs: independent review and remediation

Reviewer0 completed final review of
`2681f3ff7f03a18070532bc50b5630d7a5b582fc..945563740ef1b5743f8882fdc887406f0b666a91`
in native turn `01a247f7-2215-7b92-8f55-f99daa6bb6bf`. Saved identity was
`gpt-6.1-sol` / xhigh / review / read-only. General, architecture/repetition,
scope/proportionality and risk/compatibility lanes were performed directly,
without tests, builds, edits or nested reviewers. The disposition was **changes
required before long qualification**.

| Finding | Required correction | Owner / status |
| --- | --- | --- |
| R1 Blocking | Migrate removed flat catalogue fields in exported ZFS parity, registered NFS/FDB and netns fault tests. The custom netns kernel also needs the actual selected native binding. | I0: patched; parity and all seven affected registered configurations/scripts evaluate successfully. |
| R2 Important | Preserve the selected Linux commit in `security-evidence.json.kernelSourceRevision`; the old flat lookup silently becomes null and vpsAdmin forwards that field. Avoid attributing catalogue provenance to arbitrary source overrides. | I0: patched and checked for ordinary/nondefault sources and unknown local/changed-source null cases; actual/canonical source derivations must match drv and output identities. No schema/API change. |
| R3 Important | Pass both configured version and build revision in install, full-ZFS-suite and mmap-write-truncate ZFS test packages. Version-only shorthand intentionally means revision 1. | I0: three callers patched; deliberate private revision-2 metadata counterfactual and registered configurations pass. No admission or realization of the unmatched fixture. |
| R4 Important | Build the existing proxy-lock test module using its actual kernel's stdenv/native inputs and make flags, rather than the current OS compiler. | I1: existing fixture patched; actual test/module metadata and compiler assertions pass. No module realization. |
| R5 Important | Reconcile the MkDocs-linked kernel/ZFS development guide with precise prebuilt-stage refusal, preserving retained-helper applicability and supported source development. Run the required `make doc`. | I1 facts/main-agent writing and fidelity pass complete; declared `make doc` passes. |
| A1 Advisory | Add concise truthful validation prose to retained commit messages under the local patch policy, without command transcripts or test headings. | I4: isolated history-only reconstruction complete; source-fix folding remains. |

The reviewer independently found the three logical owners coherent, with no
old retained-tool implementation, custom compiler framework, obsolete/WIP/fixup
history or repeated dependency update stream in the reviewed range. No database
or runtime-state migrations exist. Catalogue/source-format conversion introduces
the final schema directly. The new 64ac bootstrap is explicitly unqualified and
does not reproduce deployed artifacts. Published compatibility/payload bytes,
runtime protocols and loading defaults are preserved. Documentation placement is
sound apart from the R5 adjacent-guide and site-build gap.

The reviewer found no new authorization, secret-exposure or destructive-operation
defect. Existing version-based retirement, old-generation module ownership,
configuration rollback limits and source/cache availability caveats remain.
Full actual kernel/module/compiler, archive/patch, eBPF ABI, boot, ZFS I/O,
cache-durability and old-boot transition qualification remain unrun. A complete
authoritative old boot generation is still missing.

## Remediation boundary

These are direct fixes within the reviewed interfaces. I0 owns R1-R3 in eight
existing files; I1 owns R4-R5 in the existing test module and guide. They prepare
focused checks and hook commits. I4 owns only isolated history reconstruction and
folding the caused fixes into their original A/B owners, preserving C and exact
recovery refs. See [history reconstruction](pinned-history-reconstruction.md).
The lead inspects the final narrow fixes/results under the review skill; a new
design or wider contract would require the affected review lanes again.

B's first focused native command exited 231 after an 891-byte proof/result log.
Its process-wide file-size limit incorrectly constrained non-log writes as well
as captured output. The exact native file is unknown; no cache corruption claim
or repair followed. Replacing that guard with bounded pipe capture preserved the
60-second/1-MiB text limits. The same native command and then `make doc` passed
once under a fresh Luna/low fallback watcher; old failure evidence remains.
The documentation build reported 1.46 seconds and only unrelated navigation and
dirty-tree notices. Its passing logs are `r4-native-2.log` and `r5-doc-2.log` under
`/tmp/kernel-B-R4R5-0nzw5zuw`.

A's first evidence fixture failed on an undeclared `meta` option before the
remaining checks. The corrected batch then reached an audit serialization/context
refusal. Those failures remain retained. Using the existing audit-only JSON
parsing convention preserved all production dependency context and assertions.
Final operation `51b9ae194ced4f26b64b6b9201d0ab3e` passed all nine cases in
164 seconds, source85324 terminal0/all effects joined: source evidence, parity,
and seven registered configurations/scripts. Only the metadata fixture uses
different known public Linux/ZFS pins under revision 2 to make a wrong revision-1
lookup observable; that deliberately unmatched fixture is never built/admitted.
No actual product build or VM has started.

No merge, publication, deployment or session lifecycle action follows review or
these fixes. The session remains open.


## Affected final review of corrected f824 — 2026-12-06

**PASS, no new Blocking/Important/Advisory findings.** Retained reviewer0 verified
own session/thread01a24360-34c8-7fc0-9c0b-4fd53b4c3c9b, saved gpt-6.1-sol/xhigh/
read_only and completed all four affected lanes directly at high risk. No
subagents, source writes, tests, builds or acquisition; Git reads used optional
locks disabled. Current range2681f3ff7f03a18070532bc50b5630d7a5b582fc ->
A6fd1f91a0569db1cdd2291bc0e855e743e53e258 -> Cdefa597f6b124ce7864778be875e511f006da804 ->
Bf8241f4848d349ed5c292ed761bbbef8afe01da3; treeaa0c75853340145adab29e11fba407acd305095c.
Full history context56files+2348/-456; affected b064..f824 delta4paths+174/-5.
Original full2681..945563 and direct R1-R5/A1 remediation/unaffected review are
retained, not described as a new full unrelated-source review.

Reviewer independently confirms four predicate basename changes preserve exact
TOOLCHAINCMD/execution/arguments/regexes/exclusions and restore tracking for
absolute selected tools. Actual prepared-script check accounts for8 compiler,
24 linker,2 excluded,1 unknown and2 unset-temp cases=37; proportional ordinary
package check, no framework or compiler/ELF claim from stubs. Native selected
bindings and all six patch bytes/order remain. Builtin provider assertion matches
actual config/modules.builtin and absence of loadable entries; external retains
loaded module/exact provider resolution. Both guests' full pool/data/lifecycle
assertions remain unchanged. No source correctness or scope defect found.

Independent Git-object comparisons confirm original+approved A/B blob/type/mode
overlays, identical C raw delta, authors/dates and final tree exactly temporary5067.
Three coherent logical owners, legitimate published-v1 to substantive-v2 messages,
no fixup/WIP/repair/obsolete stream or repeated pin updates. No database/runtime
migration/new schema step or old-module adoption. Old b064 feature/cache/local
artifacts retain their labels and recovery refs; f824 is reconstructed successor,
not literal descendant/merge. No default merge, production rollout or new downstream
pin established. Fresh remote provenance was not queried by reviewer; recorded SSH
receipt remains its evidence.

Comments and owning tests are sufficient documentation for predicate/test-only
changes. Existing README/MkDocs entry points, guides/anchors/old-generation ownership/
rollback/recovery content preserved. Individual execution remains in session records.
No new site build needed for these four source/test-only edits. Native package
build/check took6.068s; the37-case fixture duration was not separately measured.
I4 corrected that evidence wording in the latest packet only, without rerun.

Quick artifacts independently inspected and hashes confirmed: B assessment86ef6315.../
completion5d24e76f..., real package log/immutable+installed script, A expression/
result89df0d40... and all four frozen source hashes. A metadata/syntax is not VM
proof; B package/stub proof is not producer/ABI proof. The first A full-closure
60s refusal remains failed.

Review grants no qualification/integration/deployment waiver. Corrected-head
recapture/ELF/ABI and boot-mode VM success remain unproven; old b064 outputs need
exact drv/output/input proof for reuse. Failed local/CI producer results remain
failed; CI cause not equated to local diagnosed defect. D1 actual12-extra-build
breach is unresolved historical uncertainty, not admitted by original33+1 exception;
pilot parked/original deadline unchanged. Future checks need separately admitted
final-head sets/retention/immediate offline comparison/native-start guard. Snapshot
view, OpenSUSE setns/udev context and missing complete older boot generation remain
separate limitations. Lead accepted this review; next work is separately bounded
feature publication and final-head focused ZFS runtime preparation, not D1 resume.

## 2026-12-06 built-in ZFS helper closure correction

Reviewer0 completed mandatory final affected review at HIGH risk across the
general, architecture/repetition, scope/proportionality and risk/compatibility
lanes. Exact reviewed series:

- base `2681f3ff7f03a18070532bc50b5630d7a5b582fc`;
- A v3 `b77a4e1a4b55bf5ff53653761fb71ee8b556eb45`;
- C `3ee5f94f0516a73e2ee878624949f6652ee95ecf`;
- B v3/final `4a38476ce07d714c0543c18ab5451b5f0a7e0ad8`;
- tree `989497d65152e97fcfbf8f7b004b12c4a316cb3e`.

The new independently inspected delta from published/reviewed `f8241f48` is
three paths, +55/-11. The reviewer found no Blocking, Important or Advisory
issues. The selected `kernelBuild.pkgs.util-linux` dependency is the ordinary,
minimal runtime-closure correction for the built-in helper; external ZFS keeps
its existing extra references. Focused fixtures genuinely distinguish the
kernel-build package set from the ambient OS package set. The final A/C/B
history is coherent, contains no obsolete repair commit, no repeated pin stream,
and no database or runtime-state migration. The owning source comment and tests
are sufficient documentation for this internal closure invariant.

Residual limits are explicit: evaluation and identity checks do not prove the
corrected final system output contains the helper, no post-fix runtime pass or
new boot-generation proof exists yet, corrected-head CI has not run, and all D1
producer/ELF/ABI/old-boot/cache/lifecycle gaps remain parked. The review grants
no integration, deployment or readiness waiver.
