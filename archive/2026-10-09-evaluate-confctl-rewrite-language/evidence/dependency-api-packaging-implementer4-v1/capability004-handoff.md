# Capability 4 direct sys classification

SOURCE_READY; owned source is frozen at edit-stop HEAD
`4a2953296e4a8ad3808e32146890e73024e4244c`, tree
`84741ad87492da9cbf46b3a00136c73fc6d1b461`. Only go.mod changed: ordinary
offline tidy removed sys's `// indirect` annotation after observing imp0's real
production unix imports. go.sum is byte-exact to owner3. No dependency version,
Go minimum, license, NOTICE, package, proxy or hash change was made.

The exact graph remains term v0.47.0 and sys v0.49.0, now both direct, with
Go1.26.0 and the same four sum rows. `capability004-reached-import.json` records
the actual reached imports before tidy. The declared environment was taken from
`core-checkpoint-tools.py` without invoking its obsolete `__main__` or mutation
helpers, with bytecode writes disabled. Existing caches were retained.

Ordinary declared Go1.26.5/offline commands all returned native0: tidy 0.140s,
module graph 0.020s and read-only manifest JSON 0.015s. Exact argv/environment,
paired raw streams/status/duration are `capability004-go-*`. Graph/manifest
assertions confirm no new dependency or replace. Declared nixfmt/check, selector
parse and working/staged whitespace returned0 with corresponding raw receipts.

`capability004-preimage.json` and `capability004-source-ready.json` bind pre/post
hashes and exact unchanged packaging/licenses/hash fields. The post-tidy hashes:

```text
go.mod aa1f29997067dc4275b82a25cc8edac364c935b6fe76d4ac31fa81a197551ad0
go.sum ed3c92851137407c52cd1cd342d994a2f2da7f882ab99ca980abebe301e875b5
```

`capability004-owned-diff.diff` is the complete full-index owned delta;
`capability004-index-diff.diff` is empty. The full index remains unchanged at
SHA256 `13c62cb7221db9a0ac2781edd175ff56e1b202fd079fd68d137595d5cee2e5a6`.
Imp0's source was only observed. No staging, commit, hook/sign, rebase
continuation, ref, Nix evaluation/realization, build, test or network action ran.
Original author WIP and other worktrees/refs were untouched.

The existing ordinary hash remains exactly
`sha256-5NFjKo59hfV0Y+2pQ+1URJHrIZu6DsuABrA93Q3v7gY=`. Its validity for this
new consumer snapshot is **pending actual root realization**, not inferred here.
Root's fresh watcher can select only the dependency output:

```sh
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/capability004-dependency-selector.nix ordinary --no-link --json
```

The bounded selector uses the actual b8 locked caller/Go1.26.5, exact post-tidy
manifest hashes and existing prototype.goModules/shared ordinary hash. It
exposes metadata through `identities`, with no product selection or guessed
hash. Root owns realization, compilation/checks, staging/commit/hooks and rebase
continuation. No product prose change was needed for an annotation-only manifest
change; root can link this record in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
