# Capability 6 generated-client dependency preparation

SOURCE_READY; six owned working paths are frozen at edit-stop HEAD
`e931434a0ad5dca7baa66c6d97171e5201f22f0f`, tree
`78b7e2bca7373bf5a9d9a50bd1dca7c9cfc3f779`. Nothing was staged or continued.
The complete index remains unchanged at SHA256
`4c4779347b1ede3716529085b77f1f00426d74ced4521a5a4b35e7fb231702dd`;
`capability006-index.diff` is empty. Imp3's source and other owners' working/index
rows were preserved. Original WIP and accepted worktrees/refs were untouched.

Before every Go preparation command, actual production generated-client imports
were observed in imp3's auth/vpsadmin sources. `capability006-reached-import.json`
records that reached dependency. Declared Go1.26.5 and existing offline caches
were used through `core-checkpoint-tools.py` ENV only; its obsolete `__main__`
and mutation helpers were not invoked, and bytecode writes were disabled.

Ordinary offline exact-client get (0/0.022s), tidy (0/0.161s), download all
(0/0.030s), manifest reads, Go mod formatting and final graph (0/0.018s) passed.
`capability006-go-*` retains exact argv/environment and paired raw streams,
native status and duration. Only the published client enters:

```text
github.com/vpsfreecz/vpsadmin-go-client v0.0.0-20261016074816-30686062fc4a
Sum h1:D8FR4TEIwTCeFVL48qrPQeUhXs6DytWxQ6BZE7CGJzI=
GoModSum h1:n7aZvL8Z1XGeKF6lDkdmsfGdBOh8SiKxl07FXjpGygw=
```

The nine-module graph retains every previous version/sum and core Go1.26.0;
client Go1.16 is retained. The 18 sum rows, go.mod, full nine-module NOTICE and
new client MIT LICENSE are all byte-exact to donor573. LICENSE also matches the
cached actual public upstream bytes and SHA f939723f… . Require declarations were
regrouped from Go's parsed resolved values, then formatted with Go; no dependency
value, direct/indirect flag or other manifest field changed during grouping.

An initial static assertion compared raw Require list order and failed1 under
the authorized formatting reorder. It is preserved and qualified in
`capability006-grouping-guard-qualification.json`. The corrected comparison sorts
only that list, proving exact paths/versions/flags and all other fields equal.
No source correction or repeat module acquisition followed the guard failure.

```text
go.mod sha256 f8718222f0369ccdff80a27bfa07a9e0944340237c5c5d8ca7a17476c258cd06
go.sum sha256 78087b7ad57a416074a513d21379f64a5c82590e9658f728b797149e6e378565
```

The prototype adds only flat `gendata_prompt_linux.NOTICE` and
`gendata_prompt.NOTICE`. Removing those exact additions restores HEAD source
bytes, including input/pager notice paths, hash/license binding, source and
wrappers. Both compiled prompt notice sources exist. No checked-process notice,
future CGO/ldflags/wrapper change or proxy member/producer enters here.

Declared nixfmt/check, three affected Nix parses and owned working/index
whitespace passed. The new license whitespace command returned expected native1
for a new-file difference with no diagnostic/stdout/stderr. Graph, sums, license,
prototype reversal and final donor-byte guards passed after the qualified guard
correction. Exact pre/post hashes and full-index owned diff/command receipts are
`capability006-preimage.json`, `capability006-source-ready.json`,
`capability006-owned.diff` and `capability006-diff-receipts.json`. No test,
compilation, Nix evaluation/realization/build, network, hook/sign, commit, ref or
rebase action ran. No new cache or redundant source snapshot was created.

The shared hash file contains only ordinary `vendorHash = lib.fakeHash` pending
root's actual generated-content comparison/discovery. Historical candidate
`sha256-bLUJQ+zwgRlQMqo9e9yaNA0cPiGhtt+dYvJuQu/9UQo=` is not accepted here.
Root's fresh watcher can select only the current dependency output:

```sh
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/capability006-dependency-selector.nix ordinaryFake --no-link --json
```

The bounded selector asserts actual b8 locked caller/Go1.26.5 and exact final
manifest hashes, using prototype.goModules with no product/proxy selection.
The fakeHash mismatch is expected discovery evidence. Root compares actual
vendor contents/hash to the candidate or adopts the independently discovered
result, substitutes the single shared marker before committing, then selects
`ordinary` for corrected realization. Metadata is available through `identities`.
Root owns content/hash binding, compilation/quicks/hooks, stage/commit and rebase
continuation. Product prose remains root-owned; root can link this record in
its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
