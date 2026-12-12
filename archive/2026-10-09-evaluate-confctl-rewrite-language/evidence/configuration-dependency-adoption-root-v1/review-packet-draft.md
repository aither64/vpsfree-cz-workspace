# Configuration dependency adoption: draft review packet

Do not assign until the final source and hashes are committed and quick checks pass.

Outcome: adopt the reviewed public maintained-dependency Go core in the site
configuration, keeping executable extension FD3/4 v1.0 behavior, registry source
binding, normal Go development shell and explicit service-Ruby tooling. The
configuration caller remains its selected default's Nixpkgs26f4107e/Go1.26.8,
including the existing Ruby3.4 overlay. No production host configuration,
activation, default integration, tag/release or lifecycle operation is selected.

Workspace and scope: verified2026-10-09-evaluate-confctl-rewrite-language;
configuration worktree ../worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration-dependencies
under the registered workspace root. Branch
2026-10-09-evaluate-confctl-rewrite-language-go-dependencies; fetched base
ae98e9dbf05cd3f6b2d0c32255a4cb2d58c3865b. Core3bad743d82da8a3c924f4f6f74bf307e9ae52214
is separately reviewed/published and passed local products and hosted native
amd64/arm64 CI. Its unchanged public extension SDK is the consumer contract.

History: exactly two intended commits. First is normal generated core pin
b67994fcbae31f3bfe273acf00a6f2359edd081c, generated with actual confctl and
ordinary hooks, preserving its generated changelog. Only confctl and required
vpsadminos/nixpkgs_2/nixpkgsUnstable nodes changed; the root unstable channel uses
nixpkgsUnstable_2 and is preserved. Second introduces the complete site handlers,
registry, filtered module/proxy, normal shell, explicit service-Ruby, daily
workflow and owning documentation directly with final SDK and independently
computed hashes. Original bea+375 functionality is combined; old537 intermediate
pin is omitted. No redundant pin stream or compatibility shim is retained.
Old375/0c/719 refs/worktrees remain recovery and prior-test inputs, not evidence
requiring old intermediate ancestry. NO MIGRATIONS: no persisted-state/schema
conversion or supported interim migration is introduced. Deployment remains
separate; software rollback does not reverse completed external effects.

Risk High: cross-project executable protocol, site file/state effects, shared
Git hooks, operator shell and mixed-version contracts. Request all four mandatory
lanes plus explicit complete-history/obsolete-approach/repeated-stream/migration
conclusions. Select retained independent reviewer0 Astra/xhigh/read_only, no
settings override or nested reviewer, after live same-session roster check.

Source consumers to inspect: flake.nix siteExtensions/configDevShell hookGoModules,
extensions/default.nix/registry.nix; handlers and public SDK imports; executable
registry source hashes; daily update explicit service-ruby calls; README/AGENTS
and affected operations guides. Inspect actual code and pins, not only this
packet. No default workflow dispatch, real API, authentication or host effects.

Quick evidence so far: public proxy/sumdb acquisition into fresh task cache;
ordinary offline get/tidy/download/list/graph/verify; root independent caller and
manifest identities; actual fake-hash mismatches and later real content inventory;
site tests20 named passes, command no-test-files event, vet and gofmt. Full
Go import closure has74 entries; only external production package is public
confctl/extension, which imports stdlib. Selected nine-module graph is not a
claim that terminal/client packages are compiled into the site.

Documentation: root owns README/extensions README final core hook links and
Go1.26 requirement. Retained operational caller guidance is part of the full
branch, not a later prose repair tail. License packaging is currently under a
bounded architect investigation; final decision and any implementation must be
included before this packet becomes final.

Long gates after committed review: configuration packages/registry/shell aliases,
explicit service-Ruby/alert/offline hook T3/closures, installed old/final/rebuilt
consumer pairs, publication and CI as applicable. Prior24/24 b8/config375 result
is historical. No readiness-for-use, default merge or production approval is
claimed by current quick results.
