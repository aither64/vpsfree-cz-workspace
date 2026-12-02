# D9 supplied-stack oracle compatibility evidence

## Scope and source state

- Owner: `implementer2`; D9 was the only executing package.
- vpsAdminOS parent and intended commit parent:
  `93b226b6984713c7853298cbd51f9ea2576183af`.
- The change is qualification-only. It does not edit a descriptor, payload,
  producer input, catalog, capture framework, target page, or operation body.
- The repository index remained untouched while this evidence was prepared.
- D5's target-page and `tc-action-release-ordering` edits and its untracked
  batch catalog files remained outside D9 ownership.

The nine owned paths are:

1. `os/livepatches/batches/6.12.113/2/qualification/helpers/mount-expiry-locked-mount.nix`
2. `os/livepatches/batches/6.12.113/2/qualification/validators/mount-expiry-locked-mount.sh`
3. `os/livepatches/batches/6.12.113/2/qualification/helpers/bpf-atomic-fetch-precision.nix`
4. `os/livepatches/batches/6.12.113/2/qualification/validators/bpf-atomic-fetch-precision.sh`
5. `os/livepatches/batches/6.12.113/2/qualification/helpers/ceph-operation-safety.nix`
6. `os/livepatches/batches/6.12.113/2/qualification/helpers/nfsd-openowner-operation-safety.nix`
7. `os/livepatches/batches/6.12.113/2/qualification/validators/storage-operation-common.sh`
8. `os/livepatches/batches/6.12.113/2/qualification/helpers/network-backlog-unregister-serialization.nix`
9. `os/livepatches/batches/6.12.113/2/qualification/validators/network-backlog-unregister-serialization.sh`

No connected path correction or ownership expansion was required. Existing
thin wrappers remain the public fix-specific entrypoints and still supply their
original fix, oracle, adapter, validator, operation, and receipt identities.

## Implemented contract

Each family now consumes its row-selected exact plan and capture set rather
than assuming a two-member set. The shared policy:

- requires a nonempty contiguous sequence starting at `6.12.113.1`, with the
  authored `.2` fix present as member 2, and accepts either the former two
  members or the intended four members without fixing a global member count;
- binds the set ID and tip to the last member and validates every ordinal,
  predecessor, target kernel, capture release, source revision, flake lock,
  identity key set, and artifact checksum;
- loads members root-to-tip and waits at every boundary for `enabled=1`,
  `transition=0`, `replace=0`, and the exact published release;
- keeps the fix-local ordinary operation running and checks it after every
  later-member load and after every reverse boundary;
- disables and removes members tip-first, requires the completed-disable state
  before removal, and verifies the exact exposed predecessor after removal;
- emits and validates the supplied tip, member sequence, identities, forward
  boundaries, and reverse boundaries in the marker and validator receipt; and
- retains fixed AMD and Intel/KVM row expectations because those are platform
  expectations, not global plan/member/oracle counts.

Sequential convergence makes the `.3` lifetime stage complete before any `.4`
lookup stage is inserted. Reverse iteration removes and converges `.4` before
`.3` is disabled. No force, retry shortcut, or relaxed refusal was introduced.

## Literal connected-entrypoint inventory

There are exactly 33 connected fix entrypoints.

### CORE (13)

1. `asymmetric-key-missing-id`
2. `coredump-parked-task-lifetime`
3. `io-cq-overflow-wait-progress`
4. `io-uring-cancel-local-work`
5. `io-uring-cancel-task-work`
6. `io-waitid-request-ownership`
7. `io-wq-exit-signal`
8. `mount-expiry-locked-mount`
9. `pidns-livepatch-reaper-progress`
10. `pivot-root-mount-parent-lifetime`
11. `propagated-mount-busy-unmount`
12. `recursive-bind-namespace-loop`
13. `request-key-auth-payload-lifetime`

### BPF (4)

1. `bpf-atomic-fetch-precision`
2. `bpf-callback-frame-precision`
3. `bpf-legacy-load-subprog-precision`
4. `bpf-null-call-argument-precision`

### Ceph (5)

1. `ceph-dentry-lease-record-bounds`
2. `ceph-mdsmap-rank-bounds`
3. `ceph-monitor-command-ack-bounds`
4. `ceph-snap-trace-count-bounds`
5. `cephx-decrypt-header-bounds`

### NFSD (1)

1. `nfsd-openowner-list-locking`

### NETWORK (10)

1. `bridge-multicast-port-group-teardown`
2. `conntrack-nonclosing-rst-timeout`
3. `ip-gso-recursion-depth`
4. `ipv4-fib-rebalance-zero-weight`
5. `ipv4-route-cwnd-zero`
6. `ipv6-multicast-unresolved-dst-lifetime`
7. `network-backlog-unregister-serialization`
8. `sctp-address-work-teardown`
9. `skb-zerocopy-shared-frag`
10. `tc-action-release-ordering`

The disposable exact mapping of family, fix ID, oracle ID, adapter, and
validator contained 33 unique rows with SHA-256
`e0740d0413a13e4f0286a62ecf04e2e1e16c8a7a6cfa5bc0d2222b886f45e3e7`.

## Focused verification

### Syntax, formatting, and path boundary

- `bash -n` passed for all 33 fix-specific validator entrypoints, including
  the four changed shared validators.
- `nix-instantiate --parse` passed for all five changed helpers.
- `nixfmt --check` passed for all five helpers using the clean declared
  vpsAdminOS toolchain flake at
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`.
- `git diff --check` passed for all nine owned paths.
- `git diff --name-only -- .../qualification` contained exactly the nine owned
  paths; `git diff --cached --name-only` was empty.
- The intended nine-path diff SHA-256 is
  `35bf64b8735609bf6dc089c8c1d5d81eadbaea9cfedd02d52bf262cc9503112b`.

### Actual-source 2/4-member fixtures

A disposable harness imported each real Nix adapter entrypoint, rendered its
actual Ruby oracle script, syntax-checked it, ran it against a command-recording
machine double and exact synthetic plan/capture, then passed its emitted marker
through the real fix-specific validator wrapper.

- Initial set: 13 CORE + 4 BPF + 5 Ceph + 1 NFSD + the direct network profile,
  each with 2 and 4 members: 48 accepted receipts.
- Network-wrapper completion: the remaining nine fixed network profiles, each
  with 2 and 4 members: 18 accepted receipts.
- Total: 33 entrypoints and 66 accepted rendered helper/validator runs.
- All 66 command traces exactly matched insertion `1..tip`, followed by
  completed-disable/removal `tip..1`; this includes `.3` convergence before
  `.4` insertion and `.4` removal before `.3` disable.
- The post-format scripts for the initial 24 entrypoints were byte-identical to
  their passing rendered scripts. All nine added network-wrapper runs used the
  formatted source directly.

The first disposable harness attempt exposed only a harness RSpec binding
error. The harness was corrected before evidence collection; no product-source
failure or relaxation resulted.

### Refusal cases

The direct CORE, BPF, Ceph, NFSD, and network family entrypoints each rejected:

1. a missing captured member;
2. an extra captured member;
3. reordered captured members;
4. a member bound to the wrong source revision; and
5. a row bound to a different adapter/profile.

All 25 cases exited nonzero and emitted no result receipt. The limited
five-family negative matrix is intentional; the fixed wrappers inherit the
same tested common policy and retain their own positive profile/receipt binding.

### Operation-tool identity

The parent versions of all five helpers were read from
`93b226b6984713c7853298cbd51f9ea2576183af`. Under that exact head's locked
Nixpkgs input, the complete `environment.systemPackages` derivation/output/name
arrays from the parent and current helper were byte-identical for every family.
This proves the operation bodies and their built output identities did not
change; only the oracle/validator policy changed.

Package-list receipt hashes:

| Family | SHA-256 of identical parent/current package array |
| --- | --- |
| CORE | `9a25725cfb8d02cdfdae23d336438ab9be76d2ad86287c3720b7c9023bca5a50` |
| BPF | `820bdc34584f4729526eb96707eaba77d150ecc6b36611def43bd2485f4d2756` |
| Ceph | `5d9c5b9a55187e7628f631d29d71f4bc1565f3ef9de132a34f1ebc6993ff524a` |
| NFSD | `09ec6f49c433883e71c6518a9077e3bbca2c9c70d077fb7215bbd042ea6493eb` |
| NETWORK | `cc408b8204ad532f6231ba5ba2c63d13a09d32fb08abe916b1ad019dc4d35232` |

The custom output identities include the three CORE runner/operation outputs
and the BPF, Ceph, NFSD, and network operation outputs. Their ordered output
path list has SHA-256
`15b80fceee84a0235e1bfde70d5adba84349bb16f6d7c96671ac2e066feb6039`.
No producer, module, kernel, aggregate, or VM build was started.

## File hashes

| Path under vpsAdminOS | SHA-256 |
| --- | --- |
| `os/livepatches/batches/6.12.113/2/qualification/helpers/mount-expiry-locked-mount.nix` | `acc5b2c991055b7b7b84e41a977339146c78b20563c59214690be944f9c40d35` |
| `os/livepatches/batches/6.12.113/2/qualification/validators/mount-expiry-locked-mount.sh` | `2753afa2b3ecd62af50d2db2d2da8e96f3086f936dd56fe25652b9f4261f16d7` |
| `os/livepatches/batches/6.12.113/2/qualification/helpers/bpf-atomic-fetch-precision.nix` | `1425e45232abe156835f6dd3505d59a2d151d8cc026411e0569e958d32c32a57` |
| `os/livepatches/batches/6.12.113/2/qualification/validators/bpf-atomic-fetch-precision.sh` | `4258f6709be02c65889caddff3a284bd5a1ae0889f9a4095ce49fa6ce415854e` |
| `os/livepatches/batches/6.12.113/2/qualification/helpers/ceph-operation-safety.nix` | `2a1a6c2ad333eb903325938b0e5f8d62d663115ec79a07402c932992525fe0cd` |
| `os/livepatches/batches/6.12.113/2/qualification/helpers/nfsd-openowner-operation-safety.nix` | `112f3207d3fdf4b1c2078953f73445f76bbbac4c5796d2b10c466d2de9ae8089` |
| `os/livepatches/batches/6.12.113/2/qualification/validators/storage-operation-common.sh` | `f6181907f890317fe529b6be356bee62946889011b9d1caa8cbe61c6968f7e0c` |
| `os/livepatches/batches/6.12.113/2/qualification/helpers/network-backlog-unregister-serialization.nix` | `1065b3f0940b2b99906fd4e74250b9a6ec2274339ddd23469b35bfebe367c30c` |
| `os/livepatches/batches/6.12.113/2/qualification/validators/network-backlog-unregister-serialization.sh` | `9c560450c53ca7d6a7b34b85e8660d2fbf92433b424cbd01710bac5123f19706` |

## Commit and hook receipt

- Parent: `93b226b6984713c7853298cbd51f9ea2576183af`.
- D9 commit: `be850f6b027d42a1816d5d1d865a821b67559fd5` with subject
  `livepatches: validate supplied qualification stacks`.
- `git diff-tree` lists exactly the nine owned paths above. The committed
  parent-to-head binary diff retains SHA-256
  `35bf64b8735609bf6dc089c8c1d5d81eadbaea9cfedd02d52bf262cc9503112b`.
- The index was empty immediately after the commit. The unrelated D5 target
  page and `tc-action-release-ordering` changes and its three untracked batch
  catalog files remained present and unstaged.

The exact current-parent clean flake was tried first as a hook toolchain source.
It stopped before entering the development shell because the committed D8
flake imports the intentionally not-yet-committed batch `default.nix`. It did
not run a hook or change the index and was not repeated.

The mandatory hooks then used the previously accepted clean B4 toolchain:

`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`

- `nix develop <toolchain> --command overcommit --run` passed RuboCop and
  Nixfmt.
- `nix develop <toolchain> --command git commit -F <temporary-message-file>`
  ran the full hooks. Nixfmt, single-line-subject, and trailing-period checks
  passed. The text-width hook emitted non-blocking warnings for body lines
  longer than 72 columns; every commit-message line remained within the
  workspace's required 80-column limit, and the hook completed successfully.
- No hook bypass, amend, push, publication, or integration was performed.

## Remaining central evidence

D9 does not claim runtime qualification. D6/central assembly still owns the
complete final `.1` through `.4` plan/capture, target-bound producer inspection,
artifact closure, aggregate qualification check, and later AMD/Intel campaign.
Packaged Ceph and NFSD daemon/VM operation and exact target closure remain named
central gaps. No deployment, publication, default integration, advisory write,
or lifecycle action was performed.
