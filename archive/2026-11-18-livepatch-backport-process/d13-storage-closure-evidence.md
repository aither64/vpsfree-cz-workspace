# D13 storage compiler-closure metadata evidence

## Scope and state

- Owner: `implementer2`; D13 is the only executing package.
- vpsAdminOS parent: `be850f6b027d42a1816d5d1d865a821b67559fd5`.
- The owned change is limited to three fix descriptors:
  - `ceph-monitor-command-ack-bounds.nix`;
  - `cephx-decrypt-header-bounds.nix`; and
  - `nfsd-openowner-list-locking.nix`.
- No source, payload, provenance, CVE, prerequisite, oracle, helper, validator,
  catalog, target, or runtime behavior changed.
- The repository index remained empty while this evidence was prepared.

Owner0 independently updated the shared untracked batch `default.nix`. A
read-only comparison confirms that it contains the corrected four storage
tuples exactly once and contains none of the three retired source-helper names.
No aggregate evaluation was run while the shared catalog is still being
assembled.

## Retained compiler input

The bounded diagnostic uses the retained failed producer input rather than a
new build:

- derivation:
  `/nix/store/j3vncfszrbklz96zw0j58xck7m672gmb-lp_612113_2_65a6f6f26590-1.drv`;
- build directory:
  `/nix/var/nix/builds/nix-2442574-2623988479/build`;
- exact downstream source archive:
  `/nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz`;
- target development output:
  `/nix/store/hncj0a1kppfjfjb60k8b9iv2as5402v1-linux-6.12.113-dev`;
- target module output:
  `/nix/store/pski98ds5k19gik8xg2i7vcs9qw600rn-linux-6.12.113`;
- target compiler wrapper:
  `/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0`;
- retained `tmp/cache/build.log` SHA-256:
  `ba6dc9e40f7d5d21f4b3fd7c0d851286e9aed8101a3054d40cc84af69b2f825a`.

The eight relevant compiler-closure lines have normalized SHA-256
`b6978925be528459c426abf096b1277de3924a453c342fc6279649ba92bd5c0f`:

```text
net/ceph/mon_client.o: changed function: mon_dispatch
net/ceph/auth_x.o: new function: __ceph_x_decrypt
net/ceph/auth_x.o: changed function: ceph_x_decrypt
net/ceph/auth_x.o: changed function: ceph_x_add_authorizer_challenge
fs/ceph/snap.o: changed function: ceph_update_snap_trace
fs/ceph/mds_client.o: changed function: parse_reply_info_lease
fs/ceph/mdsmap.o: changed function: ceph_mdsmap_decode
fs/nfsd/nfs4state.o: changed function: client_has_state
```

The build later failed on the unrelated, unpatchable
`__do_sys_pivot_root`. It did not produce a completed livepatch module or
structured final inspection.

## Source-to-compiler mapping

The exact target source shows why source function names are insufficient for
these three descriptors:

| CVE / fix | Corrective source function | Exact target call relationship | Emitted redirect owner |
| --- | --- | --- | --- |
| `CVE-2026-99296` / `ceph-monitor-command-ack-bounds` | `handle_command_ack` | `mon_dispatch` calls the static helper for `CEPH_MSG_MON_COMMAND_ACK` | `libceph:mon_dispatch:0` |
| `CVE-2026-52956` / `cephx-decrypt-header-bounds` | `__ceph_x_decrypt` | both `ceph_x_decrypt` and `ceph_x_add_authorizer_challenge` call the static helper | both callers in `libceph`, `sympos=0` |
| `CVE-2026-99310` / `nfsd-openowner-list-locking` | `client_has_openowners` | `client_has_state` calls the static helper | `nfsd:client_has_state:0` |

The patches and provenance commits are unchanged. The target compiler absorbs
the monitor and NFSD helpers into their callers. For CephX, the target's
original helper was absorbed, while the corrected source causes a new
out-of-line `__ceph_x_decrypt` helper and changes both existing callers.

The other three storage descriptor functions match their emitted closure and
remain unchanged:

- `ceph:ceph_update_snap_trace:0` for `CVE-2026-99304`;
- `ceph:parse_reply_info_lease:0` for `CVE-2026-99307`; and
- `ceph:ceph_mdsmap_decode:0` for `CVE-2026-99306`.

## Exact target symbol and function-entry evidence

The original packaged target modules were read directly from the target output;
they were not rebuilt. Compressed module SHA-256 values are:

| Module | SHA-256 |
| --- | --- |
| `net/ceph/libceph.ko.xz` | `fee72fdd27b0c85c4442375e1fac65414f506fd264d68a47a6eb44bec18d08e6` |
| `fs/ceph/ceph.ko.xz` | `53a9cd41364712d48019c6534ac9b71bf2b72028ef84267c97e5ba2ece5cbdce` |
| `fs/nfsd/nfsd.ko.xz` | `5ef55573a56f31d83820d0115240afdc5fd2622eba17f9ad3858c3d2c018e3b1` |

Each selected target has exactly one symbol of that name. Its 16-byte
`__pfx_` entry immediately precedes the function in the same text section,
establishing a patchable function entry and `sympos=0`:

| Object / function | `__pfx_` address and size | Function address | Exact-name count |
| --- | --- | --- | --- |
| `libceph:mon_dispatch` | `0x9240`, 16 | `0x9250` | 1 |
| `libceph:ceph_x_add_authorizer_challenge` | `0x26620`, 16 | `0x26630` | 1 |
| `libceph:ceph_x_decrypt` | `0x26bc0`, 16 | `0x26bd0` | 1 |
| `ceph:ceph_update_snap_trace` | `0x2f650`, 16 | `0x2f660` | 1 |
| `ceph:parse_reply_info_lease` | `0x35990`, 16 | `0x359a0` | 1 |
| `ceph:ceph_mdsmap_decode` | `0x445b0`, 16 | `0x445c0` | 1 |
| `nfsd:client_has_state` | `0x3dcc0`, 16 | `0x3dcd0` | 1 |

The original target contains zero exact symbols named `handle_command_ack`,
`__ceph_x_decrypt`, or `client_has_openowners`. These names therefore cannot
be target redirect entries.

The retained kpatch diff objects independently encode the corrected entries:

- `net/ceph/mon_client.o` has one 56-byte `.kpatch.funcs` record for
  `libceph` / `mon_dispatch`;
- `net/ceph/auth_x.o` has two 56-byte records, for `libceph` /
  `ceph_x_decrypt` and `libceph` / `ceph_x_add_authorizer_challenge`; and
- `fs/nfsd/nfs4state.o` has one record for `nfsd` / `client_has_state`.

The CephX output diff object contains the new `__ceph_x_decrypt` text but no
redirect record for it. Both changed callers have `R_X86_64_PC32` relocations
to that internal helper. This is consistent with new code carried by two
redirected existing callers, not a redirect to a nonexistent predecessor.

Retained original, patched, and output object SHA-256 values:

| Object | Original | Patched | Output diff object |
| --- | --- | --- | --- |
| `net/ceph/mon_client.o` | `55884ee1bc26280c0fa2433fc271cb02867a14cd6c9f9b8d7b7b4af0a2848054` | `e4da5d8eed0c2dd14f7b42b39450c679f27b04d7fb1708d126573e139bf75d12` | `a3a4bc925703af69b29e350bd98d3ceff2b33a0021a787683a8b9aff4fe20609` |
| `net/ceph/auth_x.o` | `688d51712477eeb56ed2c886c1eaf715097a543fdc28c5844e4287b5ea78100e` | `3e5989f614a38fd24ea2402b2225e4da5d0b7198b774abd2de1fedb738844e1a` | `ca08d3383aedd444085682fdb1230f2a7bf0207db2240968455e7b63feb46583` |
| `fs/nfsd/nfs4state.o` | `f8c04db168d3b4f3a04fb0de91d93b881d26ca64a1267355bc2ba8b8af403bb5` | `e1a19d15894e5dcead7d0171a437fb78a58ff04940cb36492b12c16a6d4f5f01` | `af93d3eb6fe62bcd3503969d47de179b05b8211a32811d56606891f32a23be38` |

## Descriptor result and quick checks

The corrected six-storage-fix union contains:

- 6 unique fix IDs, CVEs, patch IDs, and oracle IDs;
- 7 unique redirect tuples: 3 `ceph`, 3 `libceph`, and 1 `nfsd`;
- no retired source-helper tuple; and
- unchanged provenance and oracle ownership.

The canonical standalone descriptor union JSON has SHA-256
`b33769425036bc2a03a4359449d74e96501713f478878e84b0e90fac5b28d43a`.

Checks completed without evaluating the incomplete aggregate:

- `nix-instantiate --parse` passed for all three changed descriptors;
- `nixfmt --check` passed for all three using the accepted clean B4 toolchain;
- the six-fix ownership/oracle/function-union assertions passed;
- the shared-default tuple text matches the seven storage redirects and omits
  all retired names; and
- `git diff --check` passed for the three owned paths.

Current file SHA-256 values:

| Descriptor | SHA-256 |
| --- | --- |
| `ceph-monitor-command-ack-bounds.nix` | `61c52ad4f032cfa0729f754c449f4e80dba08bd0c03c90f2fc27ed4fbd213c55` |
| `cephx-decrypt-header-bounds.nix` | `dadc05eeaa3810ca1ca3542bb77b5dc1f03ac64d8b1d36d50cae79a7314f1388` |
| `nfsd-openowner-list-locking.nix` | `7576e157a859e0e2af9fdee05205249a72a644bcbcea6d42bfe37283bbac9f00` |

The three-path binary diff SHA-256 is
`76cf589d95a2200e7d054c1b5878c1680e9a627f8f2d54676392769aba4f2c7f`.

## Commit and hook receipt

- Parent: `be850f6b027d42a1816d5d1d865a821b67559fd5`.
- D13 commit: `756f2969b73578ee88c6c9c42c5331ca50cbf467` with subject
  `livepatches: align storage redirect metadata`.
- `git diff-tree` contains exactly the three owned descriptors. The committed
  parent-to-head binary diff retains SHA-256
  `76cf589d95a2200e7d054c1b5878c1680e9a627f8f2d54676392769aba4f2c7f`.
- The index was empty immediately after the commit. The D5 page, shared
  catalog, and `tc-action-release-ordering` files and the peer BPF descriptor
  edits remained present and unstaged.

Both mandatory hook invocations used the accepted clean B4 toolchain directly,
without attempting the known-incomplete current flake:

`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`

- `nix develop <toolchain> --command overcommit --run` passed RuboCop and
  Nixfmt.
- `nix develop <toolchain> --command git commit -F <temporary-message-file>`
  ran the full hooks. Nixfmt, single-line-subject, and trailing-period checks
  passed. The text-width hook emitted non-blocking warnings for body lines
  longer than 72 columns; every line remained within the workspace's required
  80-column limit, and the hook completed successfully.
- No hook bypass, amend, push, publication, or integration was performed.

## Required final producer gate

The later coherent producer and structured module inspection must still prove:

1. the final `.kpatch.funcs` inventory exactly matches the complete corrected
   batch expected-function set, including these seven storage redirects;
2. `__ceph_x_decrypt` is present only as new internal code, is absent from the
   redirect inventory, and both corrected callers resolve to it;
3. actual final-module imports and `.klp` relocations match the catalog's exact
   expected import and relocation sets, with no unexplained entry; and
4. the corrected semantic digest, module name, manifest, capture identities,
   and plan identities propagate consistently into qualification.

This retained diagnostic is not a completed artifact, closure, runtime, Ceph,
or NFSD operation claim. No build, aggregate evaluation, VM, deployment,
publication, integration, or lifecycle action was performed for D13.
