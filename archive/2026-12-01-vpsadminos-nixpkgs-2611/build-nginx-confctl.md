# Build-host nginx recovery, confctl

The deployed nginx 1.30.9 binary
`/nix/store/mdl6qgwb257s6ap2ni8gc838khfpahsh-nginx-1.30.9/bin/nginx`
rejects `/nix/store/wmcv728y26fgh76yxiqyxbw36bzfwsnv-nginx.conf:42`.
NixOS 26.11's nginx module writes line 4 from
`services.nginx.workerProcesses`, defaulting to `auto`. The confctl
netboot carrier's raw `appendConfig` wrote line 42.

## Independent review packet

Worktree `worktrees/2026-12-01-vpsadminos-nixpkgs-2611/confctl-build-nginx`,
branch `2026-12-13-build-nginx-worker-fix`, canonical
`git@github.com:vpsfreecz/confctl.git`. Complete series:

| Commit | Scope |
| --- | --- |
| `d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49` | Remote master baseline |
| `8125a889897d4ad6b7deea9f1d583ab7511fca8c` | Emit raw automatic worker sizing only when the NixOS worker option is absent |
| `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17` | Generated vpsAdminOS staging lock, `67fcc1737` → `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2` |

Final tree `cc67abadb96495f5a2938cb0ad16e29516ba09e8`. Complete diff is
`flake.lock` and `nix/modules/confctl/carrier/netboot/nixos.nix`, 33 insertions
and 14 deletions. The worker fix precedes adoption of the newer input.
No superseded patches, repeated input updates, or migrations. The flake
declaration still follows the upstream repository's default, confirmed as
`staging` over SSH, and root nixpkgs still follows its vpsAdminOS input.
The lock's selected nixpkgs is the exact `66c57d8321982360dbdfea29dc7815778ae28b97`.
The related transitive changes come from that vpsAdminOS lock.

High review risk because the product setting affects host startup and mixed
NixOS versions. Review general, architecture, scope and risk lanes. Assess
the exact option check, preserved vhost and access rules, explicit overrides,
native parser evidence, generated lock scope and full two-commit history.
The owning module comment records why the compatibility check exists.
Operational verification and recovery stay in session records.

## Targeted verification

- The standard NixOS config generator with the real confctl netboot module
  reproduced the duplicate on 26.11/66c. The new module removes just the
  second directive in the rendered output. The original confctl lock's
  older nixpkgs/8b8c has no worker-count option, so its projected config is
  byte-identical with one `auto`. An explicit 26.11 setting of `2` is the
  sole worker directive and unrelated `appendConfig` stays effective.
- The matching native parsers, nginx 1.30.9 and 1.30.4 respectively, returned
  successful `-t` for corrected modern default, modern override, and legacy
  configs. Tests used a private user, network and mount namespace, a disposable
  PID/log/temp directory and CLI-only `user root root;` to use the namespace
  UID mapping. The config bytes remained untouched. These are representative
  real module inputs and generated nginx text. Owner1 verifies the exact
  CONFIG build-host candidate separately.
- Nix parse, nixfmt 1.5.0, diff check, scoped lock assertions and normal
  Overcommit 0.73.0 passed. The first commit's message has a nonblocking 72-column
  warning and falls within the project's 80-column rule. The current-input
  declared shell used Ruby 3.4.13 and the unchanged locked bundle.
- The pre-refresh shell attempted a cold bootstrap and was interrupted.
  Its output is outside the result. The ordinary refreshed shell restored
  local tooling and signed the existing hook configuration. The user scoped
  verification to the essential carrier/nginx path.

Ignored receipts in `nginx-build-recovery-1/`:
`projection.json` SHA256 `c85c17930199e50ade0abd4b041b3f91221c8f51576d3a1a90ef2a02d53bde6c`,
`parser-success.log` SHA256 `7d28e34549ba45f098364aafd525f16d7395065cfb2193a12200f9fb79eec1dd`,
and `commits.log`. [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
