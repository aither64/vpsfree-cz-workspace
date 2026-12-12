# Notification composition final branch inventory

No migrations. Previous source refs and frozen review/verification remain retained. Consumers each contain one final pin update. Runtime vendor hashes were recalculated for notification dependencies; no feature behavior was intentionally changed.

## codex-web

Base `5f15b9293f9b1eef7469a34d7b2044c743160283`, head `c9aa6dc2f8cd6e80eeb711a3f9c569e08b7b2016`.

```text
c9aa6dc2f8cd6e80eeb711a3f9c569e08b7b2016 codex: support tool-free Luna utility turns
```

codex/ephemeral.go                  |  31 ++++---
 codex/ephemeral_integration_test.go |  29 +++++--
 codex/ephemeral_luna_models.json    | 169 ++++++++++++++++++++++++++++++++++++
 codex/ephemeral_test.go             |  67 +++++++++++++-
 docs/reference.md                   |  36 ++++++--
 5 files changed, 301 insertions(+), 31 deletions(-)

## dev-workspace

Base `8cb1c0e545e1343d311f7cb9405eee83c468b4a6`, head `4e7ff517e1cac52c3cc8bb08f2a6a5ca21d3715b`.

```text
1bfedd9c98fb45878ab449dcec8a0b9a61820760 portal: generate concise task-oriented session names
0a9bd5f63916ab0393dcb8934bfbe63e833b1d96 portal: preserve requests when automatic naming fails
4e7ff517e1cac52c3cc8bb08f2a6a5ca21d3715b portal: use a supported tool-free naming model
```

docs/codex-package.md                              |  26 +-
 docs/session-preparations.md                       |  68 +++--
 docs/workspace-portal.md                           |  10 +-
 flake.lock                                         |   8 +-
 flake.nix                                          |   6 +-
 nix/workspace-portal.nix                           |   4 +-
 .../naming_runtime_integration_test.go             |  52 ++--
 portal/go.mod                                      |   2 +-
 portal/go.sum                                      |   2 +
 portal/internal/web/preparation.go                 | 151 +++++++++--
 .../web/preparation_browser_contract_test.cjs      |  39 ++-
 .../web/preparation_name_handoff_browser_test.cjs  |  45 ++++
 portal/internal/web/preparation_name_test.go       | 297 +++++++++++++++++++++
 portal/internal/web/preparation_test.go            |  26 +-
 portal/internal/web/session_name.go                |  71 +++--
 portal/internal/web/session_namer.go               |  12 +-
 portal/internal/web/session_namer_test.go          |  10 +-
 portal/internal/web/static/creation.js             |  93 ++++++-
 portal/internal/web/templates/creation.html        |  10 +-
 19 files changed, 769 insertions(+), 163 deletions(-)

## workspace

Base `617d7659764e6acded9303d58946bc7e3478e186`, head `7fa97b7ba250f854765c53145ad5f2a4b1a31df5`.

```text
7fa97b7ba250f854765c53145ad5f2a4b1a31df5 workspace: select recoverable session naming runtime
```

flake.lock | 16 ++++++++--------
 flake.nix  |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

## vpsfree-cz-configuration

Base `228ec56345912d9a07f29713d031b6e7c1ad1a28`, head `206f3025c0142865ed516283eaf5c2f298a6e6cf`.

```text
206f3025c0142865ed516283eaf5c2f298a6e6cf inputs: set devWorkspace to 4e7ff517
```

flake.lock | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
