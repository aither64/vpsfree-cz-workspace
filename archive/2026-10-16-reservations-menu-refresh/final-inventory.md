# Final branch inventory

No migrations or repeated dependency-update streams. No obsolete designs.

## dev-workspace

Base 2b22de8d273a3b75e6cdd62c398fdb2630871d5a; head d6514f972b8376083b61b21fc3c483dc7f3a637c.

```text
d6514f9 portal: refresh the reservations menu across session sections
```

 docs/coordination.md                              |  9 ++-
 portal/internal/web/coordination_browser_test.cjs | 98 +++++++++++++++++------
 portal/internal/web/static/coordination.js        | 42 +++++++---
 portal/internal/web/templates/session.html        |  2 +-
 4 files changed, 112 insertions(+), 39 deletions(-)

## workspace

Base 78a18cccbcd72fe91c68a7b9212628a7e13abe90; head adf87dd784494abe382d2988324d3cdea6a91706.

```text
3e535960 work: plan the Codex upgrade and layered update skills
0470bff8 sessions: plan reservations menu refresh and aitherdev deployment
5bb02016 work: register the Codex upgrade session scope
52dc0984 sessions: record owned scope for reservation refresh runtime
adf87dd7 inputs: select the reservations menu refresh runtime
```

 flake.lock                                         |  8 +--
 flake.nix                                          |  2 +-
 work/2026-10-16-reservations-menu-refresh/plan.md  | 53 ++++++++++++++++
 .../portal.yml                                     | 23 +++++++
 .../runtime-goal.txt                               |  5 ++
 work/2026-10-16-reservations-menu-refresh/state.md | 62 +++++++++++++++++++
 work/2026-10-16-update-codex/anchor-goal.txt       |  5 ++
 work/2026-10-16-update-codex/plan.md               | 71 ++++++++++++++++++++++
 work/2026-10-16-update-codex/portal.yml            | 29 +++++++++
 work/2026-10-16-update-codex/state.md              | 60 ++++++++++++++++++
 10 files changed, 313 insertions(+), 5 deletions(-)

## vpsfree-cz-configuration

Base ae98e9dbf05cd3f6b2d0c32255a4cb2d58c3865b; head 0c72c3eeabdbec8591a6f3147d66cf90c7c75961.

```text
0c72c3ee inputs: set devWorkspace to d6514f97
```

 flake.lock | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

Workspace added baseline commits are coordination records only; range-diff
proves the independently reviewed pin patch equivalent. No runtime or config
head changed. Review retained under the workspace Git procedure.
