---
lifecycle: active
---

# Portal performance and regression guardrails

Phase: fresh profiling and guardrail design. User asked to continue optimization
and create instructions/checks against future portal performance regressions.

- [ ] Fresh live baseline and next hot path
- [ ] Design and performance-check scope
- [ ] Optimization, developer guidance and deterministic regressions
- [ ] Quick checks, committed final history and independent review
- [ ] CI/composed build, authorized deployment and live comparison
- [ ] Final handoff; new merges require approval

Predecessor initiative: 2026-12-08-portal-cpu-optimization, all four final heads
merged. Live package 5brs7nmpqvlhckvhfrgn72c4b9wl3zxq, portal PID 2662024,
Codex PID 246026, system/profile unchanged. Previous later CPU was 169.23% with
large variation; repeated reconciliation/retry work remained. The previous
machine claim is released. New deployment must acquire a fresh claim.

Created this initiative in the current conversation via --as-is --no-attach
--no-codex. No inherited environment binding or retained team. The first start
attempt combined --as-is with --new, which the CLI rejects before creation;
retry without --new created the exact slug. Lead owns investigation/design and
implementation; independent final review and verification utilities use skills.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-portal-performance-guardrails/
