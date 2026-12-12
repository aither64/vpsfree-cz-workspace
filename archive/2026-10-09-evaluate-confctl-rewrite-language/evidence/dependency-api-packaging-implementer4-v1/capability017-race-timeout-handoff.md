# Capability 17 race package budget

SOURCE_READY at HEAD `bc916a2168d26480aad1235cff2acd0b6a242fe5`, tree
`e4100087f770ef7bab54f8e056811507a26e5210`. Only
`.github/workflows/go.yml` changed. The single literal change is:

```diff
-            go test -race ./...
+            go test -race -timeout=30m ./...
```

This existing matrix step applies to both native x86 and ARM jobs. All tests,
race detector defaults, environment, action refs and other workflow behavior
remain unchanged. The lead verified official action refs this turn; no network
action was taken here.

The complete 5257-byte postimage is blob
`c2d6f7143fc20f8191d29697680ba414c609aa5d`, SHA256
`d4cfdbb41f9168bb92b6b48d912c1ba0e6dd66ab19f267cf986ff5ad34b2d243`.
Reversing only that line restores exact current HEAD17. The postimage also
equals the preserved reviewed7df workflow plus only this literal change. The
backup ref still resolves to `7dfb942099785431d757e889ca7cda97555ba53b`.

The entire 103441-byte physical index is unchanged, SHA256
`2a0458b4f1e6543ff6ff2743381a8bee0c1189b05d697a66fb5dff20007400bf`.
All 919 staged rows and all 918 other tracked working paths retain exact bytes
and modes. Other-path aggregate SHA256 is
`38b3c67d65b63c782994ebf5bcf718c2c6cf774cd0b5fd76469447728328c983`.
Untracked paths are unchanged; all module/license/Nix bytes are protected by
that aggregate. Source is frozen and unstaged.

Declared Ruby YAML parsing and declared Bash syntax checks passed0/0.264s for
all six workflow run blocks and the nested literal Bash body. No run block was
executed. Owned working/staged whitespace passed0/0.010s and0/0.011s.
`capability017-race-timeout-*` paired raw streams and native receipts retain
argv/environment/status/duration, with per-block stdin hashes and results in
the static stdout JSON. Exact pre/post/reversal/index guards and the full-index
owned diff are recorded separately under that prefix.

The lead's investigation of the preserved7df run remains an actual race failure:
package timeout at600.598s, outer679.744s, with873 core passes before timeout and
no data-race diagnostic or preceding individual assertion failure. The native
suite/vet passes remain separate evidence. This bounded correction changes the
budget only; it has no new runtime or acceptance result and does not amend the
earlier completed review retroactively.

Session/current/env/thread/native/live roster67 matched retained implementer4
Sol/xhigh/workspace_write. No stage/commit/sign/hooks/ref/rebase/evaluation/build/
runtime/test/network/delegation/cache/snapshot/worktree action ran. Root owns
target addendum/packet/state, ordinary staging/hooks/amend/rebase, committed
affected review and the later local race rerun with the same timeout flag.
Root can link this evidence in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
