# RP-F1 source ready

Only `internal/core/health_presentation_linux_test.go` changed on retained HEAD `3328bea7ed7f13d76826113001e877a5f76a7cb7` (tree `a950b54678a829bdba3f1a055fa72fd9d862399a`). The patch is unstaged; the index and HEAD are unchanged. Owning mode remains 0644. No other worktree path differs from HEAD.

`healthCurrentPTYFrame` now delegates completion/current selection to the unchanged `deployLiveFrame(t, transcript, "1/2", "failed #1")`: exact 23 native row prefixes and the row-24 cursor/erase terminator; a newer complete nonmatching frame prevents an older match. Health width, minimum 12 log slots, maximum six progress rows and all production child/parent palette, barrier, status/count, raw-log, resize and join assertions remain intact. The production fixture/assertion prefix is byte-equal to HEAD apart from the new standard-library test import.

The new `TestHealthCurrentPTYFrameRejectsIncompleteOrStale` has two finite synthetic transcript cases: partial final row without the native terminator, and old matching plus newer complete nonmatching repaint. Existing standard-library synctest quiescence proves the observer waits; a later explicit valid repaint is then admitted exactly. No new parser, production fixture or terminal harness was added. No pre-fix runtime failure is claimed.

Actual checks, declared Go1.26.5 environment from the root tools.py environment() (offline file proxy, unchanged cgo defaults):

- Scoped gofmt write/check: status 0, empty streams; no formatting delta.
- Scoped `git diff --check -- internal/core/health_presentation_linux_test.go`: status 0, empty streams.
- ONE `go test ./internal/core -run '^TestHealthCurrentPTYFrameRejectsIncompleteOrStale$' -count=1 -v`: status 0, 10.936s elapsed, both named subtests pass, stderr empty. This compiles core and executes only the synthetic extraction selector; no separate compile run.

No product, real health PTY, full native/race, Nix or network execution occurred. Source is frozen for lead direct step9 inspection and ordinary owning fold; final monitored acceptance remains root-owned. No source/ref/index/lifecycle mutation beyond the authorized owning file; session remains OPEN. No production docs change is useful for this test-only correction; the reused native rule and regressions carry the invariant.

Bindings:

- Preimage SHA256 `26b7d5741ed9f7823a5e9800dad83600c15f90e2ab784d3b3ac814445e84b710`, Git blob `2bd5a71191e45588e1961806d20392fb7b22c337` (`preimage.json`; exact preimage remains in retained HEAD).
- Final owning SHA256 `c15c6e6e5222d2585c8c04927c2e8ac493c0e3e59778f181ec697b2cb7e3a22b`.
- Exact full-index patch `source.patch`, SHA256 `f12a850359b7133a68f185719f46d26bebce4db5058e526d183fca5356a6bfdd`.
- `environment.json`, per-command `*.json` plus raw separate binary `*.stdout`/`*.stderr`, `member.json`, `final-status.txt`, `final.json` retain argv/CWD/status/duration/source/stream bindings. No authorized quick check failed.
- Final reviewer report read in full: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/tui-ruby-presentation-v1/review-report-v1.md`, SHA256 `5de950e00693d444156e4f4205b8b12752681f33febc92a50eb45f7699dfbcf0`.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
