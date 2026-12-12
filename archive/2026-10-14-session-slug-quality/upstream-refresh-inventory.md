# Refreshed final branch inventory

Includes the narrow documentation correction requested by independent review. No migrations or redundant pin streams.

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

Base `832d9f1a6a21337dd44063ddf39f7a88cfc95450`, head `6c7b63d80cb76896dbad82097b092e9619d43533`.

```text
b70512e93bb35c6e1ebae1a7ac90450a71f0c866 portal: generate concise task-oriented session names
1da7f408baa6472b7243f8cd5b16739afbd87a39 portal: preserve requests when automatic naming fails
6c7b63d80cb76896dbad82097b092e9619d43533 portal: use a supported tool-free naming model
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

Base `c0d19e269fe5d34d4680c0988711061eb0faf959`, head `984b866495e6aeb34c0a67c35d195643253c4e46`.

```text
984b866495e6aeb34c0a67c35d195643253c4e46 workspace: select recoverable session naming runtime
```

flake.lock | 16 ++++++++--------
 flake.nix  |  2 +-
 2 files changed, 9 insertions(+), 9 deletions(-)

## vpsfree-cz-configuration

Base `d28926183eb9f1dc427ed597819cf157796ade88`, head `d505700487a0120df5c55237f12b7343145ffd62`.

```text
d505700487a0120df5c55237f12b7343145ffd62 inputs: set devWorkspace to 6c7b63d8
```

flake.lock | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
