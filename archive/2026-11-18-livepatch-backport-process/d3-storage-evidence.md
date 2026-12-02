# D3 storage livepatch authoring evidence

Status: committed locally as vpsAdminOS
`a172016a56c33c90fa010b89369006a1e991be48`; publication is held for coherent
D5 catalog assembly. This record covers only the six approved storage/service
fixes assigned to D3. It does not establish fleet exposure, artifact closure,
qualification, deployment or activation.

## Frozen boundary

- vpsAdminOS application ancestor:
  `f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`, the published B4 documentation
  head released by the lead after remote equality was established. It
  supersedes the initial `805b72da52ddd8e01e4ef38af449c472d72deccf`
  authoring base; no reset or rebase of the disjoint D3 files was needed.
- Linux target: `1dfea587406b7dd79973831d1677fb2418e5e9aa`
- Accepted D0 design SHA-256:
  `c7d656798115d34fc385d90b7634b48b800c3526e420030db94c735958f78db3`
- Approved source membership: exactly CVE-2026-52956, CVE-2026-99296,
  CVE-2026-99304, CVE-2026-99306, CVE-2026-99307 and CVE-2026-99310.
- No CIFS fix, native-only storage fix or additional source prerequisite is
  part of this package.

The exact source and configuration review remains in `candidates-storage.md`.
Ceph/NFSD source reachability depends on the recorded capability, seccomp and
LSM profile or on an independently established host service. Authoring these
files does not establish that such a profile or service exists on the fleet.

## Canonical source and payload ledger

The order below is the stable `linux-6.12.y` commit order and the proposed
assembler order for the D3 patch subset. Every payload is byte-identical to
`git format-patch -1 --stdout <stable-commit>` from the canonical local stable
source objects.

| Order | Fix / CVE | Stable and upstream source | Payload identity |
| ---: | --- | --- | --- |
| 1 | `cephx-decrypt-header-bounds` / CVE-2026-52956 | stable `ebc7eddf6225b87e3aae720875f9dd40cb6b1cef`; upstream `821365487aa58d06bda65c676ba215d506ba9768`; first stable 6.12.114 | SHA-256 `58a6b040ddf71e0adaa0b9445c7d97b566950904b0caef63818f6445d2e6e85f`; blob `7f1dde315d131f702f2a7704bf8881965f4e67c5`; stable patch ID `ef697f45a3a1c7001a588c62fcdb1d57ee46b621` |
| 2 | `ceph-monitor-command-ack-bounds` / CVE-2026-99296 | stable `c6696ac94c8c3ad79a9fa57fc334af2dc1a1f72e`; upstream `62b41a16d8603d4d809fda212f15c3e9c783a82b`; first stable 6.12.117 | SHA-256 `a30f8e046613bb95efdc286c57c63ef855bbea52fc3327afd2b99ce70f4debbe`; blob `510e2fb2d4860aca01b2c72fed9497b4249cac33`; stable patch ID `e262788ba5e395bf12ad7ea6f499b0ed9cffbf1f` |
| 3 | `nfsd-openowner-list-locking` / CVE-2026-99310 | stable `202b7a6c462daa55a9f4b01f0a25eca2b8d5f2e3`; upstream `5336899b5491eaa2ac22c2925d87daab2b140eb3`; first stable 6.12.117 | SHA-256 `868b1e2591502ea152789552268a73ed01f724f205aa06932dffe8b3b5d96c20`; blob `4e9d21822b8e60c8429394424d2ef28fdc72a8fc`; stable patch ID `165dc056482484353ca6724f508ecf14dbbbadad` |
| 4 | `ceph-mdsmap-rank-bounds` / CVE-2026-99306 | stable `7931e6798f419bda9ac8cf0c095323eff90a7f52`; upstream `c1742590d2b2fc5fb217e1a9b520108f1fe282e5`; first stable 6.12.117 | SHA-256 `b997cbefb02554a97d1599e85175647b9734ff289cedb2022425e389111f6825`; blob `74df8e75cd714513fbde5f35a15ac50d24864801`; stable patch ID `e7661645acfa51123c661148e23e1f89e429f661` |
| 5 | `ceph-dentry-lease-record-bounds` / CVE-2026-99307 | stable `380bc69a0dbc50549cb196da40409aed69c84cfc`; upstream `7286b2ffe04d4b39b4e9884f714792589d94f316`; first stable 6.12.117 | SHA-256 `30eb373c97b15bd0dc8b7995eb3b034af691101eaba9a8161ade7ea825584962`; blob `85f9abb015cabf85c455f88be70cdf6257d78f06`; stable patch ID `0a14e8012040845d6d356250c50a64d0a258f808` |
| 6 | `ceph-snap-trace-count-bounds` / CVE-2026-99304 | stable `bf8f13872959af1d87e36b7d27096a09fdcf6e47`; upstream `b3bf89767e3ca9506f1c7167cac97c41ec254d42`; first stable 6.12.117 | SHA-256 `e63abddb239667629b662765c3d7d10e355b21af2da8ea53e7e163da3f485030`; blob `1d803437312e94c9d8ecbefd7bab4a3458310aa9`; stable patch ID `1bd6a24f7268c0aa18ce39565f257f4c71faabee` |

The six canonical patches apply in this order to the exact target with zero
fuzz. No adaptation or Linux topic ref is needed. The check used a temporary
tree archived from the exact target and retained no source-tree authority.

## Source transition and provisional closure

All six changes are function-local. They add no persistent field, callback,
wire format or ownership state. The Ceph changes add per-message validation;
the NFSD change takes the existing client lock only while walking the existing
openowner list. Source-level forward and reverse transitions therefore create
no patched-only persistent state. Runtime convergence and reversal still need
the generic exact-artifact qualification.

| Fix | Changed source function | Provisional object/function risk |
| --- | --- | --- |
| `cephx-decrypt-header-bounds` | `__ceph_x_decrypt()` | static helper in `libceph`; producer may emit a clone or caller closure |
| `ceph-monitor-command-ack-bounds` | `handle_command_ack()` | static callback in `libceph`; producer decides emitted callback/caller identity |
| `ceph-snap-trace-count-bounds` | `ceph_update_snap_trace()` | expected `ceph` module function |
| `ceph-mdsmap-rank-bounds` | `ceph_mdsmap_decode()` | expected `ceph` module function |
| `ceph-dentry-lease-record-bounds` | `parse_reply_info_lease()` | static helper may inline into trace/dir reply parsers |
| `nfsd-openowner-list-locking` | `client_has_openowners()` | static helper may inline into `client_has_state()` / `nfsd4_exchange_id()` |

Exact object names, functions, symbol positions, imports, relocations and
changed-object closure remain provisional until the central target-bound
producer inspects the final ordered batch. None of these functions overlaps the
three replacements owned by release `6.12.113.1`; whole-stack qualification is
still required.

## Qualification ownership

Each fix owns one stable operation-safety oracle and one exact validator
identity. The five Ceph profiles share only the local CephFS operation helper;
the helper dispatches the normal operation appropriate to the selected oracle.
NFSD uses its own NFSv4 server/client helper. These profiles must exercise
normal mount/authentication, metadata and data operation around forward and
reverse transitions. They must not send malformed protocol records or reproduce
the reported defect. The Ceph helper continuously verifies its seed contents
and performs bounded shutdown of its local monitor, OSD and MDS daemons. Each
fix has a distinct validator wrapper, so a shared helper does not blur fix or
oracle identity.

## Focused verification

The following quick checks passed at the released application ancestor:

- stable ancestry/order and the one-file source ownership of all six commits;
- byte-for-byte canonical `git format-patch` comparison, the recorded SHA-256,
  Git blob and stable patch ID for every payload, and ordered clean application
  to the six affected files from exact target
  `1dfea587406b7dd79973831d1677fb2418e5e9aa` with no offset, fuzz or warning;
- Nix parsing of every owned descriptor, oracle and helper, `bash -n` for all
  owned validators, and exact six-fix `validateOracleClosure` evaluation;
- Nix realization and `bash -n` of the generated Ceph and NFSD operation tools;
- a positive synthetic contract fixture through each of the six exact
  validators, including plan/capture identity, two-platform row count, marker
  binding and accepted result output;
- `nixfmt --check`, the repository patch-file whitespace attributes,
  non-payload trailing-whitespace checks and validator modes.
- mandatory RuboCop and Nixfmt pre-commit hooks from the clean-B4 toolchain;
  the commit hook rerun also passed Nixfmt and the commit-message hooks.

The hook toolchain was evaluated from
`git+file:///home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git?rev=f44b7c0bc72adaa0b2ddb16b2300fb30b59c378c`
while Git and Overcommit operated in the actual current worktree. Its verified
source was `/nix/store/mbsjk7krc9axlg0riy1m6lwxnp3piysf-source` and default
dev-shell derivation was
`/nix/store/ckjp6v1vwv7jf84jx9hbrl7d6ryw6bhc-vpsadminos.drv`. This avoided the
known incomplete dirty-catalog evaluation and ambient Overcommit 0.71 mismatch
without bypassing hooks.

An initial full-tree application replay exceeded its inline yield. A fresh
Luna/low watcher confirmed that the process exited and that its final snap patch
applied cleanly, but correctly reported the lost parent exit status as
incomplete. The smaller affected-file replay above then completed with an
authoritative successful exit and covers the same canonical payloads and exact
target contents.

The shared `default.nix`, `series.nix` and `qualification/default.nix` do not
exist yet by design and belong to D5. Full catalog normalization, target-bound
producer inspection, emitted closure, module capture and VM execution therefore
remain central assembly evidence. The helper evaluates against packaged Ceph
20.2.4, but the local Ceph daemon/bootstrap and memstore path has not been run in
a VM; D5 must validate it before accepting the operation-safety rows. No native
kernel, producer or VM build was run by D3.

Full target-bound producer inspection, module capture, AMD/Intel campaign,
older-boot compatibility and whole-stack forward/reverse remain central D5
evidence and are not claimed here.
