# Committed-source Ruby identity comparison

Terminal result: **PASS**, exit 0 in 45.567 seconds. No remaining difference
exists in the complete evaluated registered-check values for standalone B
`014426ea6c0c385198ac51b82e2d9d72c68261a3` and combined
`c8bae10f4d3285868443387b97fb178fe02e2458`.

Each source was produced by the exact read-only Git command below, extracted
into a fresh ignored packet, then checked against every committed Git blob and
mode. Both snapshots contain 2,689 files.

```text
git --git-dir=/home/aither/workspace/ai/vpsfree.cz/repos/vpsadminos.git \
  archive --format=tar COMMIT
```

Both inventories exclude `libosctl/ext/libosctl/Makefile`,
`libosctl/ext/libosctl/native.o`, `libosctl/ext/libosctl/native.so` and
`libosctl/lib/libosctl/native.so`. These ignored generated files remain untouched
in the mutable worktree. No filtering rule was changed to suppress their effect.

One paired no-realization evaluation used the original registered check for
both snapshots. Its unrelated-config/source assertions and built-in gem/shared
negative controls, extra-file/nested/whole-source cases and invalid/missing path
refusals remained active. Check source, locked inputs and source-version inputs
are identical between the paired evaluations.

```text
timeout --signal=INT --kill-after=10 180 nix eval --offline \
  --option allow-import-from-derivation false --impure --json \
  --file .combined-a-b-20261202/committed-snapshots/compare.nix
```

The receipt retains the exact absolute argv and cwd. All twelve package drv/out
pairs and osctld/oomd run paths, identities and service metadata match in the
baseline, unrelated-config and unrelated-source cases. The full passthru and
registered check drv/out also match:

- `/nix/store/b5jyhgi99ibngr81b2y433nqjw84vmz7-ruby-source-gem-isolation.drv`
- `/nix/store/gbnq1zkiq4j4px9mbva712pv3y8hq17r-ruby-source-gem-isolation`

Raw evidence is retained under `.combined-a-b-20261202/committed-snapshots/`:
`snapshot-proof.json`, both complete inventories/archives, `compare.nix`,
`evaluation-receipt.json`, `evaluated.json`, `evaluation.err` and
`comparison-result.json`. Key SHA256 values:

- B inventory: `d29df32140b65771ca4ded9fff001e32bd4f631c3a0ee36b15726c2c141f2a2d`
- Combined inventory: `1ba9667c45b9b4ccb9b3071317bdd45cb1ae289ae1fc6650c5998382a1846872`
- Evaluated JSON: `2de24ee2f8006134983b186a885c753876bb2315dec8874203aa2688d1740576`

The combined head/tree and five-commit history remain unchanged. No product
source edit, artifact deletion, build, realization, VM, node, CI, push or review
occurred. No runtime classifier or negative-control build was rerun. All command
sessions are terminal and capacity is released; the existing assembly/history
packet and prior realized evidence remain separately retained.
