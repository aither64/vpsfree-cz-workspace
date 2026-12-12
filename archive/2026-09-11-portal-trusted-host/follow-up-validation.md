# Follow-up validation

## Committed heads

- codex-web: `269962eb65007581ba69c205634f9e6c14cc39d3`
- dev-workspace: `bcbaf825d71285cbbd05b56e78bc386f2df480bd`
- organization: `0a9c974994746e2a6d9d74e83cde8abbf0e65f0a`
- workspace: `b5e74dd42ccd520ce9381a874b94f431720387c0`
- configuration: `165b05a7a1e8f32fc4ac087ba660014c0864c843`

## Quick verification

Provider full flake suite passed, including Go, JS/browser, protocol request
coverage and generic-source. Request corpus also passed against schemas from
installed Codex 0.154.0. Portal full Go suite and browser contract passed at its
final provider pin; focused limits tests passed with `-race`. JS syntax and
Git diff checks passed. Workspace/configuration deployment contract passed.

Nix vendor hash was derived with an isolated fake-hash override; its expected
mismatch yielded `sha256-c2OqIFeyEV4uofOxVm7cVBap+U2ZY+v7VY+bjLxnpgg=`.
No placeholder hash was committed. Nix-shell configuration hooks passed; the
generated confctl message retained its expected line-width warning.

## CI

All exact-head runs succeeded without reruns:

- [codex-web](https://github.com/aither64/codex-web/actions/runs/34611332423)
- [dev-workspace](https://github.com/aither64/dev-workspace/actions/runs/34611627662):
  package/focused job 2m15s; host VM intentionally skipped on feature push.
- [organization](https://github.com/vpsfreecz/dev-workspace/actions/runs/34611680353):
  full flake job 2m14s.

Provider's brief superseded combined-commit run had already passed before
cancellation was checked. No superseded active runs remained. No GitHub workflow
source changed in this follow-up.

## Review and browser verification

All four fresh gpt-5.6-sol/xhigh lanes completed. No Blocking or Important
findings. General/scope found no issues. Architecture's manual module-version
advisory and risk's out-of-range reset-time advisory were accepted as recorded
in state.md; no new design or reviewer rerun was needed.

Real Firefox at 1440x1000, 1280x720 and exact 390x844 passed sidebar/composer
visibility, footer alignment, native popovers, both/weekly/empty/stale limits,
actual native clipboard paste for Markdown, full collapsed output, file patch,
error details, and local denied-write feedback. Standalone footer/copy also
passed. See follow-up-browser-results.json and curated screenshots. The first
run had a fixture selector error for collapsed text; the complete rerun passed
after using textContent. No product changes were needed.

## Deployment

Local final package and sandbox deployment-contract checks passed. Package
check phase completed in 1m32s. Confctl build and dry activation passed, followed
by switch and both configured health checks. No kernel source builds occurred.

User profile 21 selects
`/nix/store/hv8p0qwk6qi04d6ac92y0x2p0x98faq7-dev-workspace-0.2.0`.
Confctl generation `2026-09-11--16-55-24` produced system 141:
`/nix/store/nlqpccihvw82h26wr2g425nz3s16axlj-nixos-system-aitherdev-26.05.20260910.d58a46e`.

Final HTTPS checks verified the retained CA, unauthorized 401, authenticated
health, both limits sidebars, versioned copy module and minimal limits response.
Actual main allowance currently reports only the weekly 10080-minute window.
Router, portal, Codex and nginx are active. All five repositories and 17 curated
artifacts remain visible.

Previous profile 20/system 140 remain available. This additive, memory-only
follow-up changes no host/migration/state contract, so prior VM/rollback evidence
remains applicable and was not repeated. All intended work is deployed; no
branches were merged and the session remains open for user review.
