# D12 BPF compiler-closure reconciliation

Status: the four BPF fix descriptors now record the compiler-observed mandatory
shared verifier closure. This is a metadata correction within the already
approved seven payloads and four CVEs. It does not add source, change payload
bytes, establish a final livepatch artifact, or establish runtime safety.

## Commit receipt

- Parent: `756f2969b73578ee88c6c9c42c5331ca50cbf467`.
- Local head: `c432ce29f3920a331b5446e5d4c6532d2fab9f3e`
  (`livepatches: align BPF verifier closure`).
- Commit scope: exactly the four BPF fix descriptors named by D12; no payload,
  source, oracle, helper, validator, catalog, series or framework file is in the
  commit.
- Descriptor SHA-256 values after the commit:
  `8676d92f6f3dabce659a39af3aaea751fcb158fdbce9ab9ca0e8ef790fad9f9c`
  (atomic),
  `ebf78fefc82f31355e2acb3158798ff8fe9c52162f15ef5d72efb9ae8b2fda`
  (NULL call argument),
  `c7430cbef6f15df3f15b9235b8472da68a65133b45902be3d391410f6777cac5`
  (callback frame), and
  `a6a22b3faa6431fe111d1ed75a746688bff560922709d03a06d79c67dbbc07ac`
  (legacy-load subprogram).
- The staged set was exactly those four paths and cached whitespace passed.
  Pre-commit RuboCop and Nixfmt passed. The commit-time Nixfmt, subject and
  trailing-period hooks passed; the non-failing text-width hook warned about
  three body lines.
- Hooks and commit ran against the actual staged files through the clean B4
  toolchain reference
  `git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
- The index was empty immediately after the commit. Peer-owned D5/D14 working
  files remained unstaged and untouched. The commit is local and unpushed for
  central assembly and final history consolidation.

## Scope and retained producer input

- Exact downstream target: `1dfea587406b7dd79973831d1677fb2418e5e9aa`
  (packaged 6.12.113).
- Selected fixes: CVE-2026-43009, CVE-2026-98019, CVE-2026-98084 and
  CVE-2026-98085, with only the three approved CVE-2026-43009 prerequisites.
- Retained producer build:
  `/nix/var/nix/builds/nix-2442574-2623988479/build`.
- Retained producer derivation log:
  `/nix/var/log/nix/drvs/j3/vncfszrbklz96zw0j58xck7m672gmb-lp_612113_2_65a6f6f26590-1.drv.bz2`.
  Its SHA-256 is
  `2793a1fb1e907701acec18620e7f7bdf59c580bb4a400adda8dcce9454886630`.
- Original `kernel/bpf/verifier.o` SHA-256:
  `072d1459f35cf69731de91ac5469264e325a8a5253ec9f2936943f9691201d38`.
- Patched `kernel/bpf/verifier.o` SHA-256:
  `72ba4123386ab832c498dccd0d2f9f9ef4d9e4ac8c983f623ca409c9dfe5769a`.
- Producer output `kernel/bpf/verifier.o` SHA-256:
  `1ddf62e80f47657eb6f7d09c0fc2cb1a65df1e0ba11ad5fad0cf1f65536743ac`.
- Producer output `kernel/bpf/core.o` SHA-256:
  `17433f8b55873dabdf4481720dc1ffdcb3a76a3c29b8f8d8cae06c36cb08cda4`.
- Retained producer reference-build map:
  `/nix/var/nix/builds/nix-2442574-2623988479/build/src/System.map`,
  SHA-256
  `4602dc0eea676471562b6b3d0feed747b5f29e9422c50b0b01661e77febc0fce`.
  This is an unversioned build output inside the retained failed producer, not
  the packaged native kernel map.
- Exact packaged-native map:
  `/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113/System.map`,
  SHA-256
  `c969921fb5ff6cb2d8779256c7f2bf614bdae5bdc78154f02d128cecba46d82e`.
- Producer `changed_objs` SHA-256:
  `2aa4e6b870353214ab3464de277425dea9de3bf2759ef45924971157a0480a91`.

The retained build reached BPF compilation and changed-function discovery. It
later stopped on the unrelated `fs/namespace.o` error that
`__do_sys_pivot_root` lacked a patchable function entry. Consequently, these
objects are valid compiler-closure evidence but not a completed module or final
artifact proof.

## Descriptor contract and exact shared group

The existing descriptor contract supports shared ownership: it normalizes each
fix's function list, unions those lists for the build expectation, and associates
every owning fix and its oracle with a shared emitted function. No new field or
schema convention is needed. Each of the four BPF descriptors therefore owns
the same exact group below. The repeated list means the selected verifier
patches compile as one mandatory group; it is not a minimal per-fix source
attribution.

| Function | Object | Sympos | Retained-object classification |
| --- | --- | ---: | --- |
| `__mark_chain_precision` | `vmlinux` | 0 | machine text changed |
| `add_kfunc_call` | `vmlinux` | 0 | machine text identical; retained producer still emitted it in the group |
| `check_helper_call` | `vmlinux` | 0 | machine text changed |
| `check_kfunc_call.isra.0` | `vmlinux` | 0 | machine text identical; WARN-line and switch-table relocation identity changed |
| `check_max_stack_depth_subprog` | `vmlinux` | 0 | machine text identical; WARN-line metadata changed |
| `convert_ctx_accesses` | `vmlinux` | 0 | machine text identical; WARN-line metadata changed |
| `do_check_common` | `vmlinux` | 0 | machine text changed |
| `do_misc_fixups` | `vmlinux` | 0 | machine text identical; WARN-line metadata changed |
| `get_kfunc_ptr_arg_type` | `vmlinux` | 0 | machine text identical; retained producer still emitted it in the group |
| `in_rbtree_lock_required_cb.isra.0` | `vmlinux` | 0 | machine text identical; compiler-local BTF label identity changed |
| `is_sync_callback_calling_insn` | `vmlinux` | 0 | machine text identical; compiler-local BTF label identity changed |
| `mark_fastcall_pattern_for_call` | `vmlinux` | 0 | machine text identical; compiler-local BTF label identity changed |
| `push_callback_call` | `vmlinux` | 0 | machine text identical; retained producer still emitted it in the group |
| `verifier_remove_insns` | `vmlinux` | 0 | machine text identical; WARN-line metadata changed |
| `visit_insn` | `vmlinux` | 0 | machine text identical; compiler-local BTF label identity changed |

Byte comparison found changed machine text in three functions and identical
machine text in twelve. Seven `__bug_table` entries associated with five of the
identical-text functions changed only their encoded source-line values:
`verifier_remove_insns`, `check_max_stack_depth_subprog`, two entries in
`convert_ctx_accesses`, `do_misc_fixups`, and two entries in
`check_kfunc_call.isra.0`. That churn is not treated as a semantic source fix,
but it remains in the producer-observed mandatory group rather than being
manually discarded.

For every function in the table, the retained producer's original ELF has
exactly one target symbol and one corresponding `__pfx_` companion, and its
original object has a patchable-function-entry relocation at offset `0x10`.
An exact-symbol scan of the packaged-native map independently found every one
of the fifteen descriptor names exactly once (15/15 unique). The retained
reference-build map found the same fifteen names exactly once. The descriptor
names the target symbol only; no `__pfx_` companion is declared. These two input
roles support `sympos = 0`, but do not replace final artifact, frame, import or
runtime compatibility gates.

The source-level names `backtrack_insn`, `check_atomic`, `do_check` and
`check_func_arg` occur zero times in both the packaged-native and retained
reference-build maps and are removed from descriptor ownership. New/refactored
source helpers such as `atomic_ptr_type_ok`, `check_atomic_rmw`,
`check_load_mem`, `check_store_reg` and `is_atomic_fetch_insn` are compiler-local
or inlined helpers, not independent redirect targets. The producer-generated
`vpsadminos_uname_level_p2_*` callbacks found in `kernel/bpf/core.o` are
framework/carrier functions and remain outside fix closure.

## Transition and ordinary-operation coverage

The fifteen functions remain within BPF verifier admission, precision tracking,
callback/subprogram analysis, helper and kfunc checking, context conversion and
instruction fixup/removal. The selected sources add no persistent kernel layout
or long-lived migration state. Function count alone is therefore not evidence
of an unsafe transition. The conservative shared group ensures the four selected
semantic changes converge together under the existing additive livepatch
contract.

The four existing fix-local adapters keep valid verifier load, test-run, socket
attach and packet-integrity operations active through activation and reversal.
Their programs cover atomic-fetch precision, a NULL `bpf_loop()` context,
repeated callback loops and legacy-load subprogram precision. This is useful
ordinary-operation coverage of the shared verifier group, but it does not prove
that every kfunc, rbtree-lock, fastcall, context-conversion or instruction-removal
branch is executed. Final artifact inspection and runtime qualification must
retain that limitation; no unsafe defect reproduction is required or implied.

## Nonterminal warnings and remaining gates

The retained producer logged version disagreements for eleven symbols:

- `bpf_prog_alloc`, `bpf_prog_select_runtime`, `bpf_empty_prog_array`,
  `bpf_prog_free` and `bpf_event_output`;
- `__tracepoint_xdp_exception`, `__traceiter_xdp_exception` and
  `__SCK__tp_func_xdp_exception`; and
- `__tracepoint_xdp_bulk_tx`, `__traceiter_xdp_bulk_tx` and
  `__SCK__tp_func_xdp_bulk_tx`.

Those diagnostics were nonterminal in this retained build. Their absence from
the retained output `verifier.o` undefined-symbol set does not prove that a final
module has no dependency: the build stopped before producing that module. They
remain an explicit final import, relocation, CRC and load gate for the central
producer/inspector owner and are not descriptor function targets.

Still required before readiness:

- owner0 has updated the shared batch expected-function tuples to this exact
  fifteen-function union; the complete assembled artifact still requires final
  reconciliation;
- the final producer and inspector must confirm emitted functions, imports,
  relocations, CRCs, framework carriers and absence of cross-domain overlap;
- the complete committed quick checks must pass;
- the assembled branch must then pass independent final review; and
- only after that review, the long AMD and Intel forward/reverse
  ordinary-operation campaign must complete before any readiness or rollout
  conclusion.

No producer rebuild, VM campaign, deployment, integration, advisory action or
native-kernel upgrade was performed or authorized by D12.
