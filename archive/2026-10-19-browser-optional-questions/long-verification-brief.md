# Long verification after independent review

Use a fresh utility for each operation, installed verification_watcher policy
(gpt-6-luna/low, full access). Read dev-session-monitor/SKILL.md. Never edit,
diagnose, retry, deploy or approve. Root workspace is
/home/aither/workspace/ai/vpsfree.cz; own logs under work/2026-10-19-browser-optional-questions.
No kernel changes are in scope; stop an unexpected local kernel build and notify
lead. Retain exact exit status; no generic quiet timeout. Report tested exact
revisions, commands, elapsed time, logs and bounded failure excerpts. Parent owns
interpretation and follow-up. Do not run until the lead assigns exact commands.

Planned batch: codex-web nix flake check; runtime package build/check; portal
actual-template Playwright test (optional-question and legacy-question cases);
matching configuration aitherdev build (no activation); remote feature CI status.
Use Nix-provided Go/gcc/Node/Playwright/browser. Separate package builds from
coordination mutations; utilities never launch a deployment/integration driver.
