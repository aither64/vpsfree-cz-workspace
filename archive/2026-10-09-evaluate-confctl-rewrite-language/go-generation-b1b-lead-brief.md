# B1b precommit dispositions

Lead accepts architect0's malformed-output policy in
[go-build-output-type-disposition.md](go-build-output-type-disposition.md),
14002B, SHA256438c79f6799596c832a36b8e8ccce9b3db705eee9b8e7def1be3503224263bb3.
Apply its seven-step order and finite trace cases. Reviewed B1a e813d3d remains
unchanged. The accepted malformed-new-target exception covers both omitted
mkdir/toplevel-link residue and admission precedence over unattempted Save
filesystem errors. It does not change valid strings, early nil refusal, reuse,
metadata/constructor priority or effects from earlier hosts.

The lead also accepts architect0's source-backed group-output seam. Its original
source is immutable e813d3d: lib/confctl/cli/cluster.rb1259–1383 and
lib/confctl/nix.rb104–122. The lead inspected the original count/clock/log/group
order and current private Plan implementation. Add exactly these optional
synchronous callbacks to the existing Callbacks type:

```go
GroupsPrepared func(groups []Group) error
GroupStart func(index, count int, group Group) error
```

Nil is a no-op. Views are borrowed and read-only: callbacks must not mutate or
reorder them, reenter Run or retain mutable aliases. Index is zero-based; count
is the invocation's fixed group count, including groups later not reached.
Preserve first-seen group/host/input order. No UI, process or snapshot framework
belongs in this private unit.

Run completes input/buildPlan lookup and grouping, calls GroupsPrepared once,
samples Now once, then calls GroupStart before any per-group key/installable/
legacy/build/output/reuse/metadata/save work. Do not move accesses inherent to
grouping. Planning failure calls neither hook nor Now. GroupsPrepared failure
returns before Now; GroupStart failure skips that and later groups and retains
earlier completed effects. Preserve callback error identity, with optional %w
context. No retry, cleanup, continuation or success summary follows failure.

Zero hosts still access buildPlan and legacyNixPath. Ordinary mode yields one
empty group and calls Build with empty installables; literal-true legacy mode
yields zero groups. Both call GroupsPrepared and Now once. Empty keys do not
cause output Eval or pending metadata. Public empty-selection guards remain
core-owned. Tests cover these distinctions, callback/nil/error order, fixed
count/index, ordered views and one clock.

Future core prints Evaluating inputs before Run, the count block in
GroupsPrepared, then Build log once in the first GroupStart before its header.
Build log must remain after Now. For successful zero groups, emit it after Run
and before the built-generation summary. These hooks do not establish live-view,
TTY, logger resource lifetime or cleanup behavior.

Other production-adapter obligations remain outside this unit: expose the
existing ordered generation JSON decoder under a separately selected admission
contract, and use a fresh progress parser/stream buffer for each compatibility
attempt. Failed-attempt incomplete tails are not success-flushed or joined to
the next attempt; already emitted events remain. GroupStart is not repeated
for internal retries. Current private no-retry checks establish neither native
stream/fallback behavior nor public availability.

Imp5 owns only private internal/build source/tests. Complete quick checks and
ordinary coherent commit before independent all-four/high-risk review. No
generation/core/CLI/Process/package/host or held-operation changes are selected.

Session remains active: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
