# Runtime pin adoption and verification brief

Owner: current session lead; roster absent. This is a bounded two-repository pin
change, retaining runtime and application interfaces, with deployment risk.

## Candidate and preservation

Select published canonical generic runtime ea3f9d36397e8c2c846bd456e51385d73a3a358a.
It includes dce4784fe0069b061dd76cdf689e2099b4b0e66d and the two lifecycle
changes from the live 6ab3b48 source. runtime-preservation-range-diff.txt shows
both deployed lifecycle commits patch-equivalent after the Ruby-shell fix;
selected-source-proof.json proves all 501 deployed source files match 6ab3b48.
Recheck the then-selected package/frontier before admission, especially after
queued browser activation. Do not roll back its completed behavior.

## Files and interfaces

Workspace: change only flake.nix direct nested
inputs.vpsfree-dev-workspace.inputs.dev-workspace.url, then regenerate flake.lock
with nix flake update vpsfree-dev-workspace/dev-workspace. Preserve extension
767dfd587e346168e1443e65ccdb67ce748f3fe3, siblings and follows graph.
Configuration: existing dev-workspace channel/devWorkspace role owns input
 devWorkspace. Use confctl inputs channel update --commit dev-workspace
 devWorkspace for published canonical revision, inspect exact generated lock.
Each repository has one logical final pin stream. No migrations or format/API
changes, new options, host behavior or unrelated source edits.

## Compatibility and recovery

The adopted runtime changes repository-shell Ruby selection and retains all
currently deployed lifecycle behavior. Coordinator schema/contracts and ongoing
operations remain supported; compare package metadata/catalog/contracts before
activation. All unowned deployed input revisions must already be integrated in
canonical targets. Freeze only our workspace and configuration registrations.

System no-reboot switch then dependent user-profile activation share one approved
vpsfree:aitherdev reservation. Foreign review hold and FIFO browser rollout take
precedence. Ask named master integration approval after review, before admission.
Prefer integrate-first once authorized, preventing release obligations from being
stranded. Exact-final configuration artifact is required because self.rev embeds
its commit. Retain original preparation, receipts, predecessor system/profile and
source roots. An uncertain effect reconciles its exact attempt. Application
selection recovers forward; no direct activation, forced release or lifecycle
operation is part of recovery authority.

## Acceptance and checks

Quick: inspect semantic input identities and complete pin diffs; git diff --check;
repository hooks; bin/check-dev-workspace-deployment against final locks; Ruby
workspace deployment contract and relevant instruction checks as appropriate.
Independent final reviewer covers general, scope, architecture and risk lanes,
including complete history, one consolidated pin per stream, no migrations,
preservation and normal-release preconditions. No routine docs change is useful;
authoritative workspace/configuration operations guides already cover the flow.

Long verification, delegated to fresh installed Luna/low utility: build exact
workspace package and deployment checks; confctl build cz.vpsfree/machines/aitherdev
from exact final config; retain output/system/derivation identities. Build/copy
outside claims. No local unexpected kernel build; cancel own verification if one
starts and escalate. Do not start deployment until approval and admission gates.

Activation acceptance: verified exact system and profile receipts; live system
and system profile equal prepared target, user profile equals prepared runtime;
coordinator adoption, portal/router availability and Codex/tmux continuity;
normal finish receipt with every registered exact final head integrated, plus
unowned dependency proofs. Report exact identities to original HaveAPI lead via
supported session messaging; HaveAPI and WebUI remain outside this session.
