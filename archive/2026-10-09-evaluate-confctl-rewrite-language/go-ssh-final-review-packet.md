# SSH/cssh final committed-unit review packet

Requested outcome: independently review the completed SSH/cssh implementation in the opt-in Go CLI, all four mandatory lanes, before longer integration checks. This is final review of this complete coherent unit, not whole-product readiness.

Session: `2026-10-09-evaluate-confctl-rewrite-language`, workspace `/home/aither/workspace/ai/vpsfree.cz`. Plan/state are the adjacent files. Repository is confctl, canonical objects in `repos/confctl.git`; frozen worktree is `worktrees/<slug>/confctl-ssh-final`, branch `<slug>-ssh-final`.

Base and sole parent: `bbde13f86ff6dae3f63c3b4de7ad5446a2907851`. Head: `de409bee849c68ab704b8acfc47694782ed26429`. Tree: `edeb80bd61396719eab82b8adb075d19d0a1bee5`. Complete series:

- `de409bee849c68ab704b8acfc47694782ed26429 Implement SSH and cssh command families in the Go CLI`

One functional commit contains all sixteen implementation/adapter/registry/test/documentation paths. Together they supply both command families. The final full-index binary diff is available directly from those immutable objects and in the released handoff `final-source.patch`,  SHA256 `bc0b67c212a53d8fd09fbf23577f7cfe9f946c923c5b190ad87bdf0d82a55f86`. The old five unmerged iterations ending `88c9aac01c3f5a3f9072a0b51b60f6b39f63ee3c` are superseded in this review series. Parent directly verified full-tree and exact patch equality; old refs/evidence remain retained. No intermediate merged/released/deployed/external consumer boundary is known. No migrations, persisted schema changes, dependency/channel/pin/generated update streams. Independently assess these history conclusions.

Changed owners:

- `experiments/confctl-go/README.md`
- `internal/cli/builtins.go`
- `internal/cli/registry.go`
- `internal/cli/registry_test.go`
- `internal/cli/ssh_test.go`
- `internal/core/cli.go`
- `internal/core/cli_test.go`
- `internal/core/process_ssh.go`
- `internal/core/process_ssh_inherited_linux.go`
- `internal/core/process_ssh_inherited_linux_test.go`
- `internal/core/ssh.go`
- `internal/core/ssh_cli_test.go`
- `internal/core/ssh_live_linux.go`
- `internal/core/ssh_live_linux_test.go`
- `internal/core/ssh_log_test.go`
- `internal/core/ssh_test.go`

Acceptance: preserve managed/runnable ordered selection and confirmation; literal local/SSH argv; serial/parallel/aggregate modes; absent/empty/string/file input and per-host reopening; merge output at child descriptors; source failure/result/completion grouping; inherited interactive descriptors and caller process group; current UID0 shell resolved through NSS getent; live logs/progress/resize; source cssh launcher and deliberately ignored completed failure. Keep existing captured Process/test-connection and inherited Git behavior. No new generic process supervisor or public override framework.

High risk: actual host command execution, terminal ownership/cancellation and public CLI behavior. General, architecture/repetition, scope/proportionality and risk/compatibility lanes apply. Assigned reviewer0 is retained Astra/xhigh/read_only, purpose review; roster67 identity is thread `01a12199-a802-7142-b4ea-972500f82470`. No overrides or nested reviewers. Read the mandatory-change-review skill and all four reference files, applicable workspace routes and repository AGENTS before review.

Design/source context: current completion supplement S1/S2, held Stage3 SSH brief, actual Ruby command/SSH/UI/process owners, registry and tests. The owning experimental README already received the lead writing pass. The release explains contracts and remaining checks without claiming original or fleet acceptance. Actual package wrapper must later supply getent (`pkgs.glibc.bin`); current prototype wrapper does not yet supply it. Inspect representative consumers and classify any current-scope break independently.

Material dispositions to assess: inherited interactive cancellation targets only the owned child handle with TERM/two-second/KILL and sole Wait; caller PGID is preserved and no descendant/remote-termination guarantee is made. Present-empty shellHook follows pinned source; the held unset wording requires reconciliation before compatibility readiness. These are explicit bounded contracts, not claims of initial-background/TTIN/TTOU/stop-resume/inherited-signal parity.

Released owner packet: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-ssh-final-implementer1-v1/completion.md`; established detailed root `/tmp/2026-10-09-evaluate-confctl-rewrite-language-ssh-final-handoff-v1`, especially `review-handoff.md`, `report.json`, `final-equivalence.json`, `commit-series.json`, `normal-sign.json`, `normal-commit.json`, `hook-source-and-quick-checks.json`. Parent bound report SHA256 `6079ecbb53fbd986a328153faca106f4516345fe7d27b624a69506bc7325f041`, exact patch and passing ordinary hook receipt. Framework stash/reset path was ineligible with all intended paths staged and no tracked unstaged differences. Retained 72-column advisory warnings stay explicit; all message lines are within80. Earlier setup/signature/concurrent-command refusals remain failures in their original receipts.

Quick checks reused solely because the entire source tree is identical: exact old head go test ./internal/core ./internal/cli -run '^(TestSSH|TestCSSH)' -count=1 passed core5.859s/CLI0.014s; vet both passed0. Full invocations/separate raw streams/native statuses at `/tmp/confctl-ssh-parent-quick-tx07hl7u`; parent reread them. Owner consolidation format/staged whitespace/equivalence also passed. Previous family/CLI/captured-process/private-PTY checks are bound by detailed owner report. Tests establish finite adapters and fake children, not original/package/host/GUI compatibility. Do not rerun writable checks as a read-only reviewer.

Residual gates: original family comparisons; initial background and native signals/TTY; precise UI/scheduling; whole-module/race/package and disposable loopback acceptance; whole final assembled rewrite history; publication/default/deployment. Ruby remains operational. No push/merge/deploy/cutover is selected by this review; handle79393 and parked evaluator operations remain excluded. Report findings with exact committed pointers and separate conclusions for all four lanes, full-unit history/update streams/no migrations and evidence limits. Lead owns tracking/dispositions.
