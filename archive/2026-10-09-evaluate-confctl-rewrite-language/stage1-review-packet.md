# Stage 1 committed final review

Review all four lanes: general, architecture/repetition, scope/proportionality,
risk/compatibility. High risk because parsing and refusal semantics form a CLI
contract and effect boundary. Retained reviewer0 Sol/xhigh/read_only; perform
review directly, no execution or nested agents. Read mandatory-change-review
and all four lane references, repository/workspace guidance.

Session: 2026-10-09-evaluate-confctl-rewrite-language. Workspace:
/home/aither/workspace/ai/vpsfree.cz. Worktree: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl.
Root plan/state here; controlling [Stage 1 brief](stage1-design.md) and
[Go rewrite plan](go-rewrite-plan.md). User selected Go, canceled measurements,
and authorized proceeding. This is the first implementation slice, not full
replacement readiness or production cutover.

Base cc40679d267165aecfa569128438bb55fe910268, affected parent
f11172130d246f47b88d2cdc013e729a8547a10d, clean committed head 7035aa1a43e94f2dc6fb4d78cdee171ff3322cba.

## Complete series and history

```
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
7035aa1a43e94f2dc6fb4d78cdee171ff3322cba cli: use one registry for experimental parsing and help
```

[Complete final diff](stage1-full-branch.diff),
[affected diff](stage1-affected.diff). Prior four commits are retained accepted
measurement/compatibility infrastructure. The fifth is a separately authorized
rewrite deliverable: it replaces the prototype parser/help and adds metadata for
future command families, independently reversible to the measured prototype.
It is one owning behavior change with adapter/tests/documentation, not an
intermediate fixup stream. Old runtime embeds/hand parser are removed; old help
bytes remain only test references. No new dual path, dependency update or
migration. Assess this rationale independently: flag any obsolete unapplied
history requiring consolidation, and explicitly conclude on complete history
and migrations. Prior final reports remain applicable to unaffected behavior.
There are no migrations, releases, production deployment/pin updates or adopted
predecessor of the new private CLI registry. No mixed-version production
transition is introduced. No feature content has entered master.

## Outcome and boundaries

One copied/validated private tree owns29 action leaves, groups/options/types/
defaults/aliases/availability, ordered parsing, generated help and collisions.
Exact root/ls/version/invalid-managed/log observation bytes retained. Stop at
positional/-- is deliberate source-grounded correction; later help token is
literal. Unsupported commands/status modes refuse before engine/log/process/
files. Existing handlers/SDK invocation/protocol/services unchanged.
Only exact existing runtime-kernels registry shape adapted; general extensions,
binding/module promotion/config commands belong to Stage2. No availability
flag, framework abbreviation/completion clone, terminal utility, production man
regeneration, benchmarks/images/containers. Broad29 runtime/deploy parity unproved.
All41 fixtures/references/provenance/normalizers unchanged.

Owners/consumers: experiments/confctl-go/internal/cli is private authority;
core.Main/command_registry/ReadRegistry consume it, local tests and experimental
README consume derived data. cmd mains call core; bundled site/public experimental
SDK/transport and packages are unchanged. No production or external registry
consumer. Recovery reverts this experimental commit; no persisted format change.
Owning feature explanation is experiments/confctl-go/README.md.

## Verification

[Quick acceptance evidence](evidence/stage1-quick-checks.json): full Go tests,
vet/race, RuboCop, RSpec66examples0fail, nixfmt/diff all exit0,90.290s batch,
14 frozen source hashes unchanged before/after. Earlier four focused checks
passed11.740s. Declared cached Go1.26.5/Ruby/nixfmt environment, offlineGo,
session-owned writable cache; failed member shared-cache attempt was before
compilation and is not counted as pass. Actual mandatory Git hooks passed.
Lead verified four module-local extracts/assets against original observation
bytes and inspected README with user-facing writing guidance; no extra edit.
Nix package realization and41 candidate comparison are pending after review;
package unit assets have no outside-module dependency. No long integration run
started. Evaluate remaining gaps in the supported boundary; no performance claim.

Return ordered concrete findings with severity/lane/file/commit, residual gaps,
consumer/history/migration conclusions. Full rewrite remains in progress.
Recording belongs to lead; no tracking/application writes or runtime actions.
