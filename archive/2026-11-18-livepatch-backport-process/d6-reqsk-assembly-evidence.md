# D6 request-socket assembly evidence

## Phase 1 result

Phase 1 is committed on the isolated vpsAdminOS request-socket branch. It adds
only the six shared batch files for releases `6.12.113.3` and `6.12.113.4`.
No `.2` catalog was synthesized, no target page or existing producer/payload
input was changed, and no build, capture, VM or publication action was
performed.

- Worktree: `worktrees/2026-11-18-livepatch-backport-process/vpsadminos-reqsk`
- Branch: `2026-11-18-livepatch-backport-process-reqsk`
- Accepted D4b parent: `de6722fc9aa38a75a07ecdbd284e349d88b3a13a`
- Phase 1 commit: `b212ebb554ff7904c918c4e71ee5177f065c0111`
- Phase 1 tree: `ab1e3b793f674a2afe47046d982185f1376a7533`
- Commit subject: `livepatch: assemble request-socket stages`
- Publication: not performed
- Migrations: none

The accepted 15 D4b fix-local files were not edited. Their sorted
path-and-content SHA-256 aggregate remains
`8b6bdd1c66260c0cbdc52cd4848128f63de5be3c664795a1af22fbb22be20974`.

## Authored batch contract

`6.12.113.3` is an additive payload-revision-1 successor of `6.12.113.2`.
Its series order is the canonical f7 timer correction followed by the d691
lifetime split:

1. `tcp-stop-failed-migrated-reqsk-timer`, owned by
   `tcp-reqsk-migration-timer-lifetime` and covering CVE-2026-99270.
2. `tcp-refcount-failed-reqsk-cleanup`, owned by the non-CVE
   `tcp-reqsk-refcount-cleanup-preparation`, which names the migration fix as
   its semantic prerequisite.

The `.3` expected source-function union is `inet_csk_complete_hashdance`,
`inet_csk_listen_stop`, `reqsk_timer_handler`, `tcp_conn_request` and
`tcp_get_cookie_sock`, all provisionally in `vmlinux` at sympos 0. It selects
the two existing ordinary request-socket oracles.

`6.12.113.4` is an additive payload-revision-1 successor of `6.12.113.3`. It
contains only `tcp-reject-unhashed-reqsk-after-reference`, owned by
`tcp-reqsk-lookup-refcount-lifetime`. That fix covers CVE-2026-99288 and names
both `.3` fixes as prerequisites. Its expected source-function union is
`__inet6_lookup_established` and `__inet_lookup_established`, provisionally in
`vmlinux` at sympos 0. This is the first batch that claims the complete
CVE-2026-99288 correction.

Both units use the four existing generic set profiles and the existing AMD and
Intel runner classes. Both currently select `development-short`; the complete
four-member plan takes aging policy from the selected `.4` tip. Forward order
is `.3` convergence before `.4`. Reverse order removes and converges `.4`
before `.3`. The two tiers have disjoint authored source-function sets, so
their predecessor function-lineage lists are empty; their semantic dependency
is represented by the consecutive batch references and exact fix
prerequisites.

## File identities

| File | SHA-256 |
| --- | --- |
| `os/livepatches/batches/6.12.113/3/default.nix` | `6be64c980b46f52c0ebf2d0663119e0b1be528bada4665fe0c821967bd14bd6a` |
| `os/livepatches/batches/6.12.113/3/series.nix` | `e72c8816b8d82397ba706bea37314b9d6cb337c1b5054e2f38776c849e0fc236` |
| `os/livepatches/batches/6.12.113/3/qualification/default.nix` | `cd5aac2baf5c9bde71a15a021900c5e029baa7eb2a0d98fcdf3749ad6b930a34` |
| `os/livepatches/batches/6.12.113/4/default.nix` | `936655e68e7aae93b8300c31b73e37b06b8acc189559b7f246fbef03310206b9` |
| `os/livepatches/batches/6.12.113/4/series.nix` | `f78aa29f5853ff9735dcc3e398b09a9cec004caaa80465646c6f7e636ea855f3` |
| `os/livepatches/batches/6.12.113/4/qualification/default.nix` | `73a75f4651794db60941f3b9ddff1d781bcbe43bb494a4df5ca9abbc58964af9` |

## Phase 1 checks

All checks used the actual isolated source at the phase-1 commit or its exact
pre-commit contents:

- `nix-instantiate --parse` passed for all six authored Nix files.
- Pinned `nixfmt` 1.5.0 formatting and `nixfmt --check` passed for all six
  files.
- Direct `nix eval --impure` imports of `os/livepatches/lib.nix` called
  `validateBatchUnit` for `.3` and `.4`. This also exercised deterministic fix
  and oracle discovery, series ownership and exact oracle closure. Assertions
  covered release and predecessor identities, ordered patch/fix/oracle IDs,
  five-plus-two function ownership, CVE and prerequisite assignments,
  additive mode, payload revision, `vmlinux` target, empty callback/state and
  predecessor-function lineage, generic profiles, platforms and selected
  evidence class. Result: pass.
- Per-file `git diff --check --no-index` passed before staging, and
  `git diff --cached --check` plus committed `git diff-tree --check` passed.
- Exact scope assertions found six new shared files and no other worktree or
  index change. The committed worktree and index are clean.
- Mandatory hooks ran through
  `nix develop 'git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c'`.
  RuboCop and Nixfmt passed in the explicit pre-commit run. Commit-time Nixfmt
  and all commit-message hooks passed; TextWidth emitted a non-fatal warning
  for a body line longer than 72 characters.

Full catalog normalization was deliberately not run: the isolated D4b branch
does not contain the accepted coherent `.2` catalog, and phase 1 forbids
synthesizing it. No clean-old-source or partial catalog result is presented as
current assembly evidence.

## Provisional closure and phase 2 hold

The authored function names and sympos are source-level expectations only.
Empty import and relocation lists are provisional, not artifact evidence.
Phase 2 must reconcile functions, changed objects, clones, sympos, imports and
relocations against the existing target-bound producer and its structured
inspection/closure evidence. Any discovered predecessor overlap must be
represented before a build or coverage claim.

Phase 2 remains blocked until the lead explicitly releases it after accepted,
coherent D5 and D9 inputs and resolution of the remaining `.2` source issues.
It then owns the sequenced rebase/transfer, complete `.1` through `.4`
normalization, serialized target-page first-correction coverage, exact producer
and capture evidence, and the final review packet. This phase-1 commit does not
approve CVE-2026-99249, the 4a52 source, a producer artifact, qualification or a
runtime campaign.

## Phase 1b provisional affected-object admission

Phase 1b used the released D6 object-admission brief from `design.md` snapshot
SHA-256
`880d2a16579dd5917539a6adf96a1366a09d4b9c8ecc3326cc0f4ac523cbf363`.
The design document had subsequently grown to
`12525de98c9b56196d7619d3b5d5cfc148eeae16dd9547797ca4504eecdd9f30`
when this evidence was finalized. The five-object scope and native-per-batch
baseline remained the controlling contract.

The successful probe ran only:

```text
bash .d6-reqsk-focus/probe-r4.sh
```

It started at `2026-11-19T11:14:30Z`, ended at
`2026-11-19T11:15:23Z` and exited zero. It compiled five patched translation
units, ran objtool on those five objects and invoked `create-diff-object` five
times. It did not build or link a kernel, vmlinux or livepatch module. No probe,
compiler or CDO process remained after the terminal result.

The earlier attempts are diagnostic history, not partial admission evidence:

- r1 stopped before extraction or compilation because the packaged config and
  retained Kbuild `.config` differed byte-for-byte in their generated
  `Linux/x86_64` versus `Linux/x86` banner. The 6,962 option lines have the same
  SHA-256, `e8f8a41e83aad81cf5ca9ab81dcd6f7688c7d750640671abb93946e8d4357a8f`,
  and the generated `autoconf.h` define sets have the same SHA-256,
  `ced4ca5bb22026286d94b3255283a476a26c8317026dfa5418bf6384105c5dce`.
  The successful run copied the exact packaged config.
- r2 stopped before extraction or compilation because the immutable target-dev
  `Module.symvers` contains 24,119 configured built-in and module records,
  while the retained producer's pre-patch built-in CDO input contains 11,973.
  Both have unique names; every retained row occurs byte-identically in the
  target authority, with no retained-only or conflicting row. The remaining
  12,146 target rows describe configured modules outside the built-in CDO
  subset. r4 verified the target authority and passed the exact producer subset
  to CDO.
- r3 reached only the first saved GCC argv and stopped before GCC read source.
  A disposable Bash substitution had split the `-Wp,-MMD` argument, so GCC
  refused multiple inputs. It produced one copied native original object, no
  patched object and no CDO output. r4 corrected only that command
  specialization by replacing the complete saved argument.

No retry changed a payload, source file, retained producer tree or repository
worktree.

### Inputs and command identity

The successful comparison used exact native target commit
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, its source archive SHA-256
`22fc81a2c9999295b100ae01cf4b10f9107051067037e1ad071c23058d6501d4`,
packaged config SHA-256
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`,
and target vmlinux SHA-256
`8dbf74298340f1d1ddbc3665140ea599485af2cb7410e956faf8c04a28f4d864`.
The target-dev `Module.symvers` SHA-256 is
`fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6`;
the faithful built-in CDO subset is
`7c335d4b2aeeea6bf16c8d064aae9c2567e4e789d1b5a95720152ac6cc8925ad`.
The retained parent `vmlinux.symtab` SHA-256 is
`91a09174534218765d6038a9508f5df49ccd49c7a5175435a69f05c2e48d5b74`.

The compiler was the exact saved GCC 15.3.0 wrapper at
`/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/gcc`,
SHA-256
`62236a56a1cf3944d4ae456bf4832f5436852a72765fd22b2f0344fc927decc8`.
The pinned CDO, objtool and stackleak plugin SHA-256 values were respectively
`cb62990e91eabdf1fe277d5d037c2896595e8a3bd638881d367b5dc98cd3742d`,
`c4c57487a7db827dfe1abbe784105c442c729fc7f7fab8df368022369bffc571`
and `030e27ddcd50841bfc0921b2c3bcb32d4c33ccbb0faa0d5d897394e40e4ffa73`.
The CDO command used the exact original and newly compiled patched objects,
target `vmlinux`, retained parent symtab, retained built-in `Module.symvers`, a
stage-specific diagnostic module name, and the output path. Its flag set was
empty; no legacy `--klp-arch` option was used. Stage names were
`d6_reqsk_stage3_probe` and `d6_reqsk_stage4_probe`.

Every patched compile command was derived from the saved native Kbuild command
with only the dependency-output path, patch include path and patched object path
specialized. All retained compiler flags, `-ffunction-sections`,
`-fdata-sections`, the patch includes and the saved environment were present.
The exact one-line command logs have these SHA-256 values:

| Stage/object | Saved specialized command SHA-256 |
| --- | --- |
| `.3` `net/ipv4/inet_connection_sock.o` | `924f5f3260b051fdfa02922ac7d1c414d367e8dbdcdc77ebeba404adab1f41ed` |
| `.3` `net/ipv4/syncookies.o` | `044b8a787c91a51afaca0e4e083d3b066ae6464e28ca35bef17fc0e508afc86a` |
| `.3` `net/ipv4/tcp_input.o` | `836f4a93de88d46ccfe5c5dcd7bcbec5e1234f6e270e256b2ce14a5ed9312e93` |
| `.4` `net/ipv4/inet_hashtables.o` | `7f4ef53d9ccd7dda7f1499e908e57fec9255355964a166c6ea7bad45fbc5d46e` |
| `.4` `net/ipv6/inet6_hashtables.o` | `9dacc47d59c7566f9d17eaf40b3df20a739885ade8ef429e97f73934918c2738` |

The union of the five saved dependency files contains 865 paths and has
SHA-256
`2fd52a4d5761e8081e9e974fa5ef1eda23e3c97bdd44669edf6a6b7b78981873`.
Every dependency in both disposable trees matched the exact native source or
the copied target-generated input. `include/net/gso.h` occurs in none of the
five dependency sets. Its native and retained pre-patch bytes were equal in
this frozen input graph. Any D10-integrated header, dependency-set or shared
representation change therefore requires a fresh compatibility audit before
these objects can be reused.

The payload SHA-256 values were:

- f7 timer predecessor:
  `028d60170accbdf90ed8993867c2be1fdb20f14743c9a1a7ebf788a951fc776c`;
- lifetime split:
  `b829196ff92cada7f96de553bdad70c1688b465ec981154f4af5e2a0487f5c61`;
- lookup split:
  `8b2356486fbaaa07950b80c1e7b4abfd78f2a7c02ba693884987e58dc7088975`.

All three dry runs and applications used `--fuzz=0`, produced no fuzz, offset,
failure or reject diagnostic, and retained the required order. The three `.3`
sources were byte-equal to downstream `f19526fa0c6573f82828edf109f471f30e3c987c`;
the two `.4` sources were byte-equal to downstream
`564f9982a87625e006b8465bdb4a7deb51cf55e0`. `.4` began from a separate native
tree and never used `.3` as its baseline.

### Five-object result

| Stage/object | Patched source SHA-256 | Native object SHA-256 | Patched object SHA-256 | CDO SHA-256 |
| --- | --- | --- | --- | --- |
| `.3` `inet_connection_sock` | `746600281e096ae3bf8ba44f9e4ed20420318286dca49977030fbf263bd90ef7` | `064acdafc2f20a0311750935e98917e5fa61089b27d18fca5773b6d2cb143558` | `9d53f5db91246065c586b0af739382f579955ec7cb91051eac01151aba10d879` | `cc18894ef8f1fbcbb71775b8be3ea100df7c355dfe2e7ea0fb60accda1de8ac8` |
| `.3` `syncookies` | `a1c56b896acd6e615b8dc0b4d856668a626398f30ffbe2410f0be5a7bbb450a6` | `ee45f28bec4d0cd3c7093205235a72982be2a2064a719c7ebc7a90666bfd388f` | `a2f32feb41f9604ac862b616199c0eedd8611777a0cd9b8f49fb5a3f007fe2db` | `396fc9fb7d4e903f1540e6633c128859621bc7fed76b8a3ec90d8639f4240519` |
| `.3` `tcp_input` | `ade187fceeb587cd51e7b7aea4c0e19bb416133442e6ac4eb48116acb8787f0d` | `b52ff1347b8c442b3539a9687b140502aceba1362a03ba762d65ea866322f370` | `8821accdb2cf5827b1a1931a251e4a3b16dfff40872e430d3b7fb73e73c7692d` | `d577deda0858922425bbfda1ce15166302a951b999ede801e123f3e66594b4ff` |
| `.4` `inet_hashtables` | `537ccd9e447507b38360a067259ba393f06288e1e980b9cb79dced9656a38a7a` | `36eaa743428a198c70d1e3852cb6d20685fa524c91b8b7b50ae075c5d31b880d` | `240440b00bf88944c615bd63cb85ccc5514357269cb3ecf2895c3efbb1dfdbe2` | `35e39467403d3009e18d57d3c6e1268d98870c5ef4d86d11ea5fc74a43a87cbb` |
| `.4` `inet6_hashtables` | `80de2ce0f4aefe9300d45c99bc50fa1dd53c0c271ae633890954779a481b4d1e` | `1352a94a953457b0a9d00386c7d217f04d0adf1355cb0f73d54fc7d88c2f158c` | `6d17dc045f25a415bfaea876523862fb6175b0cc1def42e13cf8b6288e503849` | `f8eb71eb8313204ab5f9d7aff5d06752231edd27aba52b09390a7df23564070b` |

All compiler and objtool logs were empty. Every CDO status was zero and each
diagnostic named only the expected changed functions:

- `.3`: `reqsk_timer_handler`, `inet_csk_complete_hashdance`,
  `inet_csk_listen_stop`, `tcp_get_cookie_sock` and `tcp_conn_request`;
- `.4`: `__inet_lookup_established` and
  `__inet6_lookup_established`.

For every translation unit, the original and patched defined-function name
sets and complete defined-`OBJECT` name/size/binding inventories are identical.
Each CDO defines exactly its expected changed functions plus their 16-byte
`__pfx_` entry prefixes; no new helper, clone or additional redirect was
emitted. Each of the seven target functions occurs exactly once in the parent
vmlinux. Its native object contains exactly one function symbol, exactly one
16-byte prefix and exactly one matching patchable-function-entry relocation.
The resulting target sympos is 0 for all seven functions.

The source and disassembly preserve the intended split. f7 changes the failed
migration drop to stop the cloned timer before the no-ownership path. The
lifetime tier replaces direct request frees with the corresponding `reqsk_put`
releases in migration, hashdance, listener-stop, SYN-cookie and Fast Open
failure paths. The lookup tier changes only the IPv4 and IPv6 post-reference
checks: an unhashed node or a repeated tuple mismatch drops the acquired socket
reference and restarts. The exact CDO function inventory proves that this
source change did not expand into another redirect or compiler clone.

### Import, relocation and data candidates

The CDOs have 37 distinct ordinary undefined symbols in `.3` and six in `.4`.
Every per-object occurrence resolves exactly once in the parent vmlinux and
occurs byte-identically in both the target-full and retained built-in
`Module.symvers` inputs. The `.3` union is:

```text
__SCT__cond_resched __dynamic_pr_debug __fentry__ __kmalloc_noprof
__local_bh_disable_ip __local_bh_enable_ip __rcu_read_lock
__rcu_read_unlock __stack_chk_fail __x86_indirect_thunk_rax
__x86_indirect_thunk_rdx __x86_return_thunk _raw_spin_lock
_raw_spin_lock_bh _raw_spin_unlock _raw_spin_unlock_bh const_pcpu_hot
dev_get_by_index_rcu dst_release get_random_u32 inet_csk_reqsk_queue_add
inet_csk_reqsk_queue_hash_add inet_reqsk_alloc init_timer_key jiffies
kfree kmem_cache_free l3mdev_master_ifindex_rcu memcpy mod_timer
net_ratelimit refcount_warn_saturate reuseport_migrate_sock sk_free
stackleak_track_stack tcp_parse_options tcp_tw_isn
```

The `.4` union is `__fentry__`, `__x86_return_thunk`, `inet_ehashfn`,
`inet6_ehashfn`, `refcount_warn_saturate` and `sock_gen_put`.

Payload-local KLP relocation records occur only in the `.3` CDOs:
`inet_connection_sock.o` has 13 records, `tcp_input.o` has eight, and
`syncookies.o` plus both `.4` objects have zero. The recorded target and sympos
tuples, with occurrence counts, are:

| Object | Target | Sympos | Type/binding | Records |
| --- | --- | --- | --- | --- |
| `inet_connection_sock.o` | `__SCK__cond_resched` | 0 | `OBJECT GLOBAL` | 1 |
| `inet_connection_sock.o` | `__inet_csk_reqsk_queue_drop` | 1 | `FUNC LOCAL` | 3 |
| `inet_connection_sock.o` | `inet_child_forget` | 1 | `FUNC LOCAL` | 5 |
| `inet_connection_sock.o` | `inet_ehash_insert` | 0 | `FUNC GLOBAL` | 1 |
| `inet_connection_sock.o` | `inet_reqsk_clone` | 1 | `FUNC LOCAL` | 3 |
| `tcp_input.o` | `tcp_ecn_create_request` | 1 | `FUNC LOCAL` | 2 |
| `tcp_input.o` | `tcp_openreq_init_rwin` | 0 | `FUNC GLOBAL` | 2 |
| `tcp_input.o` | `tcp_peer_is_proven` | 0 | `FUNC GLOBAL` | 1 |
| `tcp_input.o` | `tcp_syn_flood_action` | 1 | `FUNC LOCAL` | 1 |
| `tcp_input.o` | `tcp_timeout_init.constprop.0` | 1 | `FUNC LOCAL` | 1 |
| `tcp_input.o` | `tcp_try_fastopen` | 0 | `FUNC GLOBAL` | 1 |

Each tuple resolves to exactly one parent target symbol, and the CDO-recorded
sympos agrees with the target symbol's GLOBAL or LOCAL binding. These are
object-level candidates for final `.klp.sym` imports. They do not include the
release framework or final link result.

Across the five CDOs, all non-debug relocations use only `R_X86_64_32S`,
`R_X86_64_64`, `R_X86_64_PC32`, `R_X86_64_PC64` and `R_X86_64_PLT32`.
The per-object totals are 383, 44, 222, 21 and 21 in the object order shown in
the result table. The complete section/type/symbol/count inventory is retained
in the raw inspection manifest; CDO reported no unsupported relocation.

No CDO output contains a `.data` or `.bss` section. The source-data candidates
carried into CDO outputs are existing read-only strings and, for
`tcp_input.o`, existing dynamic-debug records:

- `inet_connection_sock.o`:
  `.rodata.inet_csk_destroy_sock.str1.8`;
- `tcp_input.o`: `.rodata.tcp_syn_flood_action.str1.1`,
  `.rodata.tcp_syn_flood_action.str1.8`,
  `.rodata.tcp_parse_options.str1.8`,
  `.rodata.tcp_measure_rcv_mss.str1.1`,
  `.rodata.tcp_measure_rcv_mss.str1.8`,
  `.rodata.tcp_shifted_skb.str1.1`, `.rodata.tcp_queue_rcv.str1.1`,
  `.rodata.tcp_undo_cwnd_reduction.str1.1`,
  `.rodata.tcp_fastretrans_alert.str1.8`,
  `.rodata.tcp_rearm_rto.str1.8`, `.rodata.tcp_ack.str1.1`,
  `.rodata.tcp_fin.str1.8`, `.rodata.tcp_conn_request.str1.8`,
  `.rodata.__func__.0`, `.rodata.__func__.1`, `.rodata.__func__.4`,
  `.rodata.str1.1`, `.rodata.str1.8` and `__dyndbg`;
- `inet_hashtables.o`: `.rodata.__inet_check_established.str1.1` and
  `.rodata.str1.1`;
- `inet6_hashtables.o`:
  `.rodata.__inet6_check_established.str1.1`.

`syncookies.o` carries no source-data candidate. The only defined `OBJECT`
symbols retained in any output are the pre-existing `tcp_input.o` objects
`__func__.0`, `__func__.1`, `__func__.4`, `descriptor.7` and `descriptor.8`,
with the same names and sizes in original and patched objects. The remaining
allocated non-text sections are ordinary kernel metadata (`.smp_locks`,
`__bug_table`, `__jump_table`, `.static_call_sites`, `.retpoline_sites`,
`.return_sites`, `.call_sites`, `.orc_unwind`, `.orc_unwind_ip`,
`__mcount_loc`) and CDO metadata (`.kpatch.strings`, `.kpatch.funcs`,
`.kpatch.relocations`, `.kpatch.symbols`) as applicable. The exact per-object
section inventory is preserved in the raw evidence.

### Raw evidence and stopping boundary

Disposable ELF and inspection output is under `.d6-reqsk-focus-r4/` and is not
a release artifact. The successful base probe and r4 wrapper SHA-256 values are
`0330208dbfbc4a2e62d6502e1d6a3072556b62ca58e16ca33a33e8b3cff0cfc3`
and `7b53d6163c09c99bb3bfacd8e9091f06523ca386661d19c59b0680a668cd7b3e`.
The final raw artifact manifest contains 343 files and has SHA-256
`8b717b120224ef5a4c25947298c78542c1038858b81365069f3ddf8b5d8a9e00`.
Key summary identities are:

- target-entry inventory:
  `f6e3c4066f48e8094d74de8ea11fe2176a19491c27cfe9cb6eb6b4afeb798702`;
- ordinary-import validation:
  `794277627190570d44eac3c973ab9224d1c3acdb0bc0184e71040aebc918b5b2`;
- KLP local-relocation tuples:
  `ca09900403596e9b0ff16399278a25a3d65d90fc92ba9e280ba6ef69534f4351`;
- allocated non-text section inventory:
  `93fa8c7de06a4a0475154c608b81f2a3a11d51d8e8ecc2cb77c87e1a6bfde092`;
- output-object provenance:
  `e4cc020c041f1191e640770aa98909d7118b77d7f9cbbdf7d369d8458143b9f6`.

This result admits the seven approved changes in their exact five native-target
objects. It does not admit a linked module or establish framework imports,
final `.klp.rela` sections, complete built-in closure, callback/state behavior,
module identity, predecessor compatibility, plan/capture, qualification or
coverage. Accordingly, the shared `.3` and `.4` expected-import and relocation
lists remain provisional and unchanged until the complete module/framework
inspection. No fix-local descriptor amendment is indicated by this probe.

Phase 2 remains held for the accepted coherent D5 head. The newly approved D10
source prerequisites did not change this frozen run, but any integrated D10
header, shared-representation, compiler-command or dependency-set change must
be audited before reuse. No catalog, target page, capture, VM, publication or
lifecycle action follows from this provisional result.

## Post-D10 read-only reuse audit

This bounded continuation audited the accepted D10 delta against the frozen
phase-1b inputs. It did not replay a compiler or CDO and does not release D6
phase 2. The accepted pre-audit evidence digest was
`1501ba588def2125d07a8d6d90d82072f8f19555e61d31f5eed070aeb5866399`.

### Accepted D10 authorities

- vpsAdminOS application commit:
  `e870e7e3c724e936fae03ac520698a8a1e24499d`, tree
  `8379c29efdbcf254ef7bf22e7fd2b4dfcb0c9c03`.
- Published Linux development source:
  `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7`, tree
  `29ba9a63500a1f57345225b5a5dfd094d4d0b98e`.
- Exact native parent:
  `1dfea587406b7dd79973831d1677fb2418e5e9aa`.
- Accepted D10 evidence: `d10-pidns-evidence.md`, SHA-256
  `2c2bfe4f92b71a495243dd54bb3bc0e61bc3ac4af1ac0e5732ebae47d7b1e5b6`.

The Linux source is an exact three-commit descendant of native:

1. `08a867c6a7a9bc80354760bfd1a19652c4900a42`, pristine freezable-wait
   prerequisite;
2. `1415ca4c3fcd945a940b99210281a3dd2889e8fb`, localized no-notify guard;
3. `7d8430b9bc0d47578d0146d0d924c1d6ef355ba7`, pristine reaper-progress
   correction.

The target-to-source diff changes exactly two paths, with 34 insertions and
four deletions:

| Path | Native blob | D10 blob | Delta |
| --- | --- | --- | --- |
| `kernel/exit.c` | `e9048e5731dadfc70a2b5321b62860d21b7d576a` | `da89b960453963be7e84803ceeaf89aed60e105f` | 7 insertions, 2 deletions |
| `kernel/pid_namespace.c` | `d70ab49d5b4a65bb1f7de2e85378f8af647eee27` | `7798a1b4fd5e699432108e088487c9c518c63f29` | 27 insertions, 2 deletions |

The full-index raw path/blob manifest SHA-256 is
`de8dc04d2009420e8b09ab7fcd3f822c895eb0763fb6da8efd0ec512cf920555`;
the full-index binary diff SHA-256 is
`ccd8448ae5df11c5154b678aa026f5d9b3394ee01649355f6dcb67972fd07df6`.
`git diff --check` passes.

The accepted application payload bytes agree with that localized source
scope:

- `pidns-make-reaper-waits-freezable.patch`, SHA-256
  `a8c215873277429816ad74fd5d32e3a4f68a1b0f8437f304853be5bfa99f8c1e`,
  changes only `kernel/exit.c` and `kernel/pid_namespace.c`;
- `signal-localize-no-notify-guard.patch`, SHA-256
  `e0ef833e776101571174cda0c9df6dcfbff7d75bdf92a1f264f3d5039160b041`,
  changes only the same two files;
- existing `pidns-preserve-reaper-signal-progress.patch`, SHA-256
  `1fdd54176e8621fc2ebf262a885550285de29979eb3db6aa50aa119ecaa5f8a4`,
  changes only `kernel/pid_namespace.c`.

The application commit changes ten fix-local or qualification paths under
`os/livepatches/batches/6.12.113/2/`. It does not change the livepatch producer,
kernel target, toolchain, shared `.3`/`.4` files or any reqsk payload.

### Dependency, header and representation comparison

The D10 two-path source delta has an empty intersection with the frozen
five-object dependency union. A direct tree-object comparison of every one of
the 865 saved dependency paths found:

- 842 source-controlled dependencies present in both native and D10 trees;
- 23 generated or build-only dependencies absent from both Git trees;
- zero changed source-controlled dependencies; and
- zero source-controlled dependencies missing from the D10 tree.

The five reqsk sources are byte-identical between native and D10:

| Source | Native and D10 blob |
| --- | --- |
| `net/ipv4/inet_connection_sock.c` | `eeee6f75833767f0ae5878bb285fbde63d027654` |
| `net/ipv4/syncookies.c` | `66d5272c5abb99ba1e3cd294617ec259e803a77c` |
| `net/ipv4/tcp_input.c` | `5c581d4821c1dcce1c89f29c5d4a73865b668c73` |
| `net/ipv4/inet_hashtables.c` | `37a6acff537e6511a84b7cdfc61af2412eb2cb0b` |
| `net/ipv6/inet6_hashtables.c` | `9ec05e354baa69d14e88da37f5a9fce11e874e35` |

The D10 adaptation newly includes `linux/cleanup.h` from its C file and uses
the existing task/signal interfaces, but it changes no header. The relevant
headers are dependencies of the reqsk objects and retain identical native/D10
blobs:

| Header | Native and D10 blob |
| --- | --- |
| `include/linux/cleanup.h` | `f019c6666956f67e21ecb4be86492bfd61d33ba7` |
| `include/linux/sched.h` | `e7eba55953ac18618c217b5f044a081087859a0e` |
| `include/linux/sched/signal.h` | `21e496bb1c1bdb807489bb8dcfc49c9e3669a341` |
| `include/linux/thread_info.h` | `9ea0b28068f49cbeae6baccd42cd07eb8c13af4f` |

The earlier `.2` GSO boundary is also unchanged. `include/net/gso.h` is absent
from all five dependency sets and retains native/D10 blob
`29975440cad51e667591ddb1d5df6f866d74c2ee`.

D10 gives the existing `PF__HOLE__00800000` task flag a localized meaning in
only `kernel/exit.c` and `kernel/pid_namespace.c`. The defining
`include/linux/sched.h` blob and `task_struct` layout remain unchanged. The
save/restore guard and predicate affect `zap_pid_ns_processes()` and its static
`do_wait()` consumer; they do not add a persisted format, exported ABI or
shared structure member. None of the five reqsk sources refers to
`PF_NO_NOTIFY_SIGNAL`, `PF__HOLE__00800000`, `TIF_NOTIFY_SIGNAL`, the guard,
`do_wait()` or `zap_pid_ns_processes()`. None of those names occurs in the
phase-1b ordinary-import or local-KLP-relocation inventories. This establishes
no source, emitted-function or state-consumer overlap with the reqsk tiers; it
does not claim that D10 has no runtime state semantics of its own.

The immutable target inputs also retain their accepted identities: packaged
config SHA-256
`8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a`
and GCC wrapper SHA-256
`62236a56a1cf3944d4ae456bf4832f5436852a72765fd22b2f0344fc927decc8`.
The 865-path dependency-list SHA-256 remains
`2fd52a4d5761e8081e9e974fa5ef1eda23e3c97bdd44669edf6a6b7b78981873`.
All five saved specialized compile-command SHA-256 values remain exactly those
recorded in phase 1b. D10 changes no config, generated header, compiler, saved
command, object ABI or relevant shared representation used by those commands.

### Reuse and stopping result

The exact phase-1b native objects, saved commands and CDO results remain
reusable within the accepted native-per-batch object-admission scope. D10 does
not invalidate their five source inputs, dependency closure, header/layout
assumptions, target entry identities or provisional import/relocation
inventory. No fix-local ownership amendment or repeated compile/CDO is
indicated.

This conclusion is intentionally only a D10-delta audit. It does not establish
the content or compatibility of owner0's pending complete ordered `.2` replay.
Before D6 phase 2 relies on the final combined `.2` source result, that replay
must still provide its exact final tree and changed-path/header/dependency
intersection so any source beyond D10 can be checked against these five frozen
objects. No final tree or source count is inferred here.

The coherent accepted D5 head remains a separate phase-2 prerequisite. Final
producer/framework/module inspection, shared expected imports and relocations,
complete plan/capture, qualification, runtime and coverage evidence all remain
open. This read-only audit changed no source repository, isolated reqsk branch,
index, payload, catalog or lifecycle state.

## Phase 2 source-only assembly

### Authority and scope

The source-only continuation follows the accepted brief at design SHA-256
`95370491492109a48213796743bb5372d88344d33040f48ad78bb41e052f3e4a`.
It rebases the accepted request-socket source units onto accepted D5 source
head `2c34e4cee0985c90b157b3a339d1e543d4e327c9` and serializes releases
6.12.113.3 and 6.12.113.4 in the existing target page. It does not build or
inspect a final livepatch module, realize a producer, capture artifacts, run a
VM campaign, publish the branch or change live state.

### Complete release-2 intake boundary

The accepted complete release-2 replay starts at native Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, applies 38 payloads and records
result tree `d78006da7a352fefdb993ca722bd89697e4134a7`. It changes 31 paths with
469 insertions and 193 deletions. The sorted changed-path list has SHA-256
`6d5a472c495cd9e4526af9058e3c32f7b16572e17c7a3e410cff8a5dfd2c4a7c`.
The only changed header is `include/net/gso.h`; the one-entry header list has
SHA-256
`d53aa41c3b73c9203b20d826f91891854160db810f0b05b6bbe48164af60594b`.
The direct intersection with the frozen 865-path request-socket dependency
union is empty, with empty-artifact SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.

These are retained-replay path and dependency facts accepted from the D5
owner. They close the earlier pending full-release-2 dependency audit and
preserve the native-per-batch reuse boundary. They are not a content replay,
final module inspection or runtime compatibility claim. The replay tree's
object authority remains the owner's retained disposable repository and index;
the canonical promisor clone was not asked to fetch or recreate it.

### History transfer and equivalence

The isolated, unpublished request-socket branch was rebased from the old
source range onto D5 without changing any accepted request-socket source blob:

| Role | Commit | Tree |
| --- | --- | --- |
| Old base | `d0633e1923e1702f211023ea5149b8e1f18bd818` | `42ac205ce5c93dfe213b2dacf1724c90f5b7b2f0` |
| Old accepted source head | `b212ebb554ff7904c918c4e71ee5177f065c0111` | `ab1e3b793f674a2afe47046d982185f1376a7533` |
| New accepted D5 base | `2c34e4cee0985c90b157b3a339d1e543d4e327c9` | `e7cc9124e5a89432690a4bb281a9f90dca81a827` |
| Rebased D4b source | `540c2fee7d53395f7253a0edb108c0fd8dc4be87` | `21fc60431715cec0e3a5a975f457f88dad0d05f7` |
| Rebased D6 shared source | `37f7fc0633728bd3b013078cac0866de9a23f8e6` | `b9f58d953cc33fee5db2596027c8ea0f3c03e610` |
| Source-only page head | `63db98eaa34a8cbe6b65e618e382e63c8f73844d` | `691678f2e8ba81cf32ea78153cae4fb58b447230` |

`git range-diff` pairs both old commits exactly with their rebased successors.
The sorted 21-line `<path> <blob>` manifest is identical on both source ranges
and has SHA-256
`f8a2d106cb6ce3705a2894e703e394f88587cf644c7e8ac7651c204805bba723`.
The complete binary diff of each two-commit source range is byte-identical at
SHA-256
`bcf8f5ebb8da86362054d374eef0ea50e07f04f1847bc1a4db57fd97e1c64a55`.
The final source-only range adds only
`docs/os/livepatches/6.12.113.md`, for 22 changed paths in total. There are no
migrations or generated migrations in this history.

### Complete four-member catalog

The current catalog normalizes one contiguous set with releases 6.12.113.1,
6.12.113.2, 6.12.113.3 and 6.12.113.4. Payload revisions are all 1; each member
after release 1 names its immediate predecessor. Release 4 is the selected tip
and releases 2 through 4 use `development-short`; release 1 retains its
historical `release` evidence policy.

| Release | Fixes | Payloads | Oracles | Expected functions |
| --- | ---: | ---: | ---: | ---: |
| 6.12.113.1 | 1 | 1 | 1 | 3 |
| 6.12.113.2 | 34 | 38 | 34 | 61 |
| 6.12.113.3 | 2 | 2 | 2 | 5 |
| 6.12.113.4 | 1 | 1 | 1 | 2 |

The qualification plan reports 4 catalog and normalized releases, 4 planned
members, 38 active oracles, 76 coverage tuples, 8 required profile/platform
tuples, and 84 planned and matrix rows. Release 3 orders the CVE-2026-99270 f7
timer correction before the five-function downstream lifetime split of d691.
Release 4 applies only the two-function lookup split against the unchanged
native baseline. Its CVE-2026-99288 fix names both release-3 fixes as
prerequisites. No flat ownership, fix/oracle, source-function or lineage
collision was found.

The final clean-head evaluation produced the same planned derivation and output
paths as the pre-page source head:

| Release | Derivation | Output |
| --- | --- | --- |
| 6.12.113.1 | `/nix/store/v897k3kk4frl09qyllq3z1ldcix0v2n4-lp_612113_1_4e10860a4326-1.drv` | `/nix/store/mgwk91h5w92qpwmwlfs4a2aixqqqh351-lp_612113_1_4e10860a4326-1` |
| 6.12.113.2 | `/nix/store/2icf93igvkabd15lzxzg01m9h2swi3c2-lp_612113_2_3ae89ce3c476-1.drv` | `/nix/store/8dzaa6kpnzzgfd09zf3glf1qz4820l9g-lp_612113_2_3ae89ce3c476-1` |
| 6.12.113.3 | `/nix/store/4a15f04i0mxjma1rbw409c7c5709x9cd-lp_612113_3_730e93d99163-1.drv` | `/nix/store/2m64nl6qgaq8j2drfn0inh8jd5zl96q2-lp_612113_3_730e93d99163-1` |
| 6.12.113.4 | `/nix/store/zivk6dphf9msmcgxmp550lf7sv18nwkm-lp_612113_4_0ddbe9c2a474-1.drv` | `/nix/store/wwl7q537d0bfwh0f8h0pmbkl3b6y2iq1-lp_612113_4_0ddbe9c2a474-1` |

This was evaluation only. None of these derivations or outputs was realized.
The local path-flake plan truthfully reports `sourceRevision = "unversioned"`;
the exact Git head and tree are recorded above, and this evaluation is not a
capture receipt.

### Serialized target page

The final page has SHA-256
`6e2d21aac822ea45ef2554fe4e74ecb91d02aa5f2861ba2e6209c44173af0e28`.
Its binary diff from the rebased shared-source head has SHA-256
`a2d18af501cc1127c8af2c85a885d73984efa8a33dc856dc15679880c66da3ba`.
The required lead writing/fidelity pass was applied before commit.

The page preserves the qualified release-1 receipt and maximum qualified stack
depth of one. It marks releases 2 through 4 authored, unqualified and
unavailable. It records release 3 as the first CVE-2026-99270 correction plus
the lifetime preparation portion of the CVE-2026-99288 source fix, and release
4 as the first authored complete CVE-2026-99288 correction. Forward activation
requires full release-3 convergence before release 4; reversal requires release
4 reverse convergence and removal before release 3 is disabled or removed.
Release-2 rollback likewise removes descendants newest first. The page keeps
the native in-flight pivot limit, CVE-2026-99298 state precondition and
failover/fencing recovery contract.

### Source-only checks

- `git diff --check` passed before commit and the final worktree/index is clean.
- All 122 Nix files under `os/livepatches/batches/6.12.113` parse. Pinned
  `nixfmt` 1.5.0 accepts the six shared release-3/release-4 files.
- The current catalog and plan evaluation passed the counts and membership
  described above. It evaluated planned producer paths only.
- The target-page agreement check found 38 coverage rows, four release sections
  and anchors, exact f7/f195/564 and d691 source links, one preserved release-2
  source-derived header and two release-3/release-4 expected-object headers.
- MkDocs 1.6.1 built the complete documentation with `--strict`.
- The final commit used the declared Bundler environment with Overcommit 0.76.0,
  RuboCop 1.75.8, Ruby 3.4.12, pinned `nixfmt` 1.5.0 and declared Git 2.54.0.
  Commit-time Nixfmt, TextWidth, SingleLineSubject and TrailingPeriod hooks all
  passed. The final commit is
  `63db98eaa34a8cbe6b65e618e382e63c8f73844d`.

### Remaining boundary

This source-only head is a candidate for the explicitly sequenced main-branch
transfer and history reconciliation. It is not the final source head until that
transfer and the complete-current-head quick checks are accepted. Final
producer/framework/module inspection, emitted import and relocation closure,
capture, static aggregate checks, whole-branch review, ordinary target-kernel
CI and the AMD and Intel/KVM campaigns remain open. No artifact, coverage,
runtime readiness, publication or rollout claim follows from this source
packet.

## Main feature-branch source transfer

The exclusive internal transfer window started with the main vpsAdminOS
feature branch `2026-11-18-livepatch-backport-process` clean at
`2c34e4cee0985c90b157b3a339d1e543d4e327c9`. The isolated request-socket
branch was clean at accepted source-only head
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`, and the old main head was an
ancestor of that accepted head.

Pinned Git 2.54.0 fast-forwarded only the session feature branch to
`63db98eaa34a8cbe6b65e618e382e63c8f73844d`. No merge commit, rebase, force,
default-branch move or repository claim was used. Git emitted a non-fatal
Overcommit notice that the main worktree had no recorded configuration
signature; the fast-forward returned success and made no additional content or
index change.

After transfer, the main feature worktree has tree
`691678f2e8ba81cf32ea78153cae4fb58b447230`, the exact 22-path accepted range,
and target-page SHA-256
`6e2d21aac822ea45ef2554fe4e74ecb91d02aa5f2861ba2e6209c44173af0e28`.
Its index and worktree are clean. This was an internal source transfer only;
the branch remains unpublished and no aggregate, producer, capture, VM,
default integration or lifecycle action followed. Artifact work remains
parked pending the complete clean final head, history reconciliation and
current-head quick-check release.

## Phase 2 release-3 producer closure stop

### Current authority and preflight

This bounded producer run used the clean canonical vpsAdminOS feature head
`744f7da3d4edc073547b6e17bf60c1838d1150d2`, tree
`2a5244c2a43d833be58565a028e9634b05ffe499`, and `flake.lock` SHA-256
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`.
The frozen D18 topology manifest has SHA-256
`28654e933c9b4ef1baab8403cd1b204966c5a931861491b5dfe4224b08ace178`;
its source/input binding has SHA-256
`e71a3531e7c6e48b015eba1a134f5213d90053300fd10485c3a4f9c4d79e7226`.
An identical clean-head evaluation rematerialized the missing derivation path
without changing any input:

- derivation:
  `/nix/store/2qmq5wvn7mibbqq99dy0d1vcrpfc8iq1-lp_612113_3_3bab3072d3a5-1.drv`,
  file SHA-256
  `8e082882f003b49ec68b45f53ea20f44ab147e4b0084371c37039129ead5fb71`;
- expected output:
  `/nix/store/grnawbbdykyvm3jwz6qgj9lqzjb1i5ra-lp_612113_3_3bab3072d3a5-1`;
- input digest:
  `3bab3072d3a543f195125eeeb7086310f211ab98b1d4349b2ddf9b92d288a711`;
- producer digest:
  `66a0138d02442cb01079151ee2185a217bdb8d71883b02b017f32048fe6f11bc`;
- module name: `lp_612113_3_3bab3072d3a5`;
- kpatch revision: `bea635fbbeb11c5f0f5c0d4ffce34c2e9d2e8a6a`.

The dry graph contained only the release-3 producer, its manifest, generated
header and expected-inspection JSON, plus already declared toolchain inputs.
Its JSON and log SHA-256 values are
`93b310c3b851df039d0d2d0279d32214b2624f94cad1252de8e1aeb2588093bc`
and
`513d11e541697b2babe78b5e5dae57e840e21b6394d165f481047c4d78538349`.
No other producer or separate kernel derivation was scheduled.

The two materialized payloads are byte-identical to current source at SHA-256
`028d60170accbdf90ed8993867c2be1fdb20f14743c9a1a7ebf788a951fc776c`
and
`b829196ff92cada7f96de553bdad70c1688b465ec981154f4af5e2a0487f5c61`.
The exact native inputs are:

| Input | SHA-256 or NAR hash |
| --- | --- |
| native source tarball for `1dfea587406b7dd79973831d1677fb2418e5e9aa` | `22fc81a2c9999295b100ae01cf4b10f9107051067037e1ad071c23058d6501d4` |
| native `vmlinux` | `8dbf74298340f1d1ddbc3665140ea599485af2cb7410e956faf8c04a28f4d864` |
| native `Module.symvers` | `fb84a27c73e16a5b4ecd1e3d74031186ee70c8c80bdd72261d535e16fb12c9d6` |
| packaged config | `8336f06b719283fed6024b571db196235813ae105eb406b9d70f3ede1729867a` |
| kpatch-build store path | `sha256-lyNb3sreR3B0EQEG8eYwxiRA3aMztEkoIdefJsvGlp4=` |
| GCC 15.3.0 wrapper store path | `sha256-jAAoaGco2+zW9K6cyGflwc9liH+NVKvkssoSE6nm7GI=` |

The manifest SHA-256 is
`beb0172f492ebbf07a8aa773a2833d3b78bc1a9c942929d019da3a97c5641b26`.
It binds release 3 to accepted predecessor
`lp_612113_2_e41012242cd9`, input digest
`e41012242cd9597421dc1328730438c5438fa2acb36e0b49989ca7be9699bf21`,
with ordinal 3, additive `--non-replace`, state ID
`0x48573a1786d6fe85` version 1 and rollback release 6.12.113.2. The native
per-batch baseline is preserved: this producer applies only the f7 timer and
f195 lifetime payloads to native `1dfea587`; it does not use release 2 or a
release-3-patched tree as its compilation baseline.

### Terminal result and exact discrepancy

A single Luna/low watcher observed one
`nix build -L --keep-failed` operation for the exact derivation output. The
operation reached terminal exit 1 after 1,597 seconds. The outer log SHA-256 is
`85cf4d2aafd2f487f37bf3a81377f217c4b78762a72b2ff714a60157861c3cb5`;
the retained kpatch build log SHA-256 is
`e00c92105396bade420b28d70ac9494f9393041f5c024c798607c5575f263049`.
No producer process or watcher operation remained afterward.

The producer completed both original and patched configured-source builds and
linked diagnostic module `lp_612113_3_3bab3072d3a5.ko`. The strict structured
inspection then rejected the provisional empty import and relocation
expectations. `closure.json` has SHA-256
`ab8f733e2b0b9f183fb1393ed47ef6d7e782a84d99d2e509b515c848db3d84bc`
and contains exactly two mismatched fields:

- 13 actual KLP imports:
  `__SCK__cond_resched,0`, `__inet_csk_reqsk_queue_drop,1`,
  `inet_child_forget,1`, `inet_ehash_insert,0`, `inet_reqsk_clone,1`,
  `tcp_ecn_create_request,1`, `tcp_openreq_init_rwin,0`,
  `tcp_peer_is_proven,0`, `tcp_syn_flood_action,1`,
  `tcp_timeout_init.constprop.0,1`, `tcp_try_fastopen,0`,
  `uts_proc_notify,0` and `uts_sem,0`, all in `vmlinux`;
- two actual relocation sections:
  `.klp.rela.vmlinux..text` and
  `.klp.rela.vmlinux..static_call_sites`.

The `.text` KLP relocation section contains 26 records and the static-call
section contains one. The 21 payload records and 11 payload imports are exactly
the candidates established by the phase-1b object admission. The six remaining
text records and two imports are the uname-level framework's `uts_sem` and
`uts_proc_notify` references. The static-call record targets
`__SCK__cond_resched`. Thus the final link introduces no unexplained import,
relocation target or section beyond the previously admitted payload closure
and the accepted common framework.

Every KLP import resolves to exactly one symbol in the native `vmlinux` with
the recorded binding: the six local function imports use sympos 1 and the
seven global function/object imports use sympos 0. The complete native binding
inventory has SHA-256
`d1f94997f8855bceabf2014f336dd36a409c26fb2ef25c83146a982bd3978867`.
The linked module carries 50 modversion CRCs; all 50 match the exact native
`Module.symvers`. The sorted CRC inventory has SHA-256
`947472fa13e09ba92905f7d43719fc73525c08c90414e781f87bd87efc78460b`.

### Matching closure and retained diagnostic

All structured fields other than imports and relocation-section names match
their expectations. The diagnostic module is 2,566,896 bytes with SHA-256
`17cac5e8ea57c54129e77ffc6bd37cf7ae71ef23daaa926f2ff7cb261e5e0f31`.
It is unstripped, unsigned, reports `livepatch=Y`, has module name
`lp_612113_3_3bab3072d3a5`, and has vermagic
`6.12.113 SMP preempt mod_unload modversions`.

The final redirect inventory is exactly:

| Function | Object | Sympos |
| --- | --- | ---: |
| `inet_csk_complete_hashdance` | `vmlinux` | 0 |
| `inet_csk_listen_stop` | `vmlinux` | 0 |
| `reqsk_timer_handler` | `vmlinux` | 1 |
| `tcp_conn_request` | `vmlinux` | 0 |
| `tcp_get_cookie_sock` | `vmlinux` | 0 |

This supersedes the historical phase-1b all-sympos-0 statement. The current
common kpatch input correctly selects the local native
`reqsk_timer_handler` at sympos 1; the other four redirects remain global at
sympos 0. The native redirect binding inventory SHA-256 is
`b1c4defb3d5804fa4e9585868952fe4e612ebf5f990fac11f64f79f5c2c6f32b`.

The changed-object list is exactly `kernel/bpf/core.o`,
`net/ipv4/inet_connection_sock.o`, `net/ipv4/syncookies.o` and
`net/ipv4/tcp_input.o`. The three request-socket output CDOs define only the
five expected redirects and their 16-byte entry prefixes. Their only defined
source-data objects are the already admitted `tcp_input.o` dynamic-debug and
`__func__` objects. The framework carrier defines the three ordinal-3
callbacks, the publish helper and its compiler cold split, and the ordinal-3
state object. The linked scaffolding helper set is the same common kpatch
module scaffolding present in accepted release 2. No additional redirect,
payload helper clone, callback, state, shadow import, forbidden skipped object
or replacement function was emitted. The output defined-symbol inventory has
SHA-256
`d0d836591c534426da38c8fec64580bda50faa0264c555175c007c1aeac59a4d`;
the allocated non-text section inventory has SHA-256
`74a689b7c8329c6b9a7b96d8692c774368bf2a71ba676521ec3a47c868abc30b`.

The exact module, original/patched/output objects, link intermediates,
inspection, closure, logs, manifest, generated header, CRCs and native binding
inventories are retained under
`.d6-release3-artifact.744f7da3.cxH9Hj/retained/`. They are disposable,
ignored diagnostic evidence, not a release output. The SHA-256 manifest for
the 35 retained content files is
`71feb98e78252bd74aff9477c1c467a17984d8a1f06dee53bc1f28ed53abef60`.
The expected Nix output was not installed and no result link exists.

This is a deliberate strict-closure stop, not a source, compiler, payload or
producer failure. No retry, expectation change, source edit or descriptor
amendment was made. Redirect ownership is unchanged, so no fix-local handoff is
indicated. A subsequent explicitly released closure correction must decide and
record the observed 13 imports and two relocation sections before rebuilding.
Release 4 remains unbuilt. Final successful module inspection, capture,
qualification, runtime, coverage and publication gates remain open.

## Release-3 closure correction and source history (2026-11-21)

The rejected diagnostic above is the authority for the bounded expectation
correction. Its `inspection.json` has SHA-256
`fa77a1d29dfacc46f4bbddb8952c53425708455e0c5ab522dccd2d0994eb83e3`;
the rejected empty-expectation `closure.json` has SHA-256
`ab8f733e2b0b9f183fb1393ed47ef6d7e782a84d99d2e509b515c848db3d84bc`.
Release 3 now declares the diagnostic's sorted 13 KLP imports and the
`.klp.rela.vmlinux..static_call_sites` and `.klp.rela.vmlinux..text`
relocation sections. Its five redirect tuples, native-per-batch baseline,
payloads, framework, callbacks, state, module identity and release lineage are
unchanged. Release 4's two global redirect expectations and empty import and
relocation expectations are also unchanged.

The retained module was inspected again with the same inspector, changed
object list, release framework, generated header, carrier and forbidden-object
set, substituting only the completed release-3 expectation arrays. The result
has `matches = true`; the corrected closure SHA-256 is
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
This consistency check does not promote the historical module: its source
revision, generated identities and module name predate this correction, and it
remains rejected diagnostic evidence. A fresh producer must reproduce the
completed inventory and pass inspection before release 3 has an accepted
artifact.

### Logical history fold

The pre-correction feature head
`744f7da3d4edc073547b6e17bf60c1838d1150d2` (tree
`2a5244c2a43d833be58565a028e9634b05ffe499`) is retained at
`backup/2026-11-21-livepatch-backport-process-pre-d6-closure`. The exact
candidate-fixup tree is retained at
`backup/2026-11-21-livepatch-backport-process-d6-candidate-fixups`. The
correction was folded into the request-socket assembly owner, rewriting
`c595e3f` to `c4836f9a1cabca9bb7a710e8211412c22c9a815f`; its independent producer
descendant was replayed as
`7739475cf1d266175aef4aa71d3cd169db8144e9`. The old and new producer commits
have the identical patch ID
`bd4606ad1f86080a789a8e14b4e0a8d6a60618d4`. Published base
`f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c` and fixed target base
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf` were not changed or rebased.

The reconstructed head tree is
`4bcc692053aea2a54b01cc99085dc8459b878c13`, exactly equal to the reviewed
two-path candidate tree. Relative to `744f7da3`, only these paths change:

- `os/livepatches/batches/6.12.113/3/default.nix`, SHA-256
  `b61a4dc1d733c75d97134b33dcad87d3a5365f527cb0442b5f85b78742896913`;
- `docs/os/livepatches/6.12.113.md`, SHA-256
  `1d6e580c2659f41e1d8d5c62cad038f711bd95e16aefa0267c4d7e174349cdd6`.

The base-to-head range diff, final series and old-to-new source delta have
SHA-256 `d49c3fe27bb92b94f8d7c0ebdea1a62599c953194fbd9593e05ec36efc4907f6`,
`88d7e908b1705f5be40a4174b52a93c76ac19273f7776bc1bcb89e4a78305123`
and `24fb4dc42f5a51f2764fd0cebf7d56594caccd38dde871019ec599b2e2fc1714`
respectively. There is no fixup, squash or WIP boundary in the final series.

### No-realization topology result

Canonical evaluation at source revision
`7739475cf1d266175aef4aa71d3cd169db8144e9` preserves one contiguous
four-member set, 38 active oracles, 76 coverage tuples and 84 matrix rows. The
plan is otherwise identical after removing `sourceRevision`, and the matrix is
byte-identical. The selected tip remains `development-short` with 300-second
development and 1,800-second release dwell values.

| Release | Producer derivation | Output | Direct inputs |
| --- | --- | --- | --- |
| 6.12.113.1 | `/nix/store/q8vwflswg6znhnzap5s971h07dy6k2b6-lp_612113_1_c7a5b8bcc826-1.drv` | `/nix/store/z8zb1whj8cv7kvxs4vvg2mwl7q6jhmds-lp_612113_1_c7a5b8bcc826-1` | 39, SHA-256 `8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438` |
| 6.12.113.2 | `/nix/store/0rac61yr3i29c7walla99jm4kiwdfxs1-lp_612113_2_e41012242cd9-1.drv` | `/nix/store/h7xmysc1mr0rpcwy6cd3asjhzsap9k81-lp_612113_2_e41012242cd9-1` | 76, SHA-256 `0aa9a7ab255a0c4829f34ac2c8ced7a0a8c9adfeb2067cadf6a504028c8f6423` |
| 6.12.113.3 | `/nix/store/xlhjmgpnvg32sa89vqkavgmbrd4a512y-lp_612113_3_4186dda8b964-1.drv` | `/nix/store/zac31g0ps1i54ky9gz137gwwjvc3k1j4-lp_612113_3_4186dda8b964-1` | 40, SHA-256 `74c802145002472e4f077f28bbb217a1da9d30b9733e651ad5bd9e89bc4e226c` |
| 6.12.113.4 | `/nix/store/faqhchsk4da1msj44zksg2s574hp5c4a-lp_612113_4_1bbc159ae7d3-1.drv` | `/nix/store/py8qc4qzb7si45w93mrg3gkqhvmk8zk9-lp_612113_4_1bbc159ae7d3-1` | 39, SHA-256 `9a0309828d1a45002a00e6f71fa2b646226c1a2e586fac1e1073e261afc568ec` |

Releases 1 and 2 retain their exact derivations, outputs and complete direct
input sets. Release 3 changes from
`/nix/store/2qmq5wvn7mibbqq99dy0d1vcrpfc8iq1-lp_612113_3_3bab3072d3a5-1.drv`
to
`/nix/store/xlhjmgpnvg32sa89vqkavgmbrd4a512y-lp_612113_3_4186dda8b964-1.drv`;
only its generated manifest, build header and expected-inspection inputs change.
Release 4 changes from
`/nix/store/ncb7f482jmvvzqgqy27xdi71zxikjb0w-lp_612113_4_68df448d6803-1.drv`
to
`/nix/store/faqhchsk4da1msj44zksg2s574hp5c4a-lp_612113_4_1bbc159ae7d3-1.drv`;
only its predecessor-derived manifest, build header and expected-inspection
inputs change. Native target, configuration, GCC, lock, payloads, source order,
module framework and per-batch source baselines are unchanged. No producer was
realized by this evaluation.

### Bounded checks

- The normalized release-3 expectations are exactly 5 functions, 13 imports
  and 2 relocation sections and equal both the fix-descriptor function union
  and retained inspection inventory. Removing source-location strings and the
  two corrected arrays makes the old and new catalogs identical.
- The original two-field refusal remains in retained evidence; the corrected
  retained-module consistency inspection passes without weakening the
  inspector.
- Nix parsing, pinned Nixfmt, exact two-path and whitespace checks passed.
- Strict MkDocs passed; its log SHA-256 is
  `46a66deb9e3ee86011eb08a10499b5391dcdb558fdb76128982c8e537c7febab`.
- Declared Overcommit 0.76.0 with RuboCop 1.75.8 passed Nixfmt and RuboCop. Its
  log SHA-256 is
  `8fc650896feb3e7f9d18860109201da9584262c8df68989b1f454d77615fcd17`.

After fresh clean-worktree and empty-index checks, the canonical feature ref
was moved from `744f7da3d4edc073547b6e17bf60c1838d1150d2` to
`7739475cf1d266175aef4aa71d3cd169db8144e9` and the canonical worktree was
reattached at tree `4bcc692053aea2a54b01cc99085dc8459b878c13`. Its index and worktree are
clean. The first detach stopped at the post-checkout signature guard before the
ref update; the branch therefore still pointed to the old head. The unchanged
configuration was signed with the declared Overcommit 0.76.0 environment, the
old branch was reattached, and the complete transfer then passed its hooks.
No hook was bypassed and no source file changed during this reconciliation.

This closes only the source expectation and history correction. The next
fresh release-3 producer, accepted module inspection, capture and runtime
qualification remain separate gates. Release 4 remains unbuilt.

## Review fix: release-2 result ownership (2026-11-21)

Mandatory review finding `4c9682e1-f2aa-4aa7-9b1b-613a0fbec655` accepted the
final source tree and the release-3 5-function, 13-import and 2-relocation
expectations, but required the release-2 artifact-result prose to follow its
producer commit. This repair changes history only. The pre-fix feature head
`7739475cf1d266175aef4aa71d3cd169db8144e9` is retained at
`backup/2026-11-21-livepatch-backport-process-pre-review-fix`.

The corrected source series has these final boundaries:

- request-socket owner
  `c7752e60f6b72360261d49a01c2da67ee476a139`, directly above unchanged source
  assembly parent `f2d771a21ee66e8faab5ad0d177783a6b9ca21a5`; it retains the prior
  release-2 inspection-pending prose and owns the release-3 completed
  expectations and rejected-diagnostic wording;
- independent producer correction
  `ca769fd3a350ef4eabfc3eef3cb5f88ec75a61b8`, whose patch ID remains
  `bd4606ad1f86080a789a8e14b4e0a8d6a60618d4`;
- focused documentation result
  `cc3fcd3538025f027662325311bf579dffcd65bf`, titled
  `docs: record release-2 artifact inspection`, directly above the producer.
  It changes only `docs/os/livepatches/6.12.113.md`, in the seven reviewed
  release-2 status hunks (25 additions and 25 deletions).

The new feature head's tree is still exactly
`4bcc692053aea2a54b01cc99085dc8459b878c13`, equal to the accepted old head.
Published `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`, fixed base
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf` and the first nine source-series
objects through `f2d771a` are unchanged. The first-nine inventory, old/new
range diff and final series have SHA-256
`e0b19896ec09302cef019ef737b3bee6827ccdc6623e0bc2cc21a4f27389d69f`,
`10f9256d07b49c47bf93885f13455aaac54d894cddf447e6881e121b97a8a9a3`
and `57b62df18f0cffa4f11785412b76e38fa19263bddfe1ba9dc6b52d52add12501`.
There is no fixup, squash or WIP commit.

No-realization evaluation at source revision
`cc3fcd3538025f027662325311bf579dffcd65bf` reproduces all four producer
derivations, outputs and complete direct-input sets from `7739475` exactly.
The direct-input counts and SHA-256 values remain 39 /
`8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438`, 76 /
`0aa9a7ab255a0c4829f34ac2c8ced7a0a8c9adfeb2067cadf6a504028c8f6423`, 40 /
`74c802145002472e4f077f28bbb217a1da9d30b9733e651ad5bd9e89bc4e226c` and 39 /
`9a0309828d1a45002a00e6f71fa2b646226c1a2e586fac1e1073e261afc568ec`
for releases 1 through 4. Plan semantics differ only in `sourceRevision`;
catalog and matrix semantics are identical. Their SHA-256 values remain
`4a5283cb8431d8e885bc29cf3cadc5724e29fef58097a9e3852ed3bd9c7ca264`
and `c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`.

Per-commit ownership assertions, final-tree equality, producer patch identity,
first-nine preservation, message-width and whitespace checks passed. Strict
MkDocs passed with log SHA-256
`dfc588c16f8a9abb61ff2219637b6056bc6d05a901a00a13d39662c8243f81ff`.
Declared Overcommit 0.76.0 and RuboCop 1.75.8 passed with log SHA-256
`8fc650896feb3e7f9d18860109201da9584262c8df68989b1f454d77615fcd17`.
The canonical feature worktree and index are clean at the new head. No producer,
kernel, kpatch, capture, prebuild, VM or CI operation was run; the accepted
release-2 artifact and rejected release-3 diagnostic receipts remain attached
to their original evidence heads.

## Fresh release-3 producer and structured inspection (2026-11-21)

The one released producer operation used clean source head
`cc3fcd3538025f027662325311bf579dffcd65bf`, tree
`4bcc692053aea2a54b01cc99085dc8459b878c13`. Its frozen topology plan has
SHA-256
`753b8e53158ebafa7db8ec7b40079ee02c928aeed0343ab3df3d0a2a39dce79b`.
The 40-entry release-3 direct-input ledger has SHA-256
`74c802145002472e4f077f28bbb217a1da9d30b9733e651ad5bd9e89bc4e226c`.
The admitted derivation and exact output are:

- `/nix/store/xlhjmgpnvg32sa89vqkavgmbrd4a512y-lp_612113_3_4186dda8b964-1.drv`;
- `/nix/store/zac31g0ps1i54ky9gz137gwwjvc3k1j4-lp_612113_3_4186dda8b964-1`.

The derivation JSON has SHA-256
`3bc2d37b8b1bb1ae80a6c2883864be935d7799ceb560c9757a15395460e5959b`.
The dry graph completed with six derivations: this producer, its generated
manifest, build header and expected-inspection inputs, the inspection Python
environment and `builder.pl`. It contained no other livepatch producer or
separate native/configured-kernel package. The dry JSON and log have SHA-256
`dfc7e736322a4a488c829ca79139f8494db4ebe67393db24993747d554711d8a`
and `0c1e3a9c74b28927c504bc935b790419fc6416c909edeb8072b4e1b0d49a86ba`.

One fresh Luna/low watcher owned the single `nix build -L --keep-failed`
operation. Exec session `64283` and all of its polls are terminal. The build
passed with exit status 0 in 1,619 seconds; no operation-owned process remains.
The receipt is
`.d6-release3-artifact.cc3fcd3.1GifyX/`, its `result` link resolves to the
exact output above, and its build log has SHA-256
`d9439ab1358b2aed085b85a06713c59f38cbae5dfd374c56dd1739d1d813e047`.
The log records `SUCCESS` and completed check, install and fixup phases. Ten
`patchelf: wrong ELF type` diagnostics came from Nix fixup while it attempted
RPATH/reference handling on the relocatable module and retained diff objects;
they were nonfatal and preceded the successful terminal result.

### Exact output and closure

The installed module is
`lp_612113_3_4186dda8b964.ko`, SHA-256
`fbdbbb41405a7e4d5e11df5f529ab61fa4198980a68580e70e456bb6b196b8e1`.
It is an unstripped, unsigned ELF64 livepatch module with module name
`lp_612113_3_4186dda8b964` and vermagic
`6.12.113 SMP preempt mod_unload modversions`. The inspection, expected
inspection, closure and manifest SHA-256 values are respectively
`3e9929409a573e249912482e8197d4b9f46497c24ac0ea17bde038fcd8a31e81`,
`5c05ad58c16870267ca616e333df03cefc31399a8334d85c000d1e3e81acb2b3`,
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
and `6f9b00f8ba600c72168e7ee0d4b59e6b5caa89c71f403ad09ca0797e0fe8c44a`.
Closure comparison reports `matches = true` with no mismatches.

The current artifact contains exactly the declared five redirects:

- `inet_csk_complete_hashdance`, `inet_csk_listen_stop`,
  `tcp_conn_request` and `tcp_get_cookie_sock`, all GLOBAL at symbol position
  0;
- local `reqsk_timer_handler` at symbol position 1.

It contains exactly the declared 13 KLP imports and the two declared
relocation sections, `.klp.rela.vmlinux..text` and
`.klp.rela.vmlinux..static_call_sites`. Independent resolution against the
manifest's exact native `vmlinux` finds six LOCAL and seven GLOBAL KLP import
bindings. The KLP symbol and binding inventories have SHA-256
`f12a976ef076e82ac0b673834e5e3a210e68858e34f401bb930345c20a257a3d`
and `d1f94997f8855bceabf2014f336dd36a409c26fb2ef25c83146a982bd3978867`.
These KLP imports are separate from the 50 ordinary modversion symbols, all of
whose CRCs match the exact target `Module.symvers`; the CRC inventory and audit
have SHA-256
`947472fa13e09ba92905f7d43719fc73525c08c90414e781f87bd87efc78460b`
and `e9526e27d614ce0b23448483c749a8848ffc116fd78ba0af2f359f43b3a9e696`.

Relocation attribution is 20 payload text records plus one payload static-call
record, and six framework text records: 26 text records plus one static-call
record in total. The record-only and attribution inventories have SHA-256
`684e19c539ea50c8a443829b075cab5f860c4b03a41c9f0b7d86883b61b88a4e`
and `326aba2e7bf8fc72b3278de56fb3d3b801ff2f513e9c684c81f92f5a36109166`.
This preserves the corrected 20-plus-1 payload count, rather than the earlier
wording slip that described 21 payload text records.

The three p3 callbacks, state ID `0x48573a1786d6fe85` version 1, zero sentinel,
`kernel/bpf/core.o` carrier, `-ESTALE` guard and `--non-replace` invocation all
match the manifest. The framework has no replacement functions. There are no
shadow imports or skipped changed objects. The module-defined FUNC/OBJECT
closure and allocated non-executable section shape exactly match the rejected
diagnostic; their current inventories have SHA-256
`aec9e55b3d00197c37f87f3c5bbd6a5bb2751d64f20c18c5972d95016cd7b16d`
and `14670e4b518b0535fb68d81eaaf530b00ef61e8a2a0cad87f7510520d568ebe3`.
No additional payload helper, clone or data definition appeared.

The four raw diff-object hashes differ from the earlier diagnostic because the
Nix output-derived GCC `-frandom-seed` changed from `grnawbbdyk` to
`zac31g0ps1`. For every object this is the only string delta. After removing
debug, comment and build-ID sections, all four old/current pairs are
byte-identical. The normalized comparison has SHA-256
`86a0783c80a9bfc38e182c273851196cdc0d8371864db952d3842b13f48dc7b9`.
The exact redirect, KLP import, relocation, defined-symbol and allocated-section
inventories are also unchanged from the diagnostic.

### Input, lineage and remaining gates

The exact payload SHA-256 values are
`028d60170accbdf90ed8993867c2be1fdb20f14743c9a1a7ebf788a951fc776c`
for the f7 timer payload and
`b829196ff92cada7f96de553bdad70c1688b465ec981154f4af5e2a0487f5c61`
for the lifetime payload. Source files, materialized payload inputs and manifest
entries agree byte-for-byte. The materialized input inventory has SHA-256
`954e859c2d144d227aacc929488211b76319b6f6e8acc57b235cdcca5a09528c`.

The manifest records additive release `6.12.113.3`, ordinal 3, payload revision
1, input digest
`4186dda8b96495f10b0abb8431ca59179d9332f8125f1ac7a2b3a2346e3bc440`
and producer digest
`f7fcd7d2c2287e55433cd1a9b4b110927f69061bcfd906f4c370bf0773fe4425`.
Its predecessor is the already accepted release-2 module
`lp_612113_2_e41012242cd9`; release 2 was not rebuilt. The producer used the
native target source `1dfea587406b7dd79973831d1677fb2418e5e9aa`, the configured
6.12.113 development kernel, its `Module.symvers` and `vmlinux`, and GCC 15.3.
This preserves the native-per-batch baseline; it does not build release 3 on
top of release-2 source.

This result supersedes the first release-3 diagnostic only for the current
source-bound producer and structured artifact inspection. The rejected module,
phase1b objects and their receipts remain historical evidence at their own
heads. This operation supplies no capture, transition, runtime, oracle, VM or
rollout evidence. Release 4 remains unbuilt, and qualification and all runtime
gates remain open.

## First release-4 producer diagnostic (2026-11-21)

Release 3's accepted artifact and all earlier diagnostic receipts were left
unchanged. The separately released first release-4 producer used clean source
head `cc3fcd3538025f027662325311bf579dffcd65bf`, tree
`4bcc692053aea2a54b01cc99085dc8459b878c13`, and the same frozen topology plan,
SHA-256
`753b8e53158ebafa7db8ec7b40079ee02c928aeed0343ab3df3d0a2a39dce79b`.

The release-4 derivation had been garbage-collected. Clean-head evaluation
rematerialized the exact planned identities:

- `/nix/store/faqhchsk4da1msj44zksg2s574hp5c4a-lp_612113_4_1bbc159ae7d3-1.drv`;
- `/nix/store/py8qc4qzb7si45w93mrg3gkqhvmk8zk9-lp_612113_4_1bbc159ae7d3-1`.

The derivation and its JSON representation have SHA-256
`6fdbc0f0e9f9c080c56e0c4798f8271430771f373074d968dbaca47ddc7cc182`
and `0385400ee5a67cfa85c08dbf01efebdb23c32e8f662d8f5e02524120014b63b4`.
The rematerialized 39-entry direct-input ledger is byte-identical to the
frozen ledger and has SHA-256
`9a0309828d1a45002a00e6f71fa2b646226c1a2e586fac1e1073e261afc568ec`.

The dry graph contained exactly four derivations: the release-4 producer and
its manifest, generated header and expected-inspection inputs. It contained no
other livepatch producer or separate native/configured-kernel package. The dry
JSON and log have SHA-256
`59a8cae905079a614afab1cc51cf201577e85ea1ec3ca38b26586425748f008a`
and `c87659d7b186707c371dfc4f4a833707e227e09369867ac86533163f0aac830c`.

### Terminal result and retained output

One fresh Luna/low watcher owned the one authorized
`nix build -L --keep-failed` operation. Exec session `37051` and every watcher
poll are terminal; no operation-owned process remains. The producer exited 1
after 1,579 seconds, at the strict structured-inspection check after the link
completed. No result link was created and no retry was run. The outer log has
SHA-256
`13ca039f2a0c3b1e9ef6959f503a08cdf998f8794c2c28e0e82399534063f2f3`.
The internal kpatch log has SHA-256
`1c588bfdff51c1384860790a3885a9a1baae1e6b76b437e70f34b0bf30aa4f5f`.

The owning receipt is `.d6-release4-artifact.cc3fcd3.yyEiAQ/`. It preserves
the linked module, structured inspection and closure, materialized inputs,
original, patched and diff objects for the payload and framework carrier, and
the intermediate and final link objects. The retained-file and retained-hash
inventories have SHA-256
`9056caec4c07dca551c24220108fafe07f5f0364ec6d90bccd0558f571e919c1`
and `909b85fbae0accca8e2b09366b22f2442314843d32ad0ce60acc55097c139dc6`.
The 53-entry complete receipt hash manifest has SHA-256
`eccc9c0b83fd7a5e01d3c90f29838882a46e3cfa051c96c14033b6d90676f9e5`.

The 1,683,024-byte diagnostic module
`lp_612113_4_1bbc159ae7d3.ko` has SHA-256
`312ee0ac6eaeab2dad37c267b5cadc333b11953d40af49a67d73ac95792a59ee`.
It is an unstripped, unsigned ELF64 livepatch module with the exact module name
and vermagic `6.12.113 SMP preempt mod_unload modversions`. The inspection,
closure, manifest and expected-inspection SHA-256 values are respectively
`c6f86714065715b0cb16a281189057b8dbdafe89a83e17ad466f0a346bb7b41c`,
`74a08d9430a42f83443662f9b87c5cf76e1c547d9ac68f9dff9ed4e005480cab`,
`ef60699d821b01ef11651de86f426881820ade3faee18b71e39fa5e7b8418690`
and `209a74de7fca6c9f4099f6bff0749c3bd991ac80c71f455fb30e0cc786ec1bb0`.

### Exact discrepancy and complete linked closure

The expected and actual redirect arrays match exactly:

- `__inet_lookup_established`, GLOBAL target at symbol position 0;
- `__inet6_lookup_established`, GLOBAL target at symbol position 0.

The inspection has no skipped changed object or shadow import. Module name,
vermagic, signature requirement, p4 pre-patch, post-patch and post-unpatch
callbacks, state ID `0x48573a1786d6fe85` version 1, zero sentinel,
`kernel/bpf/core.o` carrier, `-ESTALE` guard and `--non-replace` invocation all
match. The closure rejected exactly two fields:

- expected no KLP imports; actual imports are
  `.klp.sym.vmlinux.uts_proc_notify,0` and
  `.klp.sym.vmlinux.uts_sem,0`;
- expected no KLP relocation section; actual is
  `.klp.rela.vmlinux..text`.

The relocation section contains six records: five references to `uts_sem` and
one to `uts_proc_notify`. Both payload diff objects have empty
`.kpatch.relocations` and `.kpatch.symbols` contents, so all six records and
both KLP imports come from the actual p4 publication framework. They are the
same framework kind observed in the accepted release-3 link, but this result is
recorded from the release-4 module itself. The KLP symbol and relocation
inventories have SHA-256
`be340cd8d869a4f52f78f0d08368c141cb2110dfb7d72f91cd9f9fcd8f0ddc11`
and `a3660eb8f23faf04b9316bd834a0dd279295090f3548ced5abcef6df5d94c476`.

Independent native resolution finds `uts_proc_notify` as one GLOBAL function
at symbol position 0 and `uts_sem` as one GLOBAL object at symbol position 0.
The binding inventory has SHA-256
`da1b4865b3f3a7613d479ccc237ace182a59ac27ba69b00d86cc9462daa2f5f9`.
The two redirects each resolve to one GLOBAL native function at symbol position
0; that binding inventory has SHA-256
`1f824523817f158064391a7a352c9fd50033ba67549f3a006ed184caac189e54`.
These two KLP imports are distinct from the module's 22 ordinary modversion
symbols. All 22 CRCs match the exact target `Module.symvers`; the CRC inventory
and audit have SHA-256
`8ee46eaaaa30f0ed13fc6ad7b1f400cbf479978c41dd1a3c00ab64a5f8ad9a36`
and `4c3950de93a76140b67e537ed878811a742735a00deef63ff66c7c834ef92303`.

Each payload diff object defines only its selected redirect and 16-byte entry
prefix. Neither defines an OBJECT, helper or compiler clone. The framework
diff object defines the p4 publisher, its cold path, three callbacks, state
object and the carrier's existing trace-system string. The final module also
contains the ordinary kpatch scaffold. No other payload helper, clone or data
definition appears. The diff-object and final module FUNC/OBJECT inventories
have SHA-256
`5706450655c87708a1cfd904d7119ee86b8072683adca002e24db0ffceed1da2`
and `8716011ea3913847b68d6240f84d6efe9e98057c886c95b36ee2c0a1b23094f7`.
The module's allocated non-executable section inventory has SHA-256
`c99626affb4cac9678e5a143956948cfc58bc707be6b38e3bc8bfb025036e85d`.

The accepted release-3 artifact has five redirects and this diagnostic
release-4 module has two; their exact tuple intersection is empty. The empty
overlap inventory has SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
This is source and artifact separation evidence only, not a runtime convergence
or reversal result.

### Input, lineage and stopping boundary

The sole lookup payload has SHA-256
`8b2356486fbaaa07950b80c1e7b4abfd78f2a7c02ba693884987e58dc7088975`;
its source, materialized store input and manifest entry agree byte-for-byte.
The common framework has SHA-256
`46c9e631d4c8a767e32d49e3ee1e8cef7ca43f926628cd9c817e7fd47983a597`
and the generated header has SHA-256
`1adcf2a08e0dc0f55307ba94247b9968e4f53e3fb0da6d0f2353557cc8288ab7`.
The manifest records additive release `6.12.113.4`, ordinal 4, payload revision
1, input digest
`1bbc159ae7d3bcd4b3ec532ed8d06e82bac90135a72a3468f084835df2503d3b`
and producer digest
`372c18d1f7a82625e6d30bcb9381836b7f2d69aeb6d9415c00b8e2e03571dab4`.
Its immediate predecessor is accepted release 3,
`lp_612113_3_4186dda8b964`, input digest
`4186dda8b96495f10b0abb8431ca59179d9332f8125f1ac7a2b3a2346e3bc440`,
above the complete release-1 and release-2 lineage.

The producer used native target source
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, the configured 6.12.113
development kernel, its `vmlinux` and `Module.symvers`, packaged configuration
and GCC 15.3. It applied only the lookup payload and common publication
framework to that native baseline; neither release 2 nor release 3 was rebuilt
or used as a source baseline.

This is a rejected first-link diagnostic, not an accepted release-4 artifact.
The exact observed framework inventory is now available for a bounded metadata
decision, but no expectation was edited and no producer was retried. The
operation supplies no capture, transition, runtime, oracle, VM or rollout
evidence. Release 3 remains accepted only within its producer and structured
artifact-inspection scope; release 4 and the complete stack remain unqualified.

## Release-4 closure correction (2026-11-21)

The rejected first-link receipt above remains unchanged. This source-only
correction started at clean feature head
`cc3fcd3538025f027662325311bf579dffcd65bf`, tree
`4bcc692053aea2a54b01cc99085dc8459b878c13`. The dated backup ref
`backup/2026-11-21-livepatch-backport-process-pre-d6-r4-closure` retains that
head. Reconstruction produced clean head
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`. The reconstructed tree is
byte-identical to the independently assembled candidate tree.

The final source delta has exactly two paths, 45 insertions and 32 deletions:

- `os/livepatches/batches/6.12.113/4/default.nix` now declares exactly the two
  observed sorted KLP imports,
  `.klp.sym.vmlinux.uts_proc_notify,0` and
  `.klp.sym.vmlinux.uts_sem,0`, and the single observed relocation section,
  `.klp.rela.vmlinux..text`. Its two GLOBAL position-zero redirects and all
  other metadata are unchanged. The file SHA-256 is
  `5542403af0fa58d051699334ff97599a6c849d3dfaa9ab9cc28af02e17c04953`.
- `docs/os/livepatches/6.12.113.md` records the accepted release-3 producer and
  inspection, the rejected release-4 diagnostic inventory and the still-open
  capture and runtime gates. It preserves the release-1 receipt and maximum
  qualified depth, pivot constraint, CVE-2026-99298 precondition, ordered
  forward/reverse rules and no-force recovery contracts. The file SHA-256 is
  `da62b54d2abb0cf2616860218cf9370397acae43d37a2db0a790b3b642c58935`.

The exact two-path patch SHA-256 is
`4e8e379755de97224baab95eeafc9eae506cb47d9a1283429071b97db44c70ce`.
It contains no store path, artifact hash or current module identity in the
operator page.

### Logical history and ownership

The published `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c` base and the next
eight objects through `f2d771a21ee66e8faab5ad0d177783a6b9ca21a5` are exact.
The final three logical commits are:

1. `9ef1e35966220ca80fcd34a98d0493390f2da507`, which replaces reqsk owner
   `c7752e60f6b72360261d49a01c2da67ee476a139` and differs from it only by
   the seven-addition/two-deletion release-4 expectation array change;
2. `e463c2171789e42de06a6ce7d32a8b9b93299a3f`, the unchanged independent
   producer correction with exact old/new stable patch ID
   `bd4606ad1f86080a789a8e14b4e0a8d6a60618d4`;
3. `886666660ac269356c2eaa8e131047332e597b66`, the page-only
   `docs: record livepatch artifact inspection` commit after the producer.

The reqsk commit retains the release-2 pending wording and owns the release-4
arrays. The final page commit retains the existing release-2 artifact status
and adds only the release-3 accepted and release-4 diagnostic statuses. There
is no fixup or WIP boundary. The exact range-diff SHA-256 is
`507206450a9957071eb18e9f1c7a9a58496ff0babf0f672d95797a4a7594baea`.

The canonical feature ref was transferred only after clean old-head, empty
index, exact candidate-tree and backup checks. The first detach stopped at the
local checkout-hook signature check before any ref update. Normal declared
Overcommit installation/signing was restored, the exact-old-head guarded ref
update and reattach completed, and the current configuration was signed again.
The final canonical worktree and index are clean at the head and tree above.

### Focused checks

The retained diagnostic module was re-inspected without rebuilding it, using
only the corrected expected import and relocation arrays. Its inspection SHA
remains
`c6f86714065715b0cb16a281189057b8dbdafe89a83e17ad466f0a346bb7b41c`;
the corrected closure SHA is
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`
and reports `matches = true` with no mismatches. The original closure SHA
`74a08d9430a42f83443662f9b87c5cf76e1c547d9ac68f9dff9ed4e005480cab`
and its exact two-field refusal remain preserved. This consistency check does
not promote the historical module to an accepted artifact.

The normalized release-4 catalog contains exactly two functions, two imports
and one relocation. Its path-normalized semantic diff against the old catalog
contains only those import and relocation additions. Nix parsing, pinned
`nixfmt --check`, staged/final whitespace checks and strict MkDocs passed. The
strict MkDocs log SHA-256 is
`952bc421db4b2ccfc124155c9485cfa0ac80eeb7facd122f6b624d39f0800764`.
Declared Overcommit 0.76.0 and RuboCop 1.75.8 hooks ran from the repository's
Bundler environment; Nixfmt, SingleLineSubject and TrailingPeriod passed, and
TextWidth emitted only the accepted over-72 warning while every message line
remains at most 80 columns.

### Clean-head topology

Clean Git-flake evaluation binds `sourceRevision` to
`886666660ac269356c2eaa8e131047332e597b66`. The plan still contains one
selected set, four members, 38 active oracles, 76 coverage tuples, 84 plan and
matrix rows and eight required profile/platform tuples. Removing only
`sourceRevision`, the final plan is byte-identical to the prior plan with
SHA-256
`d95bbe288f7628b72fbaf5f11a574372840c66e214addfcb9ab377e2dc1c71ac`.
The matrix is byte-identical with SHA-256
`c28c37cd67d615b5a44af6b98533d1a850b90672b1930771a8f6c45c05655182`.

Release 1, release 2 and release 3 retain their exact derivation, output and
complete direct-input identities. Their direct-input ledger SHA-256 values are
respectively
`8463f61959d781001d355a648c62403510c47e226c92315cab62f98602bdc438`,
`0aa9a7ab255a0c4829f34ac2c8ced7a0a8c9adfeb2067cadf6a504028c8f6423`
and
`74c802145002472e4f077f28bbb217a1da9d30b9733e651ad5bd9e89bc4e226c`.

Release 4 changes from derivation/output
`faqhchsk4da1msj44zksg2s574hp5c4a` / `py8qc4qzb7si45w93mrg3gkqhvmk8zk9`
with input digest prefix `1bbc159ae7d3` to
`d6z6pxj12f7n0f467qq7aghp375936dh` / `8b414vv64im8lkbjwm9ib7yms2ihhkf6`
with input digest prefix `dd20ad533d84`. Its 39-entry direct-input ledger
changes exactly three generated derivations: the manifest, generated header and
expected-inspection JSON. The other 36 direct inputs are exact; the new ledger
SHA-256 is
`496b0f92a825b3944a2ea81e6f4188a097c656a4c4b07a55461a2cee8c36a9e9`.
The manifest preserves the native target, packaged configuration, GCC 15.3,
old lock, lookup payload, publication framework, release order, predecessor
release-3 identity, additive mode, callbacks, state ID
`0x48573a1786d6fe85`, native-per-batch baseline and module semantics. The
identity cascade is therefore limited to the completed expected closure and
its generated manifest/header/inspection inputs.

No producer, kernel, kpatch module, capture, prebuild, VM or CI operation ran
for this correction. The next gate is the separately released fresh release-4
producer and structured inspection at this exact clean head; all capture,
transition, qualification and rollout gates remain open.

## Fresh release-4 producer and structured inspection (2026-11-21)

The separately released producer operation used clean reviewed source head
`886666660ac269356c2eaa8e131047332e597b66`, tree
`02ca53a353c742cb54f0c8efd2508910ee819985`, and fixed vpsAdminOS base
`52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`. The canonical source worktree
and index remained clean. The old-lock authority remains
`4f8f32c0c2dd374b2982e360ba34b7645691d6b2f46e290f36910c14ab2bb030`.

The frozen plan SHA-256 was
`ab4f25e6f1fabecb9994995ae3d96ee933a8bea3cfc56daca044bf1c7eaa8825`,
and the frozen producer table SHA-256 was
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
The 39-entry direct-input ledger SHA-256 was
`496b0f92a825b3944a2ea81e6f4188a097c656a4c4b07a55461a2cee8c36a9e9`.
Garbage collection had removed the derivation, so clean-head evaluation
rematerialized it with the exact frozen identities:

- derivation:
  `/nix/store/d6z6pxj12f7n0f467qq7aghp375936dh-lp_612113_4_dd20ad533d84-1.drv`;
- output:
  `/nix/store/8b414vv64im8lkbjwm9ib7yms2ihhkf6-lp_612113_4_dd20ad533d84-1`;
- module: `lp_612113_4_dd20ad533d84`;
- input digest:
  `dd20ad533d84649b46ca1062ff112b553f8f032855b1ec3f928d1007e0566b9a`;
- producer digest:
  `7f8cbe46feb87aa67e99253010848116975659fe09f383efe8c7869c5fa3e01b`.

The output did not exist before the operation. The fresh dry graph admitted
only that release-4 producer and its declared generated/tool inputs; it did not
contain another livepatch producer or a separate configured/native kernel
package. The producer's internal original and patched configured-source builds
and module link were the authorized work. Derivation and dry-graph receipts
have SHA-256
`58ec4140f30764cc989a20545353bcf653edc79c24cdabf8e4a881dce84050c9`
and
`a00df0575b18d849e31093ab1ba4adbe8057c64515d9bab4a9f5d4b1472a9af0`.

### Terminal producer result

One installed-policy Luna/low utility ran the exact `nix build -L
--keep-failed` operation. Its sole native exec session was `94108`; it reached
terminal exit status 0 after 1,607 seconds, and no producer or watcher process
remains. The owning receipt is
`.d6-release4-artifact.886666660.3GJvcf/`. The result link resolves to the
exact output above. The outer operation log SHA-256 is
`552d10f750434c3863d3aafb494f5bfa3a68c42c26f309bb01a0779ac77d4cf6`;
the producer's installed build log SHA-256 is
`043f292dbad51ba2e011775b9fed3613422bcd0a3af2e36bc06c8c1951e4b8e4`.
Nonfatal `patchelf: wrong ELF type` notices occurred during the normal fixup
scan; the producer and structured check both completed successfully.

The installed module is a 1,683,024-byte, unstripped ELF64 x86-64 relocatable
object with SHA-256
`262059fabcb387c10b75da4133fb8dad6a2784471fc563ce9def5d072d201cad`.
It has exact name `lp_612113_4_dd20ad533d84`, `livepatch=Y`, vermagic
`6.12.113 SMP preempt mod_unload modversions`, and no signature, signer or
signature key. The installed manifest, inspection, expected-inspection and
closure SHA-256 values are respectively
`f3686cd5a20e3e7e772967733d5a025ed1d80e35ff93f375907553a03dcf3235`,
`eddc567b7fd1f1b39b0e87d1c9242d6627b41c8a23be2ea8a30a5a4cb15e6332`,
`0af2330b24acdd22e2dc4ea82dd96ae3ba4b09af03151c72bba75bff157ab94c`
and
`0e06d7d8723c4044ce49fdc5f783a69083ae1020a887493dadb59d0a9e9ccfe9`.
The closure reports `matches = true` with an empty mismatch object.

### Exact linked closure

Actual and expected structured inventories agree exactly:

- redirects: `__inet6_lookup_established` and
  `__inet_lookup_established`, both in `vmlinux` at symbol position 0;
- KLP imports: `.klp.sym.vmlinux.uts_proc_notify,0` and
  `.klp.sym.vmlinux.uts_sem,0`;
- nonempty KLP relocation sections: `.klp.rela.vmlinux..text`.

The relocation section has six resolved records: five to `uts_sem` and one to
`uts_proc_notify`. Independent target-symbol resolution finds
`uts_proc_notify` as one GLOBAL native function and `uts_sem` as one GLOBAL
native object, both at position 0. The KLP symbol, relocation, native-import
and redirect-binding inventories retain SHA-256
`be340cd8d869a4f52f78f0d08368c141cb2110dfb7d72f91cd9f9fcd8f0ddc11`,
`a3660eb8f23faf04b9316bd834a0dd279295090f3548ced5abcef6df5d94c476`,
`da1b4865b3f3a7613d479ccc237ace182a59ac27ba69b00d86cc9462daa2f5f9`
and
`1f824523817f158064391a7a352c9fd50033ba67549f3a006ed184caac189e54`.

The two imports are distinct from the module's 22 ordinary modversion symbols.
Every ordinary CRC matches one unique symbol in the full configured
`Module.symvers` authority. The current binding audit SHA-256 is
`c6a30a8adcbc347751df6285da0d1bf2503c3a4b01db6e15db7ace5d8f726e4d`.
There are no shadow imports or skipped changed objects. The p4 pre-patch,
post-patch and post-unpatch callbacks, state ID `0x48573a1786d6fe85`
version 1, zero sentinel, `kernel/bpf/core.o` carrier, `-ESTALE` guard and
additive `--non-replace` invocation all match the declared contract.

Each lookup diff object contains exactly its GLOBAL entry prefix and LOCAL
redirect function. Neither lookup object contains a KLP import, KLP relocation
section, OBJECT, helper or compiler clone. All two imports and all six
relocations are contributed by the common p4 publication framework. The
diff-object closure audit SHA-256 is
`26de746e1a4a49a9e85b254f6aebc5065d08c94eb0d64ba053728421a4e27587`;
the payload-defined-name audit SHA-256 is
`bdcc57906dc3395aa672812f11e99088cedd7fa104575190ac368fd6cd0efd79`.
Final-module helper, clone and data inspection found no additional payload
definition.

### Source, predecessor and diagnostic comparison

The lookup payload has SHA-256
`8b2356486fbaaa07950b80c1e7b4abfd78f2a7c02ba693884987e58dc7088975`
in the repository, materialized input and manifest. The framework and generated
header retain SHA-256
`46c9e631d4c8a767e32d49e3ee1e8cef7ca43f926628cd9c817e7fd47983a597`
and
`1adcf2a08e0dc0f55307ba94247b9968e4f53e3fb0da6d0f2353557cc8288ab7`.
The manifest records accepted predecessor
`lp_612113_3_4186dda8b964`, input digest
`4186dda8b96495f10b0abb8431ca59179d9332f8125f1ac7a2b3a2346e3bc440`.
It uses native target `1dfea587406b7dd79973831d1677fb2418e5e9aa`, packaged
configuration 8336, GCC 15.3 and the pinned kpatch input. The source baseline is
native plus only the lookup payload and framework; no release-2 or release-3
patched source is used and neither predecessor was rebuilt.

Raw diff-object hashes differ from the rejected diagnostic because GCC embeds
the changed output-prefix random seed. Removing only debug, comment and build
identity sections makes all three current diff objects byte-identical to their
diagnostic counterparts; the normalized audit SHA-256 is
`4cafc8b21bef5d1d1f1253cda880dc59c81bf7e2e38c9e984dd595afdb80d717`.
The installed module has the same 56 allocated sections as the diagnostic.
Fifty-two allocated section contents are byte-identical. The four differences
are limited to the module-name strings in `.rodata.str1.8`, `.modinfo` and
`.gnu.linkonce.this_module`, plus `.note.gnu.build-id`. Every executable code
section and every other allocated data section is identical. The comparison
audit SHA-256 is
`5fe24435e2f2c43624da9a261ff9702cbb869ce6c4452e8ed2546a5993ae18b6`.

Release 3 has five redirects and release 4 has two. Their exact tuple
intersection remains empty, with SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
This proves emitted-function separation only; it does not establish forward or
reverse runtime convergence.

During this read-only comparison, an auxiliary `objcopy --dump-section`
invocation was initially missing its output-object argument and rewrote the
diagnostic receipt's writable duplicate link module. It was immediately
restored from the independently retained byte-identical structured module.
Both copies again match the historical manifest SHA-256, and the full
53-entry diagnostic receipt checksum verification passes. The current store
output and source tree were not modified; the historical receipt was restored
before it was used for the final comparison.

This result accepts the fresh producer's source-bound structured artifact
inventory only. It does not supply capture, activation, mixed-task transition,
oracle, VM, CI, qualification or rollout evidence. The older rejected
release-4 module remains diagnostic only. Release 3 and release 4 remain
disjoint additive artifacts whose required forward and reverse ordering still
needs runtime qualification. Compatibility between the fixed vpsAdminOS base
and staging `30565844` remains unresolved for the later publication decision.

## Affected ordinary selftest owning-kernel correction (2026-11-21)

This later, independent correction starts from published clean vpsAdminOS head
`0091e151a68006100e5db3d129db838a03645b1b`, tree
`0079fc16f3f39475b19b6f22a52d5b1f8c7df449`, with lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
It is committed on the isolated branch
`2026-11-21-vpsadminos-selftest-owning-kernel` at
`a7e0c3df6ce601b52a85befa6fd712ff192ec0fb`, tree
`f34e029a4fbfd40b992eab8c364cccff3137769b`.

The commit changes only
`tests/suite/kernel/vpsadminos-selftests.nix`, adding six lines. It imports the
existing `unstableKernelVersion` authority and applies it through
`boot.kernelVersion = lib.mkForce unstableKernelVersion` beside the test's
existing `system.vpsadminos.enableUnstable = true`. The baseline and candidate
file SHA-256 values are
`ed92fa35f666c7476fef7292ea7ee8e35d1934f1dde41391945ed404d86952fb`
and
`5586eb175075bbb707dad3530f07f49df2537015ec9ea5972d70fe7e67487683`.
The stable patch ID is
`0e1225d7dc3dddde3fef3e33852934b62dcd143b`.

### Causal boundary and focused result

The test builds `tools/testing/selftests/vpsadminos` from
`config.boot.kernelPackage.src`. The affected-target configuration previously
replaced that authored source with 6.12.113, whose source does not contain this
directory. The repository authority selects unstable Linux 6.18.49 at
`a770f5086fc500ca258852aea1cb3e209a342d2b`, archive hash
`sha256-YJVRl+2+x+arnS3vzteI+t8LRUKAKDlONCrw9bbmZK0=`. Normal focused
evaluation still selects the test's `ci` tag and default script with kernel
`/nix/store/r68kanh47x70p8fq8nd4msiv55p3zja6-linux-6.18.49/bzImage`.

Focused affected evaluation used both the actual
`tests/configs/vpsadminos/livepatch-regression.nix` configuration and
`tests/test-configs/livepatch-regression.nix`, plus the retained 0091 plan and
capture. The test is now exactly
`excluded/configuration-bypassed`, still selects Linux 6.18.49 and retains the
normal `ci` tag and default script. Its test JSON and system derivations are:

- `/nix/store/wyhp0dvjp9cj3p7yr2wiis27nkhymj69-os-test-kernel-vpsadminos-selftests.json.drv`;
- `/nix/store/qp6qf710vdrxhj5f8kbqx7rk1l6nal22-vpsadminos-system-vpsadminos-26.05pre-git.drv`.

The affected system derivation closure contains no regression-sentinel,
captured-module or livepatch-manager reference. The source rule therefore
prevents both sentinel creation and captured-stack automatic loading for this
different owning kernel. An initial disposable metadata probe omitted
`VPSADMINOS_CONFIG`; its eligible control correctly exposed that invocation
error, so none of its classifications is used here.

Representative evaluations with the complete real inputs retain their accepted
classification boundaries:

- `kernel/namespaces`: `eligible/eligible`;
- `rtnl-watchdog`: `excluded/configuration-bypassed`;
- `zfs/boot-modes`: `excluded/configuration-bypassed`;
- `system/livepatch-activation`: `excluded/fixture:activation-policy`.

The retained 0091 inventory, SHA-256
`b564095ff90b844f629ea87463574127cd78be360c378021230005b6051e7d02`,
classified `kernel/vpsadminos-selftests` as `eligible/eligible`. Comparing that
exact row with the focused candidate result proves the intended one-row delta.
The final closed inventory has deliberately not run on this isolated topic: it
is reserved for the combined clean head containing the disjoint BPF-helper
correction. Its required partition remains 324 unique rows, 310 eligible, 14
excluded, six configuration bypasses, 97 affected definitions and 110 normal
definitions.

### Topology and refusal preservation

The clean candidate plan has source revision
`a7e0c3df6ce601b52a85befa6fd712ff192ec0fb`, 4 members, 38 active
oracles, 76 coverage tuples and 84 matrix rows. Its SHA-256 is
`f0eec8a6f808c799a9daa36095cc5f125dabd801a853eddbf73324ec3ae8cd62`.
Removing only `sourceRevision` yields byte equality with 0091 and SHA-256
`d95bbe288f7628b72fbaf5f11a574372840c66e214addfcb9ab377e2dc1c71ac`.
The matrix and path-normalized catalog are byte-equal to exact 0091.

All four release, producer attribute, derivation, output, module-name,
input-digest and target-ID tuples are exact. No producer was realized. The
accepted same-target wrong-producer/capture refusal is reused from unchanged
regression check derivation
`/nix/store/gyp0n3167m8mpndqlrzh5qzai58bnj4z-livepatch-regression-interface-check.drv`
and output
`/nix/store/gjpcjp3mxwnm87zbdnhk2rmbfyxdrw98-livepatch-regression-interface-check`.
Its owning module and test blobs remain exact at
`1ecbc15daf02487d8b4f47afbb75e28ad5db5608` and
`3556fe65d0503c3ca382f3488f51eb9ce5922d9a`.

Nix parsing, pinned `nixfmt --check`, staged and committed whitespace checks
passed. The mandatory commit-time Nixfmt and message hooks passed; TextWidth
reported only its accepted over-72 advisory, while every message line remains
within the required 80 columns. The isolated worktree and index are clean.
There is no fixture label, workflow/classifier exception, schema fallback,
hardcoded kernel version, source backport, producer change, build, VM, capture,
CI control, push, integration, deployment or lifecycle action. No product
documentation update is useful for this test-local ownership correction; this
session evidence records the temporary campaign effect and pending combined
inventory.

### Combined-head closed inventory

The final inventory uses clean combined vpsAdminOS head
`d74e4bd56a13cb18df2c0e1a3d2e995f622e6287`, tree
`45e6e177bf828070eb221fe1b8054da63813be13`, and lock SHA-256
`c014c39d3eeab886c86f2c8117e131f2eec7e69bf366e830399c57d5984c1903`.
Compared with published `0091e151`, its only two source files are the accepted
BPF-helper correction, SHA-256
`e7a32ae522be06533d3a3497c6cd40bab74738fdf6b140d328fe2f2a2012c476`,
and this package's selftest correction, SHA-256
`5586eb175075bbb707dad3530f07f49df2537015ec9ea5972d70fe7e67487683`.
The D5 owner had already accepted the combined topology and its 33-component
qualification check; the owning evidence SHA-256 is
`eea7c515b3013ac5c493d5037e1c47f31fd5a68c1d26e79c698cff8d9ae65518`.

The closed evaluation reused the final plan, SHA-256
`61bfc8d5890061fb88dd9d049f7056f342b4e9c4956322bce7d4f62a3ba3f6aa`,
and the exact four-member producer table, SHA-256
`601f1d960653920eeb5e44731ebbcaf38bac5f688d5cb7f1cf2e5b305bcb9509`.
The producer identity comparison is empty; no producer or topology evaluation
was repeated. The capture-shaped metadata input is conspicuously marked
`NON_ARTIFACT_EVALUATION_ONLY` and
`NEVER_PASS_TO_CAPTURE_VERIFY_RUNTIME_RETENTION_OR_QUALIFICATION`. Its SHA-256
is
`dda1e75d6259aca1a8b241ce913a7a247676246e45cb09f7b3957bdae87fa834`.
It supplies the exact planned producer paths, module names and configured
target ID only so the metadata classifier can validate the selected stack. It
is not physical capture, module-byte, qualification or runtime evidence.

One fresh Luna/low watcher ran the bounded affected and normal metadata
evaluations once. The operation exited 0; its internal elapsed time is 437
seconds. The watcher command's stdout and stderr are empty, and exec session
`3187` is terminal with no owned work remaining. The disposable command wrapper
has SHA-256
`a8eee75ce85889eeaa2bf17bb3babd8f62182ad5e147097c88b66fb7274195b6`.
The affected evaluation log contains only one substituter copy of immutable
flake input `nixpkgs_2` revision
`3457b69ac4aba6d9ea9a743370af160fb502db29`. Store path
`/nix/store/1d7gcx83cpb9mvsglqpz358cz20dpwav-source` has no derivation or
references and NAR hash
`sha256-Obi0Kr71SBfU9aaDxSncVRT4wYTjLzjMyCmmuC2XGd0=`. No kernel,
kpatch, producer, image, test batch, QEMU or VM output was built or realized.

The resulting inventory, SHA-256
`344de3cfae8718936522c278be02c38210ec7502873ecf86563c970de4b6a836`,
contains 324 unique rows: 310 eligible and 14 excluded, with zero unknown
classifications. The excluded rows comprise six `configuration-bypassed`, four
`firmware-boot`, one `fixture:activation-policy`, one
`fixture:production-manager` and two `no-vpsadminos` rows. Comparing it with the
retained 0091 authority produces exactly one literal delta:
`kernel/vpsadminos-selftests` changes from `eligible/eligible` to
`excluded/configuration-bypassed`. The other 323 classifications and reasons
are byte-identical to the expected retained rows; their diff is empty.

The affected set contains 97 unique test definitions. Relative to the retained
98-definition authority, only `kernel/vpsadminos-selftests` is removed and
none is added. The normal configuration still contains 110 unique definitions
and 324 unfiltered CI script rows. Both the normal and affected unfiltered row
lists are byte-identical to the retained normal authority, SHA-256
`9bf408f4447087a39eb606367f5bef7d81733a9e95dd2803302d30d7767b8965`.
The affected and normal metadata SHA-256 values are
`06a95181618fdaf9d3c6c0a64d17517981cf596b83e39170864f704405727233`
and
`4ccbc4540193957b00df95b13a3a39efea49762114368171d262c705fa7104b0`.
The compact acceptance summary has SHA-256
`dda7dd60ff3604685ec25cd474664bb0942f1835c311ef08409b300e93a54553`.

The canonical source head, tree, index and worktree remain unchanged and clean.
This closes the source-owned metadata inventory only. Existing runtime, VM,
campaign, capture, publication, integration, deployment and lifecycle gates
remain outside this result.

## K3 Intel KVM source and payload preparation

This source-only unit starts from exact Linux target
`1dfea587406b7dd79973831d1677fb2418e5e9aa`, tree
`98b471c891dfbc27ef5dcd9d1149f01564bd65b1`, and exact vpsAdminOS base
`c15a03f1c0cc0af8970d5c6547f051b80f508d3f`, tree
`a8a46b066a6f8057705c7c39c603ab3ba480c532`. It changes only
`arch/x86/kvm/vmx/nested.c` in the isolated Linux topic and the two assigned
release-5 patch files in the isolated vpsAdminOS topic. The canonical main
worktrees and all earlier refs remain unchanged.

### Faithful source topic

The Linux topic `2026-11-21-livepatch-k3-intel` contains these ordered commits:

1. `489e3821b319015c17dbe6477f2e48829ca98ea9`, tree
   `3303c7671d3eb7100dc62670209514a5c0a5666e`, carries stable
   `f42669f931a6f45e5918cf5e99989b9a6c65e655` for CVE-2026-68081.
2. `f548c27598fbe0493d1da336c8d4ecd3478e5207`, tree
   `dfe101141e1469ce8abea15b152a52a0cfa31b79`, carries stable
   `f0c077c36fda9d498db39199e3997860e985efc8` for CVE-2026-99176.

The source commits retain the complete stable messages, authors and author
dates without a downstream subject prefix. The stable/source-topic message
SHA-256 pairs are respectively
`401aa6391964dbb52b521a3b8045eeed433836883b9d34276d54db9f199b4f02`
and
`ba97ec1083afb121e50d8e2533d60b629d754a9daee5eb6b8646215ef187bdc3`.
No context adaptation or additional prerequisite was required. The target,
first-fix and final `nested.c` SHA-256 values are respectively
`5a550289affb288ec1b2b460cbfe1a834ae6aaf79ab9f7812616620f3bb8d6d9`,
`cb879c0d51a8263e88405a87c711100db6911872a18745f7c4d26c80119ae78f`
and
`069dde0768884f9441b1767977b609c0e7c08e70501924065e1a8fd09c3cc7d2`.
The final failure block is byte-identical to the retained Linux 6.12.117
authority.

### Canonical application payloads

The application topic `2026-11-21-livepatch-k3-intel` is clean at
`59377c70e6652d372af702ccfa72d279824b7bd6`, tree
`42ff905164807e6b326a455d686e367791e5eee5`, with parent exact base `c15a03f1`.
Its single commit owns only these generated format-patch payloads, in order:

| Payload | Source commit | SHA-256 | Git blob | Stable patch ID |
| --- | --- | --- | --- | --- |
| `kvm-nvmx-release-pages-on-failed-entry.patch` | `489e3821b319015c17dbe6477f2e48829ca98ea9` | `34f2c6bc6270696a6774e5ecedc4a69c7e1aced61a31eea51e4b4331ab62bac3` | `d68fb1f6902ef5a01f4e77f545e9e61ec6b11193` | `4687d79cc961c4a2f09463dd3d9c795d24b40abe` |
| `kvm-nvmx-restore-root-mmu-on-state-failure.patch` | `f548c27598fbe0493d1da336c8d4ecd3478e5207` | `0a6e45314f8eb201c5ebce5cd394ed4fc443eee54781d9cadc9bdd1c2b15224b` | `10788f6930802ba2f929af1621773876e49ca2e8` | `53ac6faea1e7716af992cf281ebb5601f5696b67` |

The partial Linux checkout could not traverse the missing promisor trees for a
direct `git format-patch`. A disposable ignored Git repository therefore used
the exact target blob, stable messages, authors, dates and the two verified
source deltas. Its generated patches were changed only in the leading `From`
object to name the actual source-topic commit. The application bytes compare
exactly with those canonical generated files and carry the declared Git 2.54.0
signature.

### Replay and semantic-union checks

Applying the two application payloads in order with `patch --fuzz=0 -p1`
succeeds without offsets or fuzz and produces exact final SHA-256
`069dde0768884f9441b1767977b609c0e7c08e70501924065e1a8fd09c3cc7d2`.
That result is byte-identical to the Linux topic. Applying only the first
payload produces SHA-256
`cb879c0d51a8263e88405a87c711100db6911872a18745f7c4d26c80119ae78f`
and leaves the failed non-VM-Entry path without
`nested_ept_uninit_mmu_context()`. The second canonical payload refuses a
zero-fuzz replay against the untouched target because its context requires the
first correction; its additions contain no page-unmap cleanup. Thus neither
single-payload alternative contains the final
`nested_vmx_enter_non_root_mode()` correction union.

Both Linux commits and their combined range modify only
`arch/x86/kvm/vmx/nested.c`. The application base-to-head range adds only the
two assigned patch paths. Source and application whitespace checks pass. The
commit-time Overcommit 0.76.0 hooks ran with RuboCop 1.75.8 and the declared
Nix/Git tool paths; Nixfmt, SingleLineSubject, TextWidth and TrailingPeriod all
passed. An earlier standalone hook setup attempt stopped before hook execution
because a newly registered worktree has no private `.gems` directory; the
successful hooks used the existing declared same-repository gem cache, not an
ambient toolchain. All owned Git and hook processes are terminal.

This packet establishes faithful source, canonical payload identity and the
ordered source union only. It adds no release-5 descriptor, series,
qualification, documentation, producer, emitted-closure, build, capture,
runtime, VM, CI, publication, integration, deployment or lifecycle evidence.
