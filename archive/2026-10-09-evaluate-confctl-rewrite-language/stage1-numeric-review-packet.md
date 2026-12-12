# Stage 1 numeric ownership affected final review

Retained reviewer0 Sol/xhigh/read_only, same coherent deliverable; perform direct
read-only review. Read mandatory-change-review and affected general,
architecture/repetition and risk/compatibility references. Scope is the new
private numeric representation/ownership and Ruby conversion. Help's immediate
precedence is a direct step9 fix, inspected and tested by lead; unaffected scope,
SDK/services/site/process/storage and original Stage1 conclusions stay retained.

Exact session/workspace/worktree and guidance are unchanged from
[the original packet](stage1-review-packet.md). Current clean committed head:
**a3198567b705e74cf72805440c4163f8768fecd9**. Compare remediation against original
reviewed7035aa1a43e94f2dc6fb4d78cdee171ff3322cba; owning parent remains
f11172130d246f47b88d2cdc013e729a8547a10d and whole base remains
cc40679d267165aecfa569128438bb55fe910268.

## Accepted result and owners

[Original final findings/dispositions](stage1-review-report.md),
[accepted numeric brief](stage1-design.md#accepted-integer-compatibility-correction-2026-10-10).
Retain all valid Ruby Integer values, including radix/separators and beyond
machine-int range; no new numeric cap. Private cli.Value keeps Number/Null with
big.Int field. Existing clone boundaries allocate fresh storage; help uses
String and availability uses Cmp. Converter gates exact ASCII source syntax,
then SetString(original,0). Borrowed ordinary value copies are read-only until
cloned. Evaluate ownership/copy correctness independently.

Consumers discovered: cli defaults/declaration copies/parser, help formatter
and conditional availability. Core handlerOptions and known SDK invocation have
no numeric consumers. No public schema, wire, SDK, executable handler, generation,
package or production change. Stage2 generic option serialization is future
scope; all41 fixture/reference/provenance/normalizer records remain immutable.
Owning experimental README describes exact integer/help behavior; no operational
documentation is needed for this private read-only slice. Numeric future handler
range conversion belongs to its owner.

## Quick evidence

[Retained exact evidence](evidence/stage1-parser-remediation-checks.json): full
module tests exit0 (9.942s), vet exit0 (0.867s), focused numeric/Main race exit0
(21.949s); frozen seven-file maps equal before/after and current committed bytes.
Reviewer may inspect artifacts; no test/Nix execution requested. Outer watcher
capture was omitted: no overall elapsed value is certified or reconstructed.
Actual inner raw stdout/stderr/status/argv files are complete. Original full
Ruby/lint/format checks remain applicable to unchanged source. Actual hooks
passed; a message-only width correction was folded in, no bypass/bootstrap.
Main sentinels and exact original byte tests cover immediate-help/error ordering,
integer invalid/unavailable boundaries; numeric tests cover source syntax/range,
multiword default/condition copies and returned declarations. Pin is declared
Go1.26.5; tiny direct pinned Ruby3.4.9 converter observation is separate from CLI
goldens. Inspect the coverage rather than assuming scalar tests cover new storage.

## Complete history and migrations

```
a57a9bd37827842e21c3e34693449d6eb57b8557 — catalogue
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 — characterization
25ddde9bbd238f2cbcf355b677dfe7725664a160 — bounded prototype
f11172130d246f47b88d2cdc013e729a8547a10d — real-tool fixtures
a3198567b705e74cf72805440c4163f8768fecd9 — Stage1 final registry/parser/help
```

[Complete final diff](stage1-numeric-full-branch.diff),
[numeric/help remediation diff](stage1-numeric-affected.diff).
Direct fixes and representation follow-through are folded into the same owning
unmerged Stage1 commit, with no extra fixup/conversion path. Retain original
review's distinct-deliverable history conclusion; explicitly assess whether this
amendment changes it. **No migrations**, releases, deployment/adopted predecessor,
consumer-pin changes or mixed-version state boundary. Earlier scalar reviewed
commit is retained as evidence, not an alternative implementation.

Package realization and41 current-candidate comparisons remain pending after
this disposition. No benchmark/image/runtime/deployment/merge is part of the
check. Full29-command replacement remains incomplete. Return concrete ordered
findings and residual gaps plus history/migration conclusions; lead records them.
