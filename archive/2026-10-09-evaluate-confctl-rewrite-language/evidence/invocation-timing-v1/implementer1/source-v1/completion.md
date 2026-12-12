# Build invocation timing handoff

SOURCE_READY. Eight owned paths are frozen at the hashes in
[source-ready.json](source-ready.json). Exact scoped binary/full-index diff and
stat are owned-patch-v1.stdout and owned-stat-v1.stdout. Original bytes are in
preimages/; preimages.json and helper-preimage.json bind their hashes. Source
HEAD remains d9d22e5c0c51f814eb0938e90c6670dbba05a01c and no owning paths are
staged. Other owners' concurrent work was preserved.

buildNix.command now wraps each actual n.run attempt with the nil-safe shared
phase timer, ending immediately on joined run return and before status/parser/
notification/retry processing. This follows the accepted per-attempt boundary;
the earlier preparation's whole-loop proposal is superseded. Build prompt
reads wrap the existing commandInput line once. Building/Fetching/aggregate/
eval snapshots carry ranks10/20/30/40 without changing their real admission,
counts, retry reset or final outcomes. No per-path timers were added.

Authored deterministic tests cover both retry orderings and exclusion of
admission/retry-gap/parser-tail/notification time; active child timing and
failure/refusal end behavior; read-only prompt intervals with invalid answers,
EOF/refusal/read error/cancel; Engine clone propagation; canonical order after
early eval then aggregate admission in normal/overflow frames. Existing argv,
raw progress, parser, error, mutation and effect assertions remain.

The existing Main held-build/held-eval PTY now checks stable four-row order,
the same start timestamp and elapsed advancement while each child is alive,
four-header/five-task/twelve-log layout, and one exact final report after the
normal result/error. It retains barriers/PIDs, groups, prelude, color, failure,
joined child and later-effect checks. No new PTY harness was introduced.

Root additionally assigned build_status_delivery_linux_test.go's one shared
helper. run keeps the old code/stdout/body-stderr tuple; runRaw preserves
code/out/stderr/rawStderr/timingFooter in buildStatusDeliveryResult. It reuses
imp0's splitTimingFooter only, validates admission and actual exit, and adds
explicit raw-footer checks. deployPublic's delegation needs no duplicate
splitter or file edit. No tests/compat or production output normalization.

Actual static checks: gofmt-v1, format-v1 and whitespace-v1 native0; durations,
exact commands/CWD, selected nonsecret environment, separate raw streams and
source/stream hashes are retained beside the receipts. No core compilation,
tests, vet, PTY, race, Nix, product or network operation ran. Suggested root
focused and monitored PTY selectors are in source-ready.json. No stage/commit/
ref/config/shared-source/delegation/lifecycle action. No source/check failure
occurred in this unit. Runtime acceptance remains pending.

Shared timing/Main/UI/footer/prose stay imp0/root's ownership; other timing
adapters remain their owners. No public API, dependency, state, operation/input/
process policy change. NO MIGRATIONS. Session remains open.
