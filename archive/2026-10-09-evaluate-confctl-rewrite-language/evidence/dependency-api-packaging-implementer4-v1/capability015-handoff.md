# Capability 15 filtered helper dependencies

SOURCE_READY at assembly HEAD `ba3b9533a54890cebe877cd7d9bb25c085464ffa`,
tree `4497d25222eb6f2f25720ee8e14c60386ecf4b80`. Only the four assigned helper
producers changed; owned source is frozen and unstaged.

Each filter now retains the real `go.mod` and `go.sum`; each producer keeps
`vendorHash = null` and enables `proxyVendor = true`. Carrier's dependency
comment now describes its filtered imports rather than claiming the root
manifest has no dependencies. Every complete file equals immutable573:

| Producer | Bytes | Git blob |
| --- | ---: | --- |
| `nix/helpers/auto-rollback.nix` | 1015 | `976a8436b89dfa7d10ee5e64200b56740e4e022b` |
| `nix/helpers/build-netboot-server.nix` | 1094 | `56494934f2f958e69af3517493137e5fcccb56ac` |
| `nix/helpers/kexec-netboot.nix` | 1250 | `7c6dc1e0092b1506a307ccdb5f3d63ed12e45aa7` |
| `nix/modules/confctl/carrier/package.nix` | 889 | `d3db528145ed63a918e66fb6265682e041628012` |

Mechanical reversal of only these dependency-filter hunks restores each exact
current HEAD15 file. Source scope, checks, entrypoints, ldflags, wrappers and
the auto-rollback direct-file output remain unchanged. Full pre/post/donor
SHA256/blob/byte facts and reversal guards are in `capability015-preimage.json`
and `capability015-source-ready.json`; the owned full-index patch and native
receipt are `capability015-owned.diff` and `capability015-diff-receipt.json`.

All 876 index rows are unchanged, SHA256
`1baf6194e603f35213ff9f371e8f6371838b5c75f3c04a6f2e6c1a28c89cb5a9`.
All manifests, license/NOTICE files, common hash, prototype, docgen and lockfile
are unchanged, as is the complete unrelated working diff. No other application
path changed. Verified session/current/env/native/thread/live roster67 retains
implementer4 Sol/xhigh/workspace_write.

Declared nixfmt formatting/check pass (0/0.069s and 0/0.079s). All four source
parses and the selector parse pass (0/0.086–0.095s); owned working/staged
whitespace pass (0/0.015s and 0/0.010s). Distinct `capability015-*` paired raw
streams and receipts preserve argv, environment, native status and duration.

Root's prospective identity evaluation, from the tracking directory:

```sh
nix eval --impure --file evidence/dependency-api-packaging-implementer4-v1/capability015-helper-selector.nix identities --json
```

The bounded selector uses the actual b8 locked caller and declared Go1.26.5,
asserts exact final manifests and all four producer hashes, and reuses the
existing confined `tests/delivery/packages.nix` arguments. For carrier, builder
and kexec it exposes filtered source/derivation identities and asserts null
goModules/vendorHash with proxyVendor enabled. Auto-rollback retains its public
direct-file wrapper; `identities.rollback.goProducerDerivations` exposes the
existing internal Go derivation context for root's separate derivation
inspection. No source interface or abstraction was added to expose it.
The selector has no normal package, root proxy, checker or product-build attrs.
It has only been parsed; none of these evaluated identities is claimed yet.

No staging, hooks/signing, commit/ref/rebase operation, network, build/evaluation,
runtime/test, cache or source snapshot was performed. Exact source equality and
static checks do not establish compilation, import-closure or installed helper
acceptance. Root owns identity evaluation, compile/finite helper checks, prose
if needed, normal staging/hooks/commit and rebase continuation. Root can link
this evidence in its normal state/artifact update. Original WIP, old refs and
other worktrees remain untouched.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
