# Final API dependency composition

SOURCE_READY for root dependency discovery. Assembly source/index is frozen.
Discovery hashes are pending; compilation, product/native/race/PTY tests, hooks
and commit readiness are not established by this handoff.

Worktree: `confctl-dependencies-assembly`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies-assembly`.
HEAD remains `e02b86fabb0d3caa6a845e18bdf6760c17eb2ffd`. Five owned paths are
staged: go.mod, go.sum, dependency NOTICE, the public client's exact MIT LICENSE,
and the common dependency hash file. Together with the 14 protected API paths
and protected workflow delta there are 20 staged changed paths, no unstaged or
untracked assembly paths. Protected source/index bytes and every other index
entry remain unchanged. `final-source-ready.json` enumerates owned bytes/hashes.

The authoritative public receipt is
`evidence/dependency-custom-root-v1/public-client-module.json`:

```text
github.com/vpsfreecz/vpsadmin-go-client v0.0.0-20261016074816-30686062fc4a
Sum: h1:D8FR4TEIwTCeFVL48qrPQeUhXs6DytWxQ6BZE7CGJzI=
GoModSum: h1:n7aZvL8Z1XGeKF6lDkdmsfGdBOh8SiKxl07FXjpGygw=
Origin: 30686062fc4ae013dc93b8ec6cc1562ee6c368ac
LICENSE sha256: f939723fecd8c53183fabc2f81d85f4192d72b653e32cceb4286e30939d8e8e3
```

Root's release supplies completed final review/publication and the explicit MIT
grant, including generated code. Earlier workflow handoff and design statuses
remain historical; their then-pending licensing/publication statements were not
rewritten. The selected client retains Go 1.16; core retains Go 1.26.0.

Ordinary declared Go 1.26.5 was run offline against root's public acquisition in
the retained shared cache. Exact executable/env/paired raw streams/native status
and duration are recorded as `final-go-{get,tidy,download,graph,manifest}.*`:

| Command | Native status | Seconds |
| --- | --- | --- |
| get exact public client version | 0 | 0.110 |
| mod tidy | 0 | 0.179 |
| mod download -json all | 0 | 0.028 |
| list -m -json all | 0 | 0.021 |
| mod edit -json (read only) | 0 | 0.016 |

`final-module-graph-check.json` confirms exactly the previous eight selected
modules plus this client, unchanged prior versions/sums and no replace. Only the
two actual client sum rows enter. No old client or incidental update is present.
The license copy and NOTICE entry are bound by `final-client-license.json`.
Existing package/docgen license-copy phases will include it without another
binding edit; installed content has not been built or checked here.

Finite source quicks passed:

- `final-helper-imports.*`: native0/0.541s, 235 packages including tests, zero
  external imports with the existing empty offline helper cache and readonly
  module mode. All five filtered stdlib bindings remain unchanged.
- `final-consumer-imports.*`: native0/0.654s, 246 packages including tests,
  no package errors or imports beyond the selected graph. Import selection
  does not compile or run consumers.
- `final-nixfmt*`, `final-nixparse-{1,2,3}.*`: formatting/check and all three
  affected Nix parses returned 0. `final-whitespace-*` records working/staged
  whitespace 0, including the final staged check. Raw paired streams, status
  and duration are retained for each command.

The existing ordinary vendor/docgen shared binding, independent file proxy,
root shell/hook descriptor, real filtered manifests, null helper/checker
vendoring and readonly/module-mode distinction are preserved. Lockfile and
all unrelated packaging sources are unchanged. Original full WIP and retained
shared cache were not edited or cleaned. Existing task cache paths were reused;
no new temporary/cache roots or source snapshots were created.

Root's fresh watcher can run these dependency-only selections from tracking:

```sh
nix eval --impure --json --file evidence/dependency-api-packaging-implementer4-v1/dependency-selectors-api.nix identities
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/dependency-selectors-api.nix ordinaryFake --no-link --json
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/dependency-selectors-api.nix proxyFake --no-link --json
```

The selector asserts assembly, exact final manifests, b8's locked caller,
Go 1.26.5, the nine selected versions and no replace. Both fakeHash mismatches
are expected discovery failures, not package passes. Root must replace both
markers in `nix/go-dependency-hashes.nix` with the independent actual results,
format/stage that file, then select `ordinary`, `proxy` and `docgenOrdinary`
with the same `nix build --impure --file ... ATTR --no-link --json` route.
No fake marker may enter a commit.

`dependency-selectors-api.nix` has dependency outputs and identity metadata only.
Later product attrs are separate in `product-selectors-api.nix`, under the same
manifest/caller assertions; no product selection was evaluated or built here.
Root owns discovery/realization, compilation, owning tests/hooks, normal commit,
final whole-branch review and longer acceptance. The original workflow receipts
and all prior failures remain intact. Existing design/source docs explain the
adoption; no additional product prose was needed for this final graph binding.
Root can link this handoff into its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
