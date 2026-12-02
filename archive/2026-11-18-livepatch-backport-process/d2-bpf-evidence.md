# D2 BPF implementation evidence

Status: the domain files and bounded quick checks are committed locally as
`51bb578564967296a37f49424544c4dc0f901600`. The commit has not been pushed
because the shared batch catalog is not assembled. Target-bound producer build,
inspection, closure reconciliation and VM qualification remain pending.

## Frozen scope and inputs

- Accepted design: `design.md`, SHA-256
  `c7d656798115d34fc385d90b7634b48b800c3526e420030db94c735958f78db3`.
- Exact kernel target: downstream Linux
  `1dfea587406b7dd79973831d1677fb2418e5e9aa` (packaged 6.12.113).
- Isolated source ref/worktree:
  `2026-11-18-livepatch-backport-process-bpf` / `linux-bpf`, based directly on
  the exact target. The worktree remains clean; no adapted source commit was
  needed.
- Published application ancestor after the released B4 documentation window:
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`. The lead reported remote
  equality and preservation of the disjoint D2 files. The D2 commit is the
  single child `51bb578564967296a37f49424544c4dc0f901600`; it contains exactly
  the 23 owned paths and remains one commit ahead of the unmodified remote
  branch at the published ancestor.
- Selected fixes only: CVE-2026-43009, CVE-2026-98019,
  CVE-2026-98084 and CVE-2026-98085. The only non-CVE sources are the three
  approved stable prerequisites for CVE-2026-43009. No other BPF conditional,
  deferred or native-update source is present.

## Ordered canonical payloads

Every file below is byte-identical to `git format-patch -1 --stdout` for its
stable commit. `SHA-256` hashes the payload bytes, `blob` is `git hash-object`
of those bytes, and `patch ID` is `git patch-id --stable`.

| Order | Payload ID | Stable source | SHA-256 | Blob | Patch ID |
| ---: | --- | --- | --- | --- | --- |
| 1 | `bpf-factor-atomic-pointer-type-check` | `45dd007c6a06b193ede8592f2fed3b24f0490e7b` | `d32cd4486c2d5d1e9ef259c7db3dad25e8702afcfe318553f45dfaab8a25b8fe` | `30985e83ad1169b3f7e0e29c0ab48ea72c9e88c2` | `1455bbdff22b42f228884a72c177df1d189162ec` |
| 2 | `bpf-factor-atomic-rmw-check` | `ac18f999a73a0c4307ab03701119d2265b0f6bd5` | `8ee88b89675d9a16c644f2fd751802517aa0c8f259c5621b367d7e718d318729` | `28903074ed2bcb118183ca2ce4f6729ec084e5f2` | `4abd49c5370a06c47002c6c5bdf613d7cc76955e` |
| 3 | `bpf-factor-verifier-load-store-checks` | `dbc88b9d63ad3d99b3c2888a41af062ef86719da` | `bd60eeb18b3ffbee6360457bcae8c2ef4056d2ff07ca81260fa8e15983de8e2f` | `035c7b663e2a9d9a39e14d9bcea0b22b8c48b120` | `ec24994cce7183137fc20781c296f5039e1364a2` |
| 4 | `bpf-track-atomic-fetch-precision` | `7c72e5f3741d1c5cc53439137162f0e09254e6e9` | `9e0100abb61e7087b9e97a589c772e55aa2b8ed9e3ce2ead0c71267d0f6b0989` | `f2b02e28e09d50e401d953313e8430001cf9027f` | `94c05307850d090a51c425500642e7998bde118c` |
| 5 | `bpf-mark-null-call-argument-precise` | `627089c278df58749f25686c6a3caf7e181b5951` | `7aca8433993b88cc35cf81a2a02c4f42f2e688aab025c85b1783bb1fe663f298` | `798983ee2a5861810f104b53bcd941acce20bbf3` | `8f59866cc26de5152ab09d564e6532dc0ad01b97` |
| 6 | `bpf-preserve-callback-frame-precision` | `cdc93c6370f792d0649df2a145ac0cdcd430e411` | `aa43f6854b0b121474cb2fbef3868114a21d0f020c19a494750dc914ef34bf52` | `91dc4a4dcfd0a689c14bdaa2a4efa90147944c3b` | `4569003a262d54b0230ab24135f90a71a3eaa306` |
| 7 | `bpf-handle-legacy-load-subprog-exit-precision` | `12c064bcfa56e3631be9f5336ee113b7f849959a` | `8a5acfda045ac9d6c9ae6694eae428beee7dda867b4088379d593895544f6b45` | `69e82fbb8c61df58d48159cb62a59b3337febc67` | `6e4f3efce88229fd2d0171eb330cc4f2d6f053c0` |

The approved order applied through a temporary Git index based on the exact
target and produced tree `41196123e83950e17f9cd3d00ebac09b0ba0dc35`.
Git reported every patch applied cleanly with no fuzzy context or rejected
hunk. CVE-2026-98019's verifier hunks moved by -3 lines, and the final two
`backtrack_insn()` patches moved by -22 lines, after the preceding selected
changes. These are exact-context line offsets, not adaptations. The source
worktree stayed clean.

The authoritative upstream commits recorded in the fix descriptors are:

- `66faaea94e1a8e8197d98de6e9d07591970837d6`,
  `2626ffe9f33f9e27aa0a60b2761c2d0760dbcca4` and
  `a752ba4332788cd7ddfbe267c392898841799b44` for the three stable
  prerequisites;
- `179ee84a89114b854ac2dd1d293633a7f6c8dac1` for CVE-2026-43009;
- `1a3a10b030c96ea88868ccc060a16827c01eaa5a` for CVE-2026-98019;
- `e3e4f66cc4b72333d0886ae2673c360248987889` for CVE-2026-98084; and
- `387b1baefbb776e3f48dc2261e77a49213f470f7` for CVE-2026-98085.

## Source union and provisional closure

All seven patches change `kernel/bpf/verifier.c`; CVE-2026-98019 also changes
a selftest source that does not enter the livepatch artifact. The source-level
replacement expectations are:

| Fix ID | Provisional existing target functions | Source relationship |
| --- | --- | --- |
| `bpf-atomic-fetch-precision` | `backtrack_insn`, `check_atomic`, `do_check` | Owns the three prerequisite refactors and CVE-2026-43009. The refactors introduce helper functions whose inlining/import closure is build evidence. |
| `bpf-null-call-argument-precision` | `check_func_arg`, `check_helper_call` | Source-independent from the approved prerequisite chain, but in the same verifier translation unit. |
| `bpf-callback-frame-precision` | `backtrack_insn` | Must contribute to the single final `backtrack_insn` semantic union. |
| `bpf-legacy-load-subprog-precision` | `backtrack_insn` | Applies after the callback fix and completes the selected final semantic union. |

The common `backtrack_insn` ownership is intentional and is not four
independent replacements. The final batch must emit one replacement containing
CVE-2026-43009, CVE-2026-98084 and CVE-2026-98085 semantics. Exact emitted
functions, compiler inlining, sympos, imports, relocations and changed objects
remain provisional until D5 builds the complete ordered batch with the existing
producer and reconciles inspector/closure evidence. A clean source application
does not establish artifact or transition safety.

The verifier changes govern new BPF program admission; already loaded programs
do not acquire new persistent state from these patches. The relevant transition
risk is an active verifier/load path crossing per-task livepatch convergence,
especially around the new refactor helpers and the shared precision
backtracking body. Qualification therefore keeps valid program load/run/attach
operations active through forward activation and reversal. There is no source
function overlap with the existing 6.12.113.1 NFS replacements. Cross-domain
same-function overlap remains an assembly-time closure check.

## Fix-local qualification design

Each selected fix has a distinct oracle ID, manifest, helper path and validator
path. The adapter builds a small socket-filter program for the selected
ordinary verifier path and a libbpf runner. Every runner cycle performs:

1. object open and verifier load;
2. `BPF_PROG_TEST_RUN` with a 64-byte packet;
3. `SO_ATTACH_BPF` to a datagram socket; and
4. 64-byte packet delivery and integrity comparison.

The four positive programs cover stack atomic fetch, a NULL `bpf_loop()`
context and zero flags, repeated callback loops, and a successful legacy
`LD_ABS` inside a scalar-returning subprogram. They do not reproduce unsafe
state pruning, invalid memory access or a verifier crash. The workload repeats
while `.2` activates and reverses, performs serial checks after both boundaries,
keeps `.1` loaded during `.2` reversal, then removes `.1` and checks the native
release. The validator binds the exact row, adapter, artifact identities,
release stack and a single semantic result marker.

The four helper entry points share the implementation in
`bpf-atomic-fetch-precision.nix` through explicit fix profiles; the four
validator entry points likewise share the complete contract checks in
`bpf-atomic-fetch-precision.sh`. Each manifest still selects a distinct
fix-local entry point, oracle identity, workload program and expected row. This
keeps common activation, reversal and evidence validation rules single-sourced
without adding a new qualification engine or schema.

A bounded local Nix build compiled all four BPF objects, all four libbpf
runners and their operation wrappers successfully. This is adapter compilation
only, not a kernel/livepatch producer build or VM qualification. LLVM
disassembly confirmed that the programs contain the intended operations: a
stack `atomic_fetch_add` whose fetched value participates in frame-pointer
arithmetic, helper ID 181 (`bpf_loop`) with a NULL third argument, two repeated
`bpf_loop` calls, and an `LD_ABS` instruction in a separately relocated
subprogram.

## Completed checks and remaining gates

Completed:

- exact selected CVE and prerequisite membership;
- byte comparison against fresh canonical stable `format-patch` output;
- SHA-256, blob and stable patch-ID provenance;
- ordered exact-target application with no fuzzy context or rejects;
- Nix parse for all owned descriptors, manifests and helpers;
- `bash -n`, executable modes and whitespace checks for owned validators;
- Ruby syntax checks for all four evaluated oracle scripts;
- ShellCheck for all four validator entry points;
- bounded build of the four BPF objects, libbpf runners and operation wrappers;
  and
- positive synthetic contract fixtures accepted by all four validator paths,
  while a tampered fix identity was rejected;
- repository pre-commit hooks run from the exact clean B4 flake environment,
  with RuboCop and Nixfmt passing; and
- commit-time Nixfmt plus the subject, width and trailing-period message hooks
  passing in that same declared environment.

The clean B4 flake environment was used because the dirty shared worktree
already contains peer-owned domain files while D5's shared batch `default.nix`
is intentionally absent. Evaluating the incomplete dirty catalog fails before
the hook framework starts; it is not a D2 source or formatting failure. The
Git index contained only the 23 D2 paths for both hook and commit runs. Peer
paths remain untracked and untouched.

The exact successful toolchain reference and D2 invocations were:

```sh
D2_BPF_B4_FLAKE_REF='git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c'
nix develop "$D2_BPF_B4_FLAKE_REF" --command overcommit --run
nix develop "$D2_BPF_B4_FLAKE_REF" --command \
  git commit -F /tmp/d2-bpf-commit-message.txt
```

Both commands ran from the actual current vpsAdminOS worktree. The pinned flake
supplied only the trusted hook/commit toolchain; Git and Overcommit still read
that worktree's current staged index and files. Do not run the command from the
bare repository or substitute the dirty worktree flake. `nix flake metadata`
resolved the reference to exact revision
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`, source store path
`/nix/store/mbsjk7krc9axlg0riy1m6lwxnp3piysf-source`, with no dirty revision.
The evaluated `devShells.x86_64-linux.default.drvPath` was
`/nix/store/ckjp6v1vwv7jf84jx9hbrl7d6ryw6bhc-vpsadminos.drv`.

The durable checksum manifest for the exact 23 owned application files is
`work/2026-11-18-livepatch-backport-process/d2-bpf-owned-files.sha256`, SHA-256
`9c5698774fa0d65e8b4dd8e8186434ccfe012e535434de4bc83c7e22b672cf5e`.
It was regenerated after the final helper/validator common-code structure and
therefore supersedes earlier reported manifest hashes.

Still required before readiness:

- shared `.2` catalog/series/qualification assembly without changing D2's
  source membership or order;
- complete target-bound producer build and emitted-closure reconciliation;
- captured AMD and Intel fix-oracle rows plus generic batch rows;
- independent final branch review after shared assembly and quick checks, plus
  any owned review fixes; and
- separate integration/deployment approval. No such approval is implied here.

Before the complete branch enters final independent review, any assembly
scaffolding or review-caused fixes must be folded into their logical owner so
the base-to-head series contains no WIP/fixup residue. This domain is intended
as one logical source/payload/qualification commit; D5 shared assembly remains
a separate logical owner.
