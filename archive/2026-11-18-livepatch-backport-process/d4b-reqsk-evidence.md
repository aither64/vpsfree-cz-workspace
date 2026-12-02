# D4b request-socket staged livepatch evidence

## Scope and authorities

D4b owns only the approved request-socket source group:

1. CVE-2026-99270 stable commit
   `f7fba81b00699360f96ed7d9a47b8c801e74c6f9` (upstream
   `97c8a3c1f73d828de43a5a88e8a9a143efb2b661`), then
2. CVE-2026-99288 stable commit
   `d69100340b4cae08d40f898f1b601032403f6be6` (upstream
   `4e2b3ef19e0e04adca38442f07dd6bc93c712bf1`).

Both first appear in stable Linux 6.12.117. The exact target is downstream
Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`. No other corrective source,
native pin, upgrade, integration, deployment or advisory action is part of this
package.

The accepted design requires two additive stages. Release `.3` first converges
the five lifetime functions; release `.4` then converges the two lockless
lookup guards. Reversal removes and converges `.4` before `.3`. Release `.3`
first corrects CVE-2026-99270 but is only preparation for CVE-2026-99288;
release `.4` first completely corrects CVE-2026-99288.

## Isolated worktrees

- Linux: branch `2026-11-18-livepatch-backport-process-reqsk`, worktree
  `worktrees/2026-11-18-livepatch-backport-process/linux-reqsk`, exact base
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
- vpsAdminOS: branch `2026-11-18-livepatch-backport-process-reqsk`, worktree
  `worktrees/2026-11-18-livepatch-backport-process/vpsadminos-reqsk`, exact base
  `d0633e1923e1702f211023ea5149b8e1f18bd818`.

Both are registered in the session manifest. The vpsAdminOS creation command
returned nonzero after checkout because the new worktree had not yet signed the
repository's Overcommit configuration. Read-only reconciliation proved that
the clean worktree, branch, exact head and manifest registration were already
complete, so creation was not retried. The declared hooks must be signed and
run before the first vpsAdminOS commit.

### Linux source publication receipt

At `2026-11-18T22:46:23+01:00`, the clean exact Linux tip was published over
the configured SSH remote as the new feature ref
`refs/heads/2026-11-18-livepatch-backport-process-reqsk`. The Linux repository
tree still contained no GitHub/GitLab/Jenkins/Cirrus/Azure automation file, and
the exact remote ref was absent before publication. The ordinary non-force push
created only that dated feature ref. A fresh `git ls-remote --heads origin`
returned `564f9982a87625e006b8465bdb4a7deb51cf55e0`, exactly equal to local
`HEAD`.

Publication did not change source or payload authority. The base remains
`1dfea587406b7dd79973831d1677fb2418e5e9aa`; the tip tree remains
`944294468718afc9b6683a7f37e448f05d89596c`; and the target-to-tip full-index
binary diff SHA-256 remains
`ab66f3c9ea62b61094588e8711460f5cab0057b85a459f5332ff643063b4b550`,
identical to the accepted canonical f7+d691 union proof. The three application
payload SHA-256 values remain
`028d60170accbdf90ed8993867c2be1fdb20f14743c9a1a7ebf788a951fc776c`,
`b829196ff92cada7f96de553bdad70c1688b465ec981154f4af5e2a0487f5c61`, and
`8b2356486fbaaa07950b80c1e7b4abfd78f2a7c02ba693884987e58dc7088975`.
No master/default, native version, final backports, or vpsAdminOS ref was
changed.

## Split Linux source series

| Order | Local commit | Authority and purpose | Exact source functions | Canonical payload identity |
| ---: | --- | --- | --- | --- |
| 1 | `e31932165e0f3e15e69195208c45c9890717acff` | exact-target application of stable f7; canonical payload authority remains full stable f7 | `reqsk_timer_handler` | SHA-256 `028d60170accbdf90ed8993867c2be1fdb20f14743c9a1a7ebf788a951fc776c`; blob `28d65114f945d1967af6c0b0651321bdc5ab9be3`; patch ID `ccc04a73585bc0f89ba9327b02a22575bb1e9c9d` |
| 2 | `f19526fa0c6573f82828edf109f471f30e3c987c` | authoritative downstream lifetime split of stable d691 | `reqsk_timer_handler`, `inet_csk_complete_hashdance`, `inet_csk_listen_stop`, `tcp_get_cookie_sock`, `tcp_conn_request` | SHA-256 `b829196ff92cada7f96de553bdad70c1688b465ec981154f4af5e2a0487f5c61`; blob `98d746d00b4aa949dbff785e87ea329f4e81270c`; patch ID `cd216df6a8ebacf9469a161d383287ab1a309e51` |
| 3 | `564f9982a87625e006b8465bdb4a7deb51cf55e0` | authoritative downstream lookup split of stable d691 | `__inet_lookup_established`, `__inet6_lookup_established` | SHA-256 `8b2356486fbaaa07950b80c1e7b4abfd78f2a7c02ba693884987e58dc7088975`; blob `2b13bda9ceadd68d6cbaf6d4c3bf738e1062e6ab`; patch ID `25b200c8d24b9fdd40000f7a0b027c8fa8aaf761` |

The first payload values are from fresh canonical `git format-patch --stdout
-1 f7fba81b...` output, not from the local application commit. The two split
payload values are from their downstream source commits. Each downstream split
message retains full stable d691 and upstream 4e2b provenance, original
authorship and review/sign-off credit, and explains the ordered split.

### Final union proof

An alternate index was initialized from the exact target, then received the
canonical f7 diff and the complete canonical d691 diff in that order. The d691
TCP input hunk applied with a harmless three-line context offset; every other
hunk applied at its recorded location. The resulting tree and the split-series
tip are identical across the complete repository:

- canonical-pair expected tree:
  `944294468718afc9b6683a7f37e448f05d89596c`;
- split-series tip tree:
  `944294468718afc9b6683a7f37e448f05d89596c`;
- target-to-final full-index binary diff SHA-256:
  `ab66f3c9ea62b61094588e8711460f5cab0057b85a459f5332ff643063b4b550`;
- byte comparison of the two full-index binary diff streams: equal.

The final union changes exactly these five files:

- `net/ipv4/inet_connection_sock.c`;
- `net/ipv4/inet_hashtables.c`;
- `net/ipv4/syncookies.c`;
- `net/ipv4/tcp_input.c`;
- `net/ipv6/inet6_hashtables.c`.

Zero-context hunk inspection proves the f7 application changes only
`reqsk_timer_handler`; the lifetime split changes only its five named
functions; and the lookup split changes only the two named established-lookup
functions. This is source-function evidence, not emitted closure, sympos,
import or relocation evidence.

## Fix-local application inventory

The implemented owned inventory is 15 fix-local files. D6 owns both batches'
`default.nix`, `series.nix`, `qualification/default.nix` and target-page text.

Release `.3`:

- `fixes/tcp-reqsk-migration-timer-lifetime.nix`;
- `patches/tcp-stop-failed-migrated-reqsk-timer.patch`;
- `qualification/oracles/tcp-reqsk-migration-timer-lifetime.nix`;
- `qualification/helpers/tcp-reqsk-migration-timer-lifetime.nix`;
- `qualification/validators/tcp-reqsk-migration-timer-lifetime.sh`;
- `fixes/tcp-reqsk-refcount-cleanup-preparation.nix`;
- `patches/tcp-refcount-failed-reqsk-cleanup.patch`;
- `qualification/oracles/tcp-reqsk-refcount-cleanup-preparation.nix`;
- `qualification/helpers/tcp-reqsk-refcount-cleanup-preparation.nix`;
- `qualification/validators/tcp-reqsk-refcount-cleanup-preparation.sh`.

Release `.4`:

- `fixes/tcp-reqsk-lookup-refcount-lifetime.nix`;
- `patches/tcp-reject-unhashed-reqsk-after-reference.patch`;
- `qualification/oracles/tcp-reqsk-lookup-refcount-lifetime.nix`;
- `qualification/helpers/tcp-reqsk-lookup-refcount-lifetime.nix`;
- `qualification/validators/tcp-reqsk-lookup-refcount-lifetime.sh`.

The `.3` migration helper and validator are the private owners of common
request-socket operation, capture, artifact identity and full-stack lifecycle
validation. The `.3` cleanup helper imports it directly. The `.4` lookup helper
uses the fixed relative import
`../../../3/qualification/helpers/tcp-reqsk-migration-timer-lifetime.nix`;
its validator has the equivalent fixed cross-stage path. Both remain narrow
wrappers with distinct fix, oracle, operation-tool and ordinary-operation
identities. The common validator accepts only the fixed profiles
`migration`, `cleanup` and `lookup`; wrappers bind their profile after the
runner arguments and duplicate profile selection is fatal. This keeps one
maintenance owner without adding a registry or shared D6 path.

The `.3` cleanup-preparation descriptor names
`tcp-reqsk-migration-timer-lifetime` as its prerequisite. This records that the
d691 refcount cleanup must follow the f7 cloned-timer stop semantics. The `.4`
lookup descriptor continues to name both `.3` fix IDs, so the authored
dependency chain matches the accepted source order without adding source or
coverage.

All three profiles consume the complete supplied contiguous set. They validate
that it begins at `.1`, has consecutive ordinals and predecessor releases, and
that the captured members match every planned member in order. Forward loads
every member and waits for completed convergence before the next; reverse
disables and removes every member tip-first. Progress checkpoints are derived
as `1 + 2 * member-count`, so the final four-member plan has nine strictly
increasing boundaries and no helper hardcodes `.2`, `.3` or `.4` as the tip.

The shared ordinary-operation program uses loopback IPv4 and IPv6 TCP. It
requires `tcp_syncookies=2`, enables supported client/server Fast Open and
`tcp_migrate_req=1`, performs ordinary data exchanges, and creates valid
SO_REUSEPORT listeners with deferred accepts. Closing one listener while
ordinary clients are pending exercises request migration; the defer interval
allows timer expiry before the remaining listener accepts and verifies every
payload. It does not force hash insertion failure, allocator reuse, refcount
failure or a crash.

The exact target configuration
`/nix/store/yw7by14bl6b89wwnh1f42107czykd20g-linux-config-6.12.113`
has `CONFIG_INET=y` and `CONFIG_IPV6=y`. The target Makefiles place the changed
IPv4 and IPv6 objects in the built-in networking objects, so every authored
function currently declares `object = "vmlinux"` and source-derived
`sympos = 0`. These remain provisional until D6's exact target-bound producer
confirms emitted functions, clones, objects, positions, imports and
relocations.

## Transition and qualification risks

- A one-stage transition is not source-proven safe: a new lookup may retain a
  transient request reference while an old cleanup path directly frees the
  object. All five `.3` lifetime functions must converge before `.4` begins.
- Reverse must converge removal of both lookup guards before `.3` removal.
  Source inspection found no persistent patched-only field, representation or
  extra grace-period state after lookup convergence, but target-bound emitted
  closure remains a later gate.
- The operation adapter must consume the supplied complete contiguous stack;
  it must not hardcode two members. It exercises valid IPv4/IPv6 TCP,
  `tcp_syncookies=2`, supported Fast Open, reuseport migration, listener close,
  pending-handshake/timer expiry, cleanup and progress. It must not reproduce
  the vulnerable race or use grooming, crash injection or forced transitions.
- The producer must later reconcile all emitted functions, clones, objects,
  sympos, imports and relocations. No source-name list proves artifact closure.
- D9 owns the `.2` network-family helper/validator and other supplied-stack
  compatibility files. D4b does not edit them.

## Checks and remaining gates

- Linux worktree is clean at split tip
  `564f9982a87625e006b8465bdb4a7deb51cf55e0`.
- All three commit messages use temporary files, retain truthful provenance
  and fit the 80-column commit-message limit. Linux declares no active commit
  hook framework in the canonical bare repository.
- Canonical and split source diffs apply to the exact target with
  `--whitespace=error-all`; `git diff --check` passes at each stage.
- Fresh canonical generation is byte-equal to all three application payloads.
  From the exact target, applying those payload bytes in authored order through
  an alternate Git index succeeds without fuzz and produces tree
  `944294468718afc9b6683a7f37e448f05d89596c`, exactly the split-source tip.
  Their SHA-256, blob and stable patch IDs match the source table above.
- All nine Nix descriptors, oracle manifests and helpers parse; the six
  descriptors/manifests evaluate. Flat fix discovery and exact fix/oracle
  closure validation pass for both stages. `nixfmt --check` passes.
- All three executable validators pass `bash -n` and ShellCheck 0.11.0. The
  three rendered operation tools build and pass `bash -n` and ShellCheck; the
  shared Python operation body compiles. All three rendered Ruby oracle bodies
  pass `ruby -c`.
- A synthetic four-member contiguous plan/capture/semantic-result fixture is
  accepted by all three profiles with nine monotone progress checkpoints.
  Negative fixtures refuse a cleanup-validator/migration-row substitution, a
  caller-supplied profile plus the wrapper-bound profile, and a capture whose
  second member source revision differs from its capture-level identity. No
  refusal writes a result receipt.
- The isolated application commit is
  `de6722fc9aa38a75a07ecdbd284e349d88b3a13a`, directly above application base
  `d0633e1923e1702f211023ea5149b8e1f18bd818`. It contains exactly the 15
  owned paths. The complete base-to-head `git diff --check` passes and the
  isolated worktree and index are clean.
- The accepted metadata correction amended local head
  `312067e9c76912585c10b1cddcb4739afd84ad1f` to
  `de6722fc9aa38a75a07ecdbd284e349d88b3a13a`. The old-to-new delta is exactly
  one insertion and one deletion in the cleanup-preparation descriptor: its
  empty prerequisite list became the single f7 fix ID. Both-stage fix/oracle
  discovery and explicit dependency closure, all nine Nix parses,
  `nixfmt --check`, and whitespace checks pass. Payload bytes and their three
  recorded hashes are unchanged; the operation tools, fixtures and source
  application were outside this metadata-only retest boundary.
- Repository-declared Overcommit 0.76.0 configuration was signed in the actual
  isolated worktree. The full pre-commit hooks passed before the commit; the
  original and amended commit invocations reran pre-commit and commit-message
  hooks through clean-B4
  toolchain revision `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
  The application branch has no upstream or remote-containing ref and was not
  pushed.
- Target-bound producer build, structured closure, final four-member capture,
  full forward/reverse VM qualification, integration, publication and rollout
  remain central later gates.

## R1 measured request-timer migration remediation

The complete-branch review at application head
`d5fb08e773024abd32cd5d98581c3b2cc47744fb` found that the original
reuseport workload could pass without proving request migration or the timer
path. This section supersedes the earlier source-derived timer-expiry workload
description for the review-fix candidate; it does not rewrite the historical
D4b receipt or change source, payload, descriptor, oracle ID, catalog or
transition ownership.

Exact-target source inspection establishes the replacement observation:

- target `tcp_check_req()` sets the deferred request's `acked` bit and returns
  before child creation when a bare ACK arrives under `TCP_DEFER_ACCEPT`;
- after the primary listener closes, target `reqsk_timer_handler()` selects the
  successor, clones the request, installs and rearms its timer, replaces the
  ehash node, then increments `LINUX_MIB_TCPMIGRATEREQSUCCESS`;
- the helper sends no payload until the measured success delta reaches the
  exact request count, so `inet_csk_complete_hashdance()` cannot supply the
  observed increments, and the deferred requests are not accept-queue children
  for `inet_csk_listen_stop()` migration;
- `/proc/self/net/netstat` folds the same per-network-namespace
  `net->mib.net_statistics` table and names the two fields
  `TCPMigrateReqSuccess` and `TCPMigrateReqFailure`.

The candidate binds both sockets but initially listens only on the primary.
Eight clients complete deferred handshakes without payload; the successor then
listens and the primary closes. For each family, a fresh adjacent baseline is
polled for exactly eight successes and zero failures before payload is sent.
All eight successor accepts and round trips must then finish. IPv4 completes
before the independently baselined IPv6 operation. Each family record retains
the counter source and scope, the unchanged `/proc/self/ns/net` identity,
baseline/final/delta values, request count, accepted count and round-trip count.

The Python worker atomically replaces one same-directory JSON evidence file
only after both family operations and socket cleanup complete. The evidence
names its operation number; the shell worker advances the count only after that
rename, and the Ruby result requires the last evidence operation to equal the
final completed count. The result embeds this object as
`timerCallbackMigration`; `timerExpiry` is absent. The shared validator binds
the object to the result operation count and validates exact counter arithmetic,
eight success increments, zero failure increments, both family identities and
all request/accept/round-trip counts. The unchanged cleanup and lookup wrappers
continue to apply the same owner under their fixed profile identities.

The review-fix application candidate changes exactly these three paths:

- `os/livepatches/batches/6.12.113/3/qualification/helpers/tcp-reqsk-migration-timer-lifetime.nix`,
  SHA-256
  `8c05b499a1e897dfc3545d9b303457509689f1372f413b773e635d6f808cee6a`;
- `os/livepatches/batches/6.12.113/3/qualification/validators/tcp-reqsk-migration-timer-lifetime.sh`,
  SHA-256
  `a0542d165fd5340bf38c245c5344cdef5a18d573026cc39e5ab6f9bb287ccd3e`;
- `docs/os/livepatches/6.12.113.md`, SHA-256
  `cdcce623bfd32ce8a12ba4c221dd2eaeea22f7cab7a4ca81328bfd7fd1dd94f1`.

Focused checks on the uncommitted candidate passed:

- all three helper profiles parse and pass `nixfmt --check`; their rendered
  operation tools pass `bash -n` and ShellCheck 0.11.0, and all three rendered
  Ruby oracle bodies pass `ruby -c`;
- the shared Python body, SHA-256
  `aedc20a1838965d912830465980a15627d4bea4c50529131a42b2169bbea62d9`,
  compiles;
- the shared validator and both wrappers pass `bash -n` and ShellCheck 0.11.0;
- valid synthetic four-member migration, cleanup and lookup receipts are
  accepted with nine monotone checkpoints;
- separate missing-path, internally consistent zero-success, nonzero-failure,
  accepted-count mismatch and round-trip mismatch markers are refused without
  a receipt; supplied-stack identity, forward order, reverse order, module
  cleanup and fatal-health-noise negatives also refuse without a receipt;
- strict MkDocs, `git diff --check`, exact three-path scope, unchanged modes and
  empty-index checks pass.

The cleanup and lookup wrapper hashes remain, respectively,
`25ee331a96d23ec04dc927900e0cecd08ccf975cd05fdeca1536e6fdf43eaf17` and
`4f63f9c47c954b446eb76606a62cd5adde23c69535fc05a65aa065f6d1f3acbc`
for helpers, and
`0499c57322ed09665622fee34e47a0190490a1e18e57f4a28de42abb7faba041`
and `44219df8f45eff84fc9a662fe8fd471d3e86b29d758ece9404630f4d2b029a42`
for validators. No physical workload, producer, module, capture, VM, aggregate,
CI, push or lifecycle action was run. The candidate is not staged or committed;
the complete AMD and Intel/KVM campaigns remain later gates and no old receipt
can satisfy the new measured evidence contract.

One initial tool-discovery `nix develop` unexpectedly began realizing the broad
development shell. It was stopped at the 30-second bound before the requested
tool command ran; both client processes were confirmed stopped. The focused
checks then used already present store binaries and direct helper evaluations.

## R1 committed remediation and final-H refresh

The accepted three-path R1 candidate was folded directly into the unpublished
request-socket logical owner. The old head
`d5fb08e773024abd32cd5d98581c3b2cc47744fb` is retained by local branch
`2026-11-19-livepatch-backport-process-r1-pre-amend`. The amended final head is
`b17e2983f129646b99624f176b7fb850c05ce6ce`, tree
`4832567b76dd396089d7f0f520f2be676e66d2c7`, with unchanged parent
`48e95088b5d49006dddc144ac33a85a0cd5f4e97`.

The complete `52eb4de029f..` old and new ranges each contain ten commits. Their
first nine commit objects are identical; only the final request-socket commit
changed. The old-to-new tree delta is exactly the accepted three paths and
207 insertions/16 deletions. All three committed file SHA-256 values match the
candidate values above. Therefore no payload, descriptor, catalog, lock,
native target, module input, thin wrapper or other logical owner changed, and
no fixup or WIP boundary was added.

Declared hooks were installed from the repository's canonical bare hook path.
The accepted pinned clean-B4 environment completed the full explicit
pre-commit run: RuboCop and Nixfmt passed. `git commit --amend -F` in the same
environment reran Nixfmt and the commit-message hooks. Subject and trailing
period checks passed. TextWidth reported only nonfatal lines longer than 72;
every message line is within the explicitly required 80-column bound. The
message preserves `livepatch: add staged request-socket fixes` and records the
eight-success/zero-failure before-payload contract. The temporary message
SHA-256 is
`71cd4a2c4adfb6890549ef32d68625f8f18be252d3017737e70ab120df9c4395`.
The final worktree and index are clean with no rebase, merge, cherry-pick or
revert state. The exclusive mutation window was released before the following
read-only refresh.

### Final-H source-bound topology

The clean Git-flake plan reports source revision exactly
`b17e2983f129646b99624f176b7fb850c05ce6ce`, four contiguous members, 38
active oracles, 76 coverage tuples, eight required profile/platform tuples and
84 plan/matrix rows. After removing only `sourceRevision`, its canonical JSON
is byte-identical to the accepted `d5fb08e77` plan at SHA-256
`d95bbe288f7628b72fbaf5f11a574372840c66e214addfcb9ab377e2dc1c71ac`.
The matrix is also byte-identical at
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`.

All four evaluated producer records are byte-identical to the accepted
`d5fb08e77` records at SHA-256
`be0bf116d81ce0feee2013722592d3497f40ed2c88a4546d86f3d0268b282577`.
Their derivation/output tuple table is unchanged at
`88f16f98f47f8320714245d72bf2f33e6f952cfc698c73290a9576811dc6bf60`:

| Release | Derivation | Output |
| --- | --- | --- |
| `6.12.113.1` | `/nix/store/v897k3kk4frl09qyllq3z1ldcix0v2n4-lp_612113_1_4e10860a4326-1.drv` | `/nix/store/mgwk91h5w92qpwmwlfs4a2aixqqqh351-lp_612113_1_4e10860a4326-1` |
| `6.12.113.2` | `/nix/store/8akqi6jl7igvwi6b3jvm6a9g4ramk8zm-lp_612113_2_afcd655449a9-1.drv` | `/nix/store/4d1q7z3s8cns524r0v6gyq5dhajq3y62-lp_612113_2_afcd655449a9-1` |
| `6.12.113.3` | `/nix/store/y7g2fhqcifnqgy8s07zz557g88s97b81-lp_612113_3_b71ceb2c867f-1.drv` | `/nix/store/bigdlmy24kin2zwkj1bw48jibc0c3hd1-lp_612113_3_b71ceb2c867f-1` |
| `6.12.113.4` | `/nix/store/wrmzy88c6phsa435cm8smwhvbmrsx0ic-lp_612113_4_7ee2ede6bd9f-1.drv` | `/nix/store/3mkgwn1sakd86qals6m45bkcvjb25k4h-lp_612113_4_7ee2ede6bd9f-1` |

The sorted direct input scopes remain 34 derivations plus, respectively, 5,
42, 6 and 5 sources. Their unchanged SHA-256 values are
`e462d42a1f3b1a50d7d6dc42c0dfcd850196776106b42ff5e09170b7ce0d612d`,
`4b2c3fbdafc52efe3562a8a484ea6599451772dd87d93d5535aa7306de16bd8b`,
`2db677d7625d8ed2e9fe8a494889e5504e251a8990f5b1749012f3aae4fee74f`
and `08d5cd9d0ecc7db229757703654778bac15e871a6bd7238340404bd324b9e937`.
The source-binding record changes only application head/tree; `flake.lock`
remains SHA-256
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`
and native source remains
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. No producer or output was
realized.

The final-H-bound synthetic packet again accepts the migration, cleanup and
lookup profiles and refuses missing evidence, zero success, nonzero failure,
accepted-count mismatch, round-trip mismatch, identity mismatch, forward and
reverse order mismatch, incomplete module cleanup and fatal health noise. No
refusal writes a receipt. Its result SHA-256 is
`54d65d1f4a8ca7fed13dcdfff2fe5561fc2d64a0f2b0f93f72d22f5e27a05615`.
Candidate syntax, render and documentation checks remain reusable because the
committed bytes and three file hashes are exact.

The ordinary 324-row E2 inventory was not rerun. R1 changes only the shared
request-socket helper, validator and target-page prose; classifier, normal
selection, workflow, descriptor and oracle-manifest bytes are unchanged. The
byte-identical normalized plan, matrix, producer metadata and direct input
scopes prove that the prior 311-eligible/13-excluded classification has no new
input. Repeating that full inventory would add no evidence for this finding.

Ignored refresh artifacts are under `.r1-final-h-topology.b17e2983/`; their
principal SHA-256 manifest is
`29ef771639e84fbb1006c62b3e3eef37c0430beebd37d0e20a398dfeb54d73c1`.
A broad `nix flake show` discovery query was stopped after its 30-second bound
and not reused. The accepted direct plan/package evaluation route completed,
and no Nix evaluation or hook process remains. No actual TCP workload, kernel,
kpatch, producer, module, capture, prebuild, VM, aggregate inventory, CI, push,
integration, deployment or lifecycle action ran.
