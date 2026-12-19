# Authenticated halt silences — design and verification brief

**Accepted design: one configuration package, owner `implementer0`.**
Base `vpsfree-cz-configuration` `24d5ab39dad1cfc6e078285010e3bc639f3e7d93`.
Only change `configs/node/halt-silence.nix`. Add
`--http.config.file=${httpConfigFile}` next to `--alertmanager.url` in the
existing `amtool silence add` loop, using the existing immutable file path,
not `/etc/amtool/config.yml` (a different format). A short nearby Nix comment
can explain that `amtool` discovery depends on the caller's XDG environment.
No other code dependency, new test framework or concurrent file owner. Lead
controls release, commit window, review and any subsequent operations.

## Evidence and limits

- `cluster/cz.vpsfree/nodes/stg/node1/{module,config}.nix` selects `staging`
  and imports `../common.nix` → `nodes/common/all.nix:38` → `configs/node/`
  → `default.nix:6` → `halt-silence.nix`. The module writes an amtool defaults
  file under `/etc/amtool/config.yml`, whose `http.config.file` points at a
  generated HTTP client config. That config specifies Basic auth with an
  existing account and runtime `password_file` `/var/secrets/alertmanager-http-password`.
  The hook supplies URLs and silence arguments itself **but not that HTTP
  config**. History: `99c8189f`, `cfd692ae` (2023-05-24: add hook, shorten
  timeout); `f4ab7c81` (formatting). No recent hook logic change.
- `flake.nix:36–41,93–102` and `flake.lock`: `5f8c427c` (2026-12-14) moved
  staging nixpkgs `64ac961a` → `66c57d8321982360dbdfea29dc7815778ae28b97`.
  The two locked `pkgs/by-name/pr/prometheus-alertmanager/package.nix` sources
  select 0.31.1 → 0.35.1. The new derivation builds `cmd/amtool` directly;
  its UI copy and shell completions don't change the CLI or wrap its lookup.
  Production now selects the same nixpkgs revision; pins are not deployment proof.
- Upstream `prometheus/alertmanager`: v0.31.1 `cli/root.go:48` used user
  defaults then `/etc/amtool/config.yml`. PR #5073 (`1a06e1e5624a`, 0.35.0
  changelog) also changed non-Windows discovery. In v0.35.1
  `cli/root_others.go:23–38` uses `os.UserConfigDir()` then, for a nonempty
  `XDG_CONFIG_DIRS`, **only its first element in place of `/etc`**. Missing
  defaults are skipped (`cli/config/`, `NewResolver`); `cli/root.go:103–128,157–184`
  uses the HTTP config when selected. Both versions support the explicit flag.
- Pinned vpsAdminOS `3ea0a637f204731659893786663529fe1e56b86e`
  `os/modules/nixos-modules.nix:21,26,30` imports nixpkgs
  `nixos/modules/{programs/environment.nix:26–43,config/shells-environment.nix:14–33,231–256,programs/bash/bash.nix:133–138,156–176}`.
  Normal shell initialization exports `XDG_CONFIG_DIRS` starting with
  `/etc/xdg`. `os/modules/system/boot/runit/{default.nix:514–528,635,halt.rb:233–287}`
  installs the hook and forks/execs it with `HALT_*`, inheriting the caller
  environment after successful container shutdown and before `runit-init`.
  A hook failure is warned about, not a shutdown veto.
- Thus in this environment without suitable user/XDG defaults, 0.35.1 looks
  for `/etc/xdg/amtool/config.yml`, misses the configured `/etc/amtool/config.yml`,
  and can still send the explicit URL request without Basic auth.
  `cluster/cz.vpsfree/containers/prg/proxy/config.nix:183–198` requires HTTPS
  and the same `/private/nginx/alerts.htpasswd` on both hosts (`2371ea97`),
  forwarding to the respective internal Alertmanager. Both `int.alerts{1,2}`
  configs allow the proxy. This is a concrete client-side failure path for
  both 401s, not proof of the exact running generation, caller environment,
  rejecting process or secret validity. An unset XDG list falls back to
  `/etc`; credential drift can independently produce a 401. No private data
  or target state is needed or inspected here.

## Invariants and acceptance

Keep TLS verification, the same HTTPS destinations in order, and password-file
indirection. No credential values in Nix/store, argv, URLs, logs or evidence;
no alternate endpoint, auth relaxation, credential change or secret handling
in shell. Do not edit the proxy, OS, inputs, interactive defaults or the separate
`environments/deploy.nix` tooling. Fix the unattended command, not the global
environment. An explicit HTTP flag takes precedence over defaults; it does not
disable parsing of unrelated caller config errors.

Only `pre-system` acts. Retain the single FQDN equality matcher, author,
action/reason comment, 20-minute duration and 5-second timeout per attempt.
First success exits zero without touching the next peer; any failure tries the
second and two failures return the last status. Never silently succeed on
missing credentials. No schema, persisted format, API, matcher or service
ordering changes; old and new nodes can coexist.

## Checks and rollout (instructions, not authorization)

1. Quick, local: in the pinned dev environment check the one-file diff,
   `git diff --check`, Nix parse/format and required hooks. Evaluate/render the
   actual module with inert substitutions or inspect the resulting hook with
   an argv-capturing stub. Check non-`pre-system` skips; first success, failure
   then success, and two distinct failures; verify both attempts use the same
   generated HTTP config and existing arguments. No invocation against site URLs.
2. Isolated regression: use the staging 0.35.1 `amtool`, clean home, synthetic
   defaults/password file and loopback-only fake HTTP responder. Compare the
   old call when XDG discovery misses the defaults (unauthenticated 401) with
   explicit HTTP config (authenticated `POST /api/v2/silences`, simulated success).
   Include a discoverable-default control. Only report boolean auth checks and
   statuses. Keep fixtures disposable. Report exact base/head, changed files,
   checks and gaps, full branch history and no migrations to the lead.
3. Independent final review after committed quick checks. Longer verification
   when authorized: pinned `nix develop` → `confctl build cz.vpsfree/nodes/stg/node1`
   for integration, no activation. Follow monitoring/retention rules, stop on
   unexpected local kernel builds. Neither a build nor a mock checks live secrets.
4. Future approved rollout only: retain prior generation, confirm the node's
   private password file is provisioned and readable and proxy account aligned
   via normal secret management without revealing values. Stage node1 first;
   confirm active hook references the intended config and observe an already
   scheduled shutdown for success/expected narrow silence and expiry. No test
   reboot, live writes, probing or forced failover. If 401s persist pause rollout,
   check deployed revisions and credential provisioning with operators; don't
   bypass authentication. Roll out shared node configuration incrementally;
   no server or fleet-wide coordinated update. Restore the prior node generation
   to recover (may restore the discovery problem); existing silences expire normally.

## Isolated client verification — 2026-12-19

All seven cases passed using the staging pin's exact Nix output
`/nix/store/s49vhmphk2drwk4gw8wmqq2xw8zgsd1h-alertmanager-0.35.1/bin/amtool`.
Ran `amtool silence add` with the hook arguments, synthetic defaults and a
disposable password file under `bwrap --unshare-all --clearenv` with a clean
home and only loopback networking. The first fixture expected a POST first;
the corrected fixture handled `GET /api/v2/status` before `POST /api/v2/silences`.

| HTTP config | Environment | Mock response to both requests | Exit |
| --- | --- | --- | --- |
| Implicit | Profile (`/etc/xdg` first) or `/etc/xdg:/etc` | No auth, 401 | 1 |
| Implicit | XDG list unset | Correct Basic auth, 200 | 0 |
| Explicit | Profile, unset, or unset with a different default HTTP config | Correct Basic auth, 200 | 0 |
| Explicit | Profile, missing password file | No requests | 1 |

Every POST retained the single literal FQDN equality, author, two-paragraph
comment and 20-minute duration. This checks client behavior, not the rendered
hook, deployed environment, TLS or real credentials. No live requests were made.
