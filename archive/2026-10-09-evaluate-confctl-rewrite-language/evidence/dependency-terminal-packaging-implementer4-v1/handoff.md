# Checkpoint 2 terminal packaging

SOURCE_READY for root dependency-only discovery. Implementer4 has frozen the
assembly source/index. This is not commit-ready: both independent hash markers
must be replaced with actual discovery results before committing.

Worktree: `confctl-dependencies-assembly`; branch
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies-assembly`.
HEAD remains layout checkpoint `cac5b7396f6608218ef7f2dc2a4579bea1153260`, tree
`e5153eb6611b6f089fe7793c664643b2dd577712`, parent unchanged b8.
`source-ready.json` lists the six owned staged paths/hashes and the 11 protected
terminal paths: 17 changed paths total, no unstaged or untracked assembly paths.
All protected disk/index bytes match root's `terminal-materialization.json`,
including terminal-only prompt test blob `46cea37a5eed8aa1969c8fa53f63b251c7c56bf1`.

Ordinary declared Go 1.26.5 commands, offline against the retained public cache:

```sh
go get golang.org/x/term@v0.47.0 golang.org/x/sys@v0.49.0
go mod tidy
go mod download -json all
go list -m -json all
```

All returned native0. `go-*.json` records exact executable, environment, elapsed
time and paired streams. The selected eight-module graph retains Go 1.26.0 and
all six ANSI graph versions; only term/sys enter. No client or replace is present.
All prior sum rows remain. `module-graph-check.json` records the graph/manifests.
The two added LICENSE files retain exact upstream BSD-3-Clause bytes; NOTICE
adds exactly their version/file entries. `license-materialization.json` binds
those copies. All checkpoint1 Nix/filter/proxy bindings, existing licenses and
the flake lock are unchanged except the common hash file's two fresh markers.

Quick source checks:

- `helper-imports.json`: native0, 235 packages including test dependencies;
  no external imports, empty task module cache, offline readonly mode.
- `consumer-imports.json`: native0, 242 packages including tests, no errors;
  imports only the approved ANSI/term/sys modules. These checks select imports;
  they do not compile or run product/native tests.
- `format-parse-whitespace.json`: declared nixfmt/check, both affected Nix parses,
  working/index whitespace pass. Final staged whitespace also passes, as recorded
  in `source-ready.json`.

`dependency-selectors-terminal.nix` selects only the assembly source and asserts
the exact checkpoint2 manifests, all eight modules, no client/replace, b8's
locked nixpkgs and declared Go 1.26.5. Root's fresh watcher can execute from tracking:

```sh
nix eval --impure --json --file evidence/dependency-terminal-packaging-implementer4-v1/dependency-selectors-terminal.nix identities
nix build --impure --file evidence/dependency-terminal-packaging-implementer4-v1/dependency-selectors-terminal.nix ordinaryFake --no-link --json
nix build --impure --file evidence/dependency-terminal-packaging-implementer4-v1/dependency-selectors-terminal.nix proxyFake --no-link --json
```

The two fakeHash mismatches are expected discovery failures, not package passes.
Root substitutes the actual ordinary/proxy results into
`nix/go-dependency-hashes.nix`, formats/stages it, then realizes `ordinary`,
`proxy` and `docgenOrdinary` with the same `nix build --impure --file ... ATTR
--no-link --json` route. Those five dependency attrs select no product build.
The inherited product attrs remain for later review-owned acceptance only.

No Nix evaluation/realization, Go product/native test, hook, signing, commit,
ref or publication action was run here. Original full WIP/index was untouched;
the shared acquisition cache is retained for imp0, with no cleanup.
Root owns actual hashes, quicks/hooks/commit and later final branch review/long
acceptance. Generator review and the pending licensing answer remain checkpoint3
gates, not an authorization to add client/API source here. Existing terminal/UI
documentation was preserved; no additional product prose was needed for this
graph-only packaging change. Root can link this handoff into state/artifacts.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
