# C-F1 workflow correction: SOURCE_READY

Only `.github/workflows/daily-update.yml` was edited/staged by imp4, against
`85f72e86c5c9f9eebc5608b088d4b493b1d7be08`. Root owns all concurrent prose,
folding into unit3, normal hooks/commit and direct step9 inspection. Full final
review and the accepted **Retained Ruby updater consumers** decision were read.

All eight original `nix develop` calls now select `.#service-ruby`, including
hook-consuming input commits and final Git push. The llm-agents call retains
`--accept-flake-config` in its original relation to the remaining arguments.
Exactly one line was inserted before the existing hook install/sign commands:

```sh
nix develop .#service-ruby -c env BUNDLE_FROZEN=true bundle install
```

Frozen mode is scoped only to that invocation. The later intentional Bundler
upgrade/update/lock/install, Overcommit re-sign, tests/audit, Bundix overrides,
package loop/commits and push commands remain unchanged. No action version,
trigger, permission, cache, GC-root setup, plain Nix evaluation, channel target
or push target changed. Root's official upstream alias/latest-SHA evidence in
`configuration-final-root-v1/action-upstream.json` was read; no action update.

Actual compact checks:

- `yaml-bash.*`: declared Ruby3.4.9 parsed the YAML and extracted all six run
  blocks; declared Bash5.3p9 `-n` accepted each, native0/.231s total. No run
  block was executed. The checker also verifies nine selected calls total
  (eight existing plus bootstrap) and bootstrap first in Install git hooks.
- `source-equivalence.json`: deleting the single bootstrap and eight selector
  additions restores the complete frozen85 workflow byte for byte.
- `whitespace.*`: whole-workflow `git diff --check`, native0/.011s.
- `source-ready.json`: owned disk/index equality, exact source identity and
  concurrent root-owned paths preserved. No raw source snapshot or /tmp root.

The small `verify-workflow.rb` is the source checker, not a workflow/runtime
harness. Source freeze covers only the workflow, allowing root's concurrent
documentation/AGENTS edits. No flake/lock/API/SDK/hash/handler or old0c/719 changes.
No bundle install, dependency update, hook install/sign, workflow dispatch,
commit/amend/ref/push, production/host or session lifecycle action was run.

Root's remaining focused verification is the existing service-Ruby profile with
locked bundle, disposable Overcommit install/sign/commit and local bare push,
including unchanged lock and pinned Go confctl resolution. It must not run the
updater or push production master. Later package/T3/site acceptance remains separate.
This is source readiness for the exact remedy; no confirmation review was requested.

Current native0 `2c5581` matched the bound session; both DEV_SESSION variables
absent `88c548`; roster67 `5ff20b` retained imp4 Sol/xhigh/implementation/
workspace_write. No overrides/delegation. Root owns tracking/portal integration;
session stays open.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/)
