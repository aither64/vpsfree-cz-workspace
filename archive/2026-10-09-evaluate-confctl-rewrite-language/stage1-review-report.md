# Stage 1 independent final review

Reviewer0 delivered the existing report on 2026-10-10; no additional review or
verification was run for delivery. Reviewed clean head
7035aa1a43e94f2dc6fb4d78cdee171ff3322cba, base
cc40679d267165aecfa569128438bb55fe910268, affected parent
f11172130d246f47b88d2cdc013e729a8547a10d. Retained reviewer0 is
gpt-6.1-sol/xhigh/read_only, native thread
01a12199-a802-7142-b4ea-972500f82470. Current session and trusted binding were
verified; both environment markers were absent in the reviewer shell.

## Findings

Two Important findings; no Blocking findings. Both require fixes or an explicit
compatibility decision before integration.

1. **Important — general/risk: command help loses immediate precedence.**
   `experiments/confctl-go/internal/cli/parser.go:197` checks help after the whole
   option block, so `ls --help --managed bad` returns64 instead of successful
   help. Pinned GLI2.22.2 `option_parser_factory.rb:75–82` raises RequestHelp
   immediately for command `-h`/`--help`; `exceptions.rb:11–13` gives exit0.
   The previous prototype honored this example. Preserve immediate handling
   and add precedence tests; retain literal help after positional/`--`.
2. **Important — general/risk: integer conversion changes Ruby semantics.**
   `parser.go:70` uses decimal-only `strconv.Atoi`. Pinned Ruby3.4.9
   `optparse.rb:2074–2089` Integer conversion supports radix prefixes and
   separators: `010`→8, `0x10`→16, `1_000`→1000. Go produces10 or rejects them.
   Health/copy/GC handlers remain unavailable, so no current execution hazard;
   future authoritative parsed values differ. Preserve conversion or explicitly
   approve/document restriction. Existing tests miss these cases.

Lead disposition: fix both with narrow source-derived parser changes and
regressions under mandatory-change-review step9. No integration until focused
inspection/checks pass. No new compatibility restriction is accepted.

## Lane conclusions

General: builtin metadata matches source inventory apart from findings above.
Architecture/repetition: private copied declarations own parsing, help,
availability, collisions and capability table; handler/log/bounded extension
adapters preserve ownership. No additional finding.
Scope/proportionality: existing experimental package and supported handlers
only; no general extension framework, operational commands or deployment change.
Risk/compatibility: help, parse/unavailable/extension arity failures precede
engine/log/process creation. SDK/schema/services/stored formats/production
remain unchanged. No additional effect-boundary finding.

## Evidence, history and limitations

Reviewer performed source inspection and hashing only, with no tests/runtime.
Quick artifacts, all14 frozen source hashes, both diffs and original byte
extracts matched. Complete reviewed series:

```
a57a9bd37827842e21c3e34693449d6eb57b8557
c2cc543a153fb524c2961a0df9f14acee0c5e2e1
25ddde9bbd238f2cbcf355b677dfe7725664a160
f11172130d246f47b88d2cdc013e729a8547a10d
7035aa1a43e94f2dc6fb4d78cdee171ff3322cba
```

Retaining the completed measurement prototype and separately authorized rewrite
slice is justified: distinct deliverables permit independent reversal. The
final tree removes old runtime parser/help; no obsolete transitional paths or
repeated dependency stream needs consolidation. Earlier reviews apply to
unchanged behavior. **No migrations**, release, production adoption, external
registry consumer or mixed-version transition.

Nix package realization and41-case candidate comparison remain pending; these
cannot prove all29-command runtime/deployment parity. Rewrite readiness is
incomplete. No benchmark/deployment/merge permission or lifecycle action follows.
