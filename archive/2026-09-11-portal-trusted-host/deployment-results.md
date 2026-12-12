# Deployment and rollback verification

Deployed to aitherdev on 2026-09-11 from the retained feature worktrees.
No default branches were merged and the session remains open.

## Selected revisions

| Repository | Final revision |
| --- | --- |
| codex-web | b01063d805b5604b91bc0ad9b9e32800ad9429cc |
| dev-workspace | ab4f3dd90aaca4330d656111cf848a95f76cf05d |
| vpsfree-dev-workspace | 467de83922b387cb4ef5b6af26d5fc5aa10ebb68 |
| workspace | 007e9906a2bca262127e096765b77bb4aec16a21 |
| vpsfree-cz-configuration | dddcab2cc8236ece6a21e345342af2fb8745b918 |

The workspace package and NixOS host-module deployment contract both select
runtime ab4f3dd. Its sandbox contract check passed with 3 tests and 14 assertions.

## Local integration

Generic results are recorded in generic-integration-results.md. Organization
`nix flake check --print-build-logs` passed in 166 seconds at 3befe05 with generic
5fac440: 210 Ruby tests, 1,884 assertions, no failures/errors, one declared
supplementary-group skip. Subsequent changes only configure CI's binary cache
and update equivalent source pins.

The organization host-migration VM passed on final 467de839 with generic
ab4f3dd. Build plus test took 205 seconds; the KVM test script took 53.15 seconds.
Forward migration, reconciliation and reverse migration preserved metadata,
CA, password, authentication and TLS-pair contents. No kernel source build ran.

The final workspace package and final aitherdev system both built successfully.
Configuration pins were generated through confctl; its Nixfmt and commit hooks
passed, with the expected generated-message width warning.

## Live checks

- `workspace-host switch --source <workspace worktree>` selected profile 20:
  `/nix/store/8fp1s15swd9bmw0661r3qwhrsgih3vhv-dev-workspace-0.2.0`.
- `confctl deploy --generation 2026-09-11--15-51-36` passed dry activation and
  switch. Both configured health checks passed.
- Final system generation 140:
  `/nix/store/jyy6nbapj5rfjfalw4spbvp61g26xr1v-nixos-system-aitherdev-26.05.20260910.d58a46e`.
- HTTPS verified against the retained CA. Unauthenticated access returns 401;
  authenticated health returns OK. The redesigned sidebar, shared timestamp
  module and live session-details endpoint are served. All five repositories
  and curated artifacts are present.
- Router, portal, Codex App Server, nginx and weekly renewal timer are active.
  Explicit execution of the certificate-renewal service succeeds.
- Private comparisons confirmed unchanged password, htpasswd, CA key, CA
  certificate and public CA contents. Legacy PKI files, directories and links
  remain unchanged. Comparison files were transient and removed after testing.

## Live rollback

`workspace-host rollback` restored profile 19 and its retained Codex 0.154.0;
router, portal and App Server remained healthy. The helper restored idle terminal
clients. It reported existing unrelated legacy-worktree registration warnings;
those worktrees were left alone.

The retained system 139 was activated with `switch-to-configuration test`.
HTTPS authentication and health checks passed with the old profile and system.
Credential and legacy PKI comparisons still matched. The normal profile switch
and confctl deployment then restored profile 20 and system 140. Final HTTPS,
service, renewal and preservation checks all passed again.

Previous generations and all feature branches remain available. The initiative
has not been archived, stopped or integrated into any default branch.
