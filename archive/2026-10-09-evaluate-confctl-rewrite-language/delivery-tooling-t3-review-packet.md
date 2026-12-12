# Tooling T3 affected-lane final review

Reviewer2 retained Astra/xhigh/read_only; all four lanes affected, High risk.
Use mandatory-change-review step10 and all four references, workspace procedures
and repo AGENTS. This is a real new review turn, not confirmation of T1/T2.
No source/tracking edits or runtime/tests/build/hook installation/network action.

Session 2026-10-09-evaluate-confctl-rewrite-language; plan/state/design and
active delivery-reset-design.md T3 sections262+ and351+. Original full unit
review remains delivery-tooling-review-packet.md and your old4c report. Review
new finite offline dependency contract and its real consumers. T1/T2 requested
narrow corrections also present for context; lead directly inspected/quicks.

Repository /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-tooling-delivery, HEAD 438ca6e74714bc28133c3034baaab92ff6efcd38, clean. New final hooks
cb0585ad8b87a84d9fdc8196ad0a2bd1c058d993; normal tooling438ca6e. Shared M6/docs
commits unchanged. Complete series from5e:
eb961521afd714f57810659c779507a63594d602 docs: import reviewed manual producer
0a8c148d8d65fe6f8f88bdd6994f0d4d9d9b5ebd docs: generate command and option manuals with Go
cb0585ad8b87a84d9fdc8196ad0a2bd1c058d993 hooks: add explicit trust and worktree-local installation
438ca6e74714bc28133c3034baaab92ff6efcd38 tooling: adopt Go packages, development shells and CI

Original immutable input4c0bf832815e4b7ef906df8e1a11357bbc120d18 is retained in
Git/evidence. Compare old4c..438 for the exact correction delta and inspect
owning history. Temporary ordinary fixup commits were folded into hooks/normal,
then both resulting commits received ordinary sign/amend hooks. Final tree
matches released staged27-path tree plus root-only prose correction exactly;
receipt t3-root-reviewed-tree.txt. No superseded/fixup ancestors or migrations,
no pin/lock/module requirement update stream. Private binding changes require
existing explicit retrust, no new receipt/context/ToolSet schema.

T3 API: optional mkConfigDevShell hookGoModules entries {directory,source,proxy}
only . and extensions. One immutable Go-tool output binds actual go/gofmt wrappers,
exact manifest hashes+presence and immutable proxy output. Nix go mod edit -json
rejects filesystem-local replacements. All reached modules/manifests/env preflight
before any semantic child. Children use file-only proxy, readonly flags, local
toolchain, own caches; no operator cache/fallback. Explicit fifth GoCheck callback
receives validated snapshot/control env once for selected Go/mod/sum paths; nil
reached callback refuses. No formatter side channel/artificial invocation.
Review manifest decoding/presence/nofollow, Go env, Nix source/output independence,
checks on manifest-only changes, partial staging, output/retrust and failure paths.

Actual config consumer at published0c557149 retains SDK719 requirements unchanged.
Three preparation-only candidates at same-session configuration root: flake.nix,
extensions/default.nix, extensions/internal/site/protocol_test.go. Source/proxy use
same filtered src/modRoot; expose moduleSource/goModuleProxy via package.overrideAttrs
proxyVendor=true, separate actual hashsha256-DlJ/GcftQwG029Es278zjfrS1/fhWkzsNUzQKj5rhxk=.
Current proxy actually realized native0 at /nix/store/9701dawm4wjfzb2vdmq4bs0d6j9cawlp-vpsfree-confctl-ext-0.1.0-go-modules.
This is preparation/current public719 only, final newSDK/pin changes deferred.
No operator module cache enters hooks. Parent-provided representative selection
/tmp/2026-10-09-evaluate-confctl-rewrite-language-tooling-delivery/current719-selection-v2/{selection.json,check.nix,check.py} is prepared
only for later execution; inspect it as a consumer, not successful verification.

Quicks: t3-ready-v1.json and t3-settled-* raw argv/env/streams/status, known focused
owning suite native0/outer32.696s (hookcheck30.236, command2.347, hooks.107),
vet/gofmt,6Nixfmt+parse,YAML/Python syntax, staged/unit/range whitespace0. All
installed variables unset. Original callback/test-tool authoring failures remain.
Root prose pass docs/development-hooks.md preserves full binding/rebuild/trust
facts and states arbitrary test code can access network. Diagnostics also read.
Root t3-root-* receipts show normal hooks, no bypass; inspect actual advisories.

New tests/hooks/dependencies.nix exposes tiny real immutable module/file proxy,
empty-cache installed/partial-staging/missing-content/manifests check and
localReplace/escapedReplace expected-refusal derivations. Authored only; not
built. tests/hooks/proxy_fixture.py produces deterministic module fixture. Need
actual Nix/install checks after this review. No long integration selected yet.
Delta inventory:
.github/workflows/go.yml                           |   6 +-
 cmd/confctl-hooks/bindings.go                      | 193 +++++++++++++++
 cmd/confctl-hooks/bindings_test.go                 | 268 +++++++++++++++++++++
 cmd/confctl-hooks/install.go                       |  38 ++-
 cmd/confctl-hooks/install_test.go                  | 113 +++++++++
 cmd/confctl-hooks/main.go                          |  55 +++--
 cmd/confctl-hooks/main_test.go                     |  46 ----
 docs/development-hooks.md                          |  34 ++-
 flake.nix                                          |  12 +
 internal/hookcheck/prepared_tools_test.go          |   6 +-
 internal/hookcheck/runner.go                       |  25 +-
 internal/hookcheck/runner_test.go                  | 151 +++++++++++-
 internal/hookcheck/trust_test.go                   |   2 +-
 nix/dev-tools.nix                                  |   7 +-
 nix/flake/mk-config-devshell.nix                   |   7 +-
 nix/hook-go-tools.nix                              |  89 +++++++
 nix/package.nix                                    |   6 +
 tests/hooks/dependencies.nix                       | 102 ++++++++
 tests/hooks/installed_test.go                      | 117 +++++++++
 tests/hooks/proxy_fixture.py                       |  21 ++
 tests/hooks/testdata/escaped-replace/go.mod        |   5 +
 tests/hooks/testdata/local-replace/go.mod          |   5 +
 .../testdata/modules/extensions/extension_test.go  |  12 +
 tests/hooks/testdata/modules/extensions/go.mod     |   5 +
 tests/hooks/testdata/modules/extensions/go.sum     |   2 +
 tests/hooks/testdata/modules/root/go.mod           |   3 +
 tests/hooks/testdata/modules/root/root.go          |   3 +
 27 files changed, 1233 insertions(+), 100 deletions(-)

Please return ranked concrete findings or NO FINDINGS, distinct lane conclusions,
unit history/stream/migration conclusion and residual build/install/platform gates.
No whole-product readiness claim. Existing accepted Ruby/service lanes remain.
