# Checkpoint 1 packaging handoff

SOURCE_READY for root dependency discovery; not commit-ready. Assembly source and
index are frozen by implementer4. No Nix evaluation/realization, product test,
hook, commit or ref mutation was run by this owner.

Worktree: `confctl-dependencies-assembly`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies-assembly`, unchanged
HEAD `b8a8f4bc8c0e156f284e0009c460270cd5247ceb`.

`source-ready.json` enumerates 19 owned staged paths and their hashes. Together
with root's 13 protected layout/docs paths the index contains 32 changed paths;
there are no unstaged or untracked assembly paths. Root's terminal-only comparison
test deferral remains exact HEAD in both index and worktree. The lock is unchanged.
The original fullcandidate worktree/index and shared acquisition cache were only
read; the cache remains available to imp0.

The real source was resolved with declared Go 1.26.5, offline, using ordinary
`go mod edit -go=1.26.0`, `go get github.com/charmbracelet/x/ansi@v0.11.9`,
`go mod tidy`, `go mod download -json all` and `go list -m -json all`.
The first tidy failure is retained: the original staged comparison test imported
x/sys. Root deferred that entire terminal-only delta, then tidy passed.

The exact selected graph is ANSI 0.11.9 plus bitset 1.24.6, displaywidth 0.11.0,
uax29/v2 2.7.0, go-colorful 1.4.1 and go-runewidth 0.0.27. Go's ordinary tidy
keeps ANSI direct and four root indirect requirements; bitset is selected through
ANSI's manifest. The completed sum file records all six modules. There is no
term, sys, client or replace. `module-graph-check.json` records the exact graph.

Package and docgen share the ordinary vendor hash and install all six unchanged
upstream licenses plus NOTICE. Root hook tools bind the real immutable source
and the separate proxyVendor output. Four helper filters include real manifests
and sums; all four and the checker retain null vendoring with module mode.
No local or trimmed module was introduced.

Quick evidence:

- `go-tidy-layout.json`, `go-download-layout.json`, `go-graph-layout.json`: native0.
- `helper-imports.json`: native0, 235 packages including test dependencies,
  zero external imports, empty task module cache, offline readonly module mode.
- `consumer-imports.json`: native0, 240 packages including tests; no package
  errors or imports beyond the approved graph. This is import selection, not
  compilation or product test execution.
- `format-parse-whitespace.json`: declared nixfmt/check and all 11 parses pass.
  Working and staged whitespace pass; final staged whitespace also passed after
  adding owned paths.
- `materialization.json`: exact upstream license bytes and reused Nix files.

Root's fresh watcher can run these finite dependency-only commands from tracking:

```sh
nix eval --impure --json --file evidence/dependency-layout-packaging-implementer4-v1/dependency-selectors-layout.nix identities
nix build --impure --file evidence/dependency-layout-packaging-implementer4-v1/dependency-selectors-layout.nix ordinaryFake --no-link --json
nix build --impure --file evidence/dependency-layout-packaging-implementer4-v1/dependency-selectors-layout.nix proxyFake --no-link --json
```

Both fakeHash mismatches are expected discovery failures, never package passes.
Replace the two explicit markers in `nix/go-dependency-hashes.nix` with the actual
independent vendor/proxy hashes, format and stage that file. Never commit fake
markers. Then select `ordinary`, `proxy` and `docgenOrdinary` from the same
expression with `nix build --impure --file ... ATTR --no-link --json`.
The expression asserts b8's locked nixpkgs, declared Go 1.26.5 and the exact
ANSI-only manifests. Those dependency attrs do not build products. Later product
attrs are `package`, `docgen`, `checker`, and `helpers.{carrier,rollback,builder,kexec}`.
The fixture products remain separate later checks.

Root owns actual hashes, affected quicks/hooks, commit and final branch review;
long product/installed/platform checks remain later. The pending generator
licensing/publication question does not affect this ANSI-only checkpoint.
Root-owned README/hooks/docgen prose already explains these bindings; no extra
product prose was edited by implementer4. Root can link this handoff into state
and the artifact catalog during its normal tracking update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
