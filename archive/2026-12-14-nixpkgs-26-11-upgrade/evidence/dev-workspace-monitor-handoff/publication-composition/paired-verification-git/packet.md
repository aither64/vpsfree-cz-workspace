# Paired verification retry with pinned Git

The lead owns one fresh Luna/low execution. The original source joined exit 1
at the first Git call in `check_config`. Watcher session `c809e3` joined before
attempt-directory creation, without build or child effects. The original
launcher, registration, and manifest are retained.
[Original packet](../paired-verification/packet.md)

The retry pins Git 2.56.1 for every configuration check. It also pins the
canonical configuration shell's Ruby 3.4.13 and the existing Nix executable
for the deployment checker, whose shebang would otherwise require Ruby in
the sanitized PATH. Tool and checker hashes are part of the frozen input
manifest. [Tool hashes](pinned-tools.sha256) · [Launcher diff](launcher.diff)

The 12-second bounded startup control used a cleared environment and the same
sanitized PATH as the watcher. It confirmed ambient Git is absent, passed the
exact cwd, commit, tree and clean checkout checks using pinned Git, passed the
composition checker with pinned Ruby and Nix, and exited 0 at the explicit
pre-mkdir boundary. Both attempt directories remained absent.
[Startup control](startup-control.log)

The [retry registration](registration.json) defines the exact cwd, argv,
revision and fresh invocation ID. Use its argv without the startup-control
flag. The distinct absent path is
`/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-nixpkgs-26-11-upgrade/gcroots/monitor-handoff-paired-b58f15f1-git`.
The original expected duration of 15–35 minutes, one signed jq substitute,
85 local jobs, expected host/app outputs, refusal gates and retention rules
carry forward. The paired build and realized comparisons await the lead's
one attempt. [Frozen inputs](inputs.sha256) · [Exact outputs](outputs.tsv) · [Plan](paired-cache.plan)
