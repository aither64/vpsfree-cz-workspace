# gh-runner5 rollout

Prepared by implementer1 on 2026-12-08. Live checks below were read-only;
activation, registration mutation, builds and integration were not performed.
Lead owns the machine claim, activation and integration. Configuration source,
final head, complete input graph and build receipts belong to
[review-packet.md](review-packet.md); see [design.md](design.md) for intent.

## Preflight proof

Checks at approximately 19:51–19:56 UTC used
`ssh -o BatchMode=yes -o ConnectTimeout=10 -o StrictHostKeyChecking=yes root@gh-runner5.int.vpsadminos.org`.
DNS returned `172.16.4.41`; live `hostname -f` returned exactly
`gh-runner5.int.vpsadminos.org`. Configuration selector is
`org.vpsadminos/int.gh-runner5` in `vpsadminos-org-configuration`.

| Check | Result |
| --- | --- |
| Runner unit | `github-runner-runner.service`, loaded, inactive/dead, MainPID 0, enabled; no mask or drop-ins |
| Current, booted and profile system | All `/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961` |
| Profile root | `/nix/var/nix/profiles/system -> system-3-link`; retain this generation for rollback |
| Previous generation | `system-2-link -> /nix/store/7lq8sk8cvimisiy8dv90ss6w56sixqqw-nixos-system-gh-runner5-26.05.20261204.64ac961` |
| CPU | GenuineIntel, Intel Xeon E5-2630 v4, VT-x/vmx, x86_64 |
| KVM | `/dev/kvm`, character device, mode 0666 root:kvm; readable and writable as `github-runner` |
| Prepared token | `/private/gh-runner/token.txt` exists, regular file, 0600 root:root; contents never printed |
| Persisted registration | `/var/lib/github-runner/runner/.runner`: agentId **12459**, agentName `gh-runner5.int.vpsadminos.org`, poolId **3**, poolName `vpsAdminOS runners`, gitHubUrl `https://github.com/vpsfreecz` |
| Old declarative registration | `.nixos-current-config.json`: `extraLabels=[]`, `noDefaultLabels=false`, name/group as above |

The prepared token was checked only in a remote nontraced shell for PAT shape to
decide whether the exact read-only API endpoint could be used. It was not
PAT-shaped, so no API request was made with it. Existing ordinary org-runner API
access returned 403 in the architect investigation; it was not retried. The
current existence/status of remote ID 12459 is therefore unknown. If that record
remains, stock unattended registration with `replace=false` can encounter the
same-name conflict. This is handled by the one-time option below, accepted by
lead; absence of runner-admin API access need not block the first registration.

Read-only commands included `systemctl show` (state, paths, ExecStartPre),
`readlink -f`, `lscpu`, `stat`, `id`, `runuser -u github-runner -- test -r/-w
/dev/kvm`, and an allowlisted JSON projection of `.runner`. Never read
`.credentials`, `.credentials_rsaparams`, `.current-token` or `.new-token` into
output. Remote jq is absent; the `.runner` file has a UTF-8 BOM, so the local
projection used Python `decode("utf-8-sig")`.

## Evidence and recovery

The installed stock unconfigure script removes **all** old state-directory
contents on config/token changes and always cleans the runtime work directory:
`/var/lib/github-runner/runner` and `/run/github-runner/runner`. Its registration
cleanup explicitly leaves the remote record. Preserve needed old diagnostics
before starting the new service; registration credentials must stay private.
The service's persistent logs live at `/var/log/github-runner/runner`.

Shared `/ci` evidence is a bind mount of
`/var/cache/github-runner-test-state`, outside those cleaned directories. It
contains these retained directories, which must remain untouched:

- `os-test-runner-19884793-47639416353-1` (about 1.7 GiB)
- `os-test-runner-109335108-48123962000-1` (about 90 KiB)
- `os-test-runner-109335108-48057178753-1` (about 4.6 GiB)

No old runner private `/tmp` directory or active job marker was found. No
evidence was moved or deleted. Keep the existing system-3 profile generation
and prepared output rooted throughout verification/recovery. If activation or
registration fails, stop the service and retain the machine claim while
reconciling effects. Rolling back to the old generation restores a general-CI
configuration: keep the runner stopped; do not casually start it after rollback.

## Lead activation commands (prepared, not executed)

Preconditions: final committed/reviewed configuration, successful targeted build,
copied output and exact generation receipt, recovery roots retained, and held
machine claim for the selector above. Complete builds and copies before taking
the claim. In the own-session configuration worktree, the standard commands are:

```sh
nix develop -c confctl build org.vpsadminos/int.gh-runner5
# Set RUNNER_GENERATION to the exact successful build generation from its receipt.
nix develop -c confctl deploy --yes --generation "$RUNNER_GENERATION" --copy-only org.vpsadminos/int.gh-runner5
```

Under the lead's held machine claim, immediately recheck that the service is
inactive/dead with MainPID 0, hostname matches, and the old system paths above
remain current. A concurrent start or changed system is an abort condition to
reconcile before activation. Preserve the existing stop until the exact new
configuration activates. No separate mask is needed for this sequence.

For one-time same-name registration replacement, run these **on the target**
while the service is still stopped. The drop-in contains no secret:

```sh
systemctl show github-runner-runner.service -p ActiveState -p SubState -p MainPID
install -d -m 0755 /run/systemd/system/github-runner-runner.service.d
printf '[Service]\nEnvironment=ACTIONS_RUNNER_INPUT_REPLACE=true\n' > /run/systemd/system/github-runner-runner.service.d/90-livepatch-register-once.conf
systemctl daemon-reload
```

Then activate the exact prepared generation from the configuration worktree:

```sh
nix develop -c confctl deploy --yes --generation "$RUNNER_GENERATION" org.vpsadminos/int.gh-runner5 switch
```

Activation may start the revised service. If it remains inactive after successful
activation, first confirm the new system/unit and label arguments, then start
`systemctl start github-runner-runner.service`. Do not start the old generation.
The generated configure script must contain `--labels intel-kvm`,
`--no-default-labels`, the exact name and `--runnergroup 'vpsAdminOS runners'`.

Runner 2.338.2 supports the nonsecret environment input
`ACTIONS_RUNNER_INPUT_REPLACE=true`: `CommandSettings` reads the
`ACTIONS_RUNNER_INPUT_` prefix, `TestFlag`/`GetReplace` consult it, and
`ConfigurationManager` replaces the same-name agent into the selected pool.
`RunnerServer.GetAgentsAsync(name)` searches across all organization pools.
This operation assumes the exact FQDN `gh-runner5.int.vpsadminos.org` uniquely
identifies this runner throughout the organization; that remote uniqueness was
not independently verified. Preserve post-start verification of the exact name
and pool 3 / `vpsAdminOS runners`. Replacement can retain agentId 12459, so an
unchanged ID does not imply a stale record. This uses the stock NixOS
registration scripts and the prepared token; there is no permanent `replace`
configuration. Exact upstream source:
[CommandSettings.cs](https://github.com/actions/runner/blob/v2.338.2/src/Runner.Listener/CommandSettings.cs)
and [ConfigurationManager.cs](https://github.com/actions/runner/blob/v2.338.2/src/Runner.Listener/Configuration/ConfigurationManager.cs).

After the first successful registration, immediately remove only this drop-in:

```sh
rm /run/systemd/system/github-runner-runner.service.d/90-livepatch-register-once.conf
systemctl daemon-reload
systemctl show github-runner-runner.service -p ActiveState -p SubState -p MainPID -p DropInPaths
readlink -f /run/current-system
readlink -f /nix/var/nix/profiles/system
```

Removing the input does not require restarting a running listener. On failure,
stop the retrying service and remove the drop-in before a later retry; diagnose
the specific registration/token error without revealing secrets. Runtime masks
alone should not be assumed effective here: the live unit is an
`/etc/systemd/system` symlink, which precedes `/run/systemd/system` in unit
lookup. No mask was created during preflight.

## Verification and remaining gaps

Record exact deployed current/profile store paths, deployed Git head/input graph,
unit scripts, registration success and new `.runner` allowlisted identity. Use
`systemctl show` and inspect a bounded, credential-redacted journal excerpt from
`journalctl -u github-runner-runner.service --since <activation-time> --no-pager`.
Successful registration and `Listening for Jobs` establish listener readiness;
the new `.nixos-current-config.json` and generated configure arguments establish
the requested no-default-label policy. Confirm the temporary drop-in is gone
and the three `/ci` evidence directories remain.

If authorized runner-admin access is available, the exact runner endpoint is
`GET /orgs/vpsfreecz/actions/runners/<new-agentId>`; output only
id/name/os/status/busy/labels. Verify online, only `intel-kvm`, no `self-hosted`,
`Linux` or `X64`. Group/name must match the persisted metadata, even if the
successful replacement retained agentId 12459.

Without admin access, remote labels/no-duplicate evidence remains an explicit
gap; do not claim the API was verified. One intended Intel qualification row
may supply functional runner/KVM evidence under the existing monitor workflow.
Device access alone is not proof of a successful VM qualification. A full suite
is unnecessary to establish generic `self-hosted` selector exclusion. Lead owns
the final acceptance, approved integration and fresh remote ancestry proof,
then machine-claim release; preflight does not close this session.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-08-runner-livepatch-repurpose/).

## Detached integration target preparation

implementer1 prepared this distinct scratch checkout outside any repository
claim; no merge/default-ref update or push was performed:

```text
cwd: /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-08-runner-livepatch-repurpose/vpsadminos-org-configuration-merge-target
detached HEAD/base: 2ddbd78421772bdf0ae793f64ec609876ba26711
reviewed feature head: 121793fecde95ab4f4a01d36b88558d158f1cebd
origin: git@github.com:vpsfreecz/vpsadminos-org-configuration.git
```

Fresh `fetch origin master` and `ls-remote` show remote master at that base and
the published session branch at that feature head. The feature descends from
the base and contains one commit. Its hook/configuration/lock/Gemfile files are
unchanged. Target `git status --porcelain=v1` is empty. The declared
`nix develop` tools environment initialized target-local `.bundle`/`.gems`;
`bundle check`, ordinary post-merge/pre-push hook entry points and signature
verification passed. Existing common hooks remain installed, signature
verification is 1, and no hook-disable environment or custom hooksPath was used.
No shared hook setup was changed; implementer0 was notified of preparation.

After deployed verification, lead may run this single argv in the exact cwd
above under its short repository merge claim. A stale base or any failure
requires stopping, reconciling effects and releasing the claim before repair.
This command retains ordinary hooks and uses a non-force SSH push:

```sh
nix develop -c sh -ec '
expected_base=2ddbd78421772bdf0ae793f64ec609876ba26711
expected_head=121793fecde95ab4f4a01d36b88558d158f1cebd
test -z "$(git status --porcelain=v1)"
test "$(git rev-parse HEAD)" = "$expected_base"
test "$(git ls-remote origin refs/heads/master | cut -f1)" = "$expected_base"
test "$(git rev-parse refs/heads/2026-12-08-runner-livepatch-repurpose)" = "$expected_head"
git merge-base --is-ancestor HEAD "$expected_head"
git merge --ff-only "$expected_head"
git push origin HEAD:refs/heads/master
test "$(git ls-remote origin refs/heads/master | cut -f1)" = "$expected_head"
test "$(git rev-parse HEAD)" = "$expected_head"
test -z "$(git status --porcelain=v1)"
'
```

The lead must inspect the remote-proof result before releasing repository
ownership, and release before CI, tracking writes or checkout cleanup. This
target has no branch ref of its own; its detached head will advance during the
ordinary merge while the published feature branch remains retained.

## Bounded post-deployment check (prepared, not executed)

Lead runs this immediately after successful activation and removal of the
one-time drop-in, while its machine claim remains held. It reads no token or
credential files, emits no environment, and reduces journal output to fixed
readiness phrases. The journal window is the last ten minutes and 200 lines.

```sh
ssh -T -o BatchMode=yes -o ConnectTimeout=10 -o StrictHostKeyChecking=yes root@gh-runner5.int.vpsadminos.org 'bash -se' <<'VERIFY'
set -eu
hostname -f
readlink -f /run/current-system
readlink -f /nix/var/nix/profiles/system
systemctl show github-runner-runner.service -p ActiveState -p SubState -p MainPID -p DropInPaths
sed -nE '/^[[:space:]]*"(agentId|agentName|poolId|poolName|gitHubUrl)"[[:space:]]*:/p' /var/lib/github-runner/runner/.runner
grep -oE '"(noDefaultLabels|extraLabels|name|runnerGroup)"[[:space:]]*:[[:space:]]*(\[[^]]*\]|"[^"]*"|true|false)' /var/lib/github-runner/runner/.nixos-current-config.json
configure_script=$(systemctl show github-runner-runner.service -p ExecStartPre --value | sed -nE 's@.*argv\[\]=(/nix/store/[a-z0-9]{32}-github-runner-runner-configure\.sh).*@\1@p')
test -n "$configure_script"
printf 'configure_script=%s\n' "$configure_script"
sed -nE '/^[[:space:]]*--(labels|no-default-labels|name|runnergroup)([[:space:]]|$)/p' "$configure_script"
test ! -e /run/systemd/system/github-runner-runner.service.d/90-livepatch-register-once.conf
printf 'one-time-drop-in=absent\n'
for evidence_dir in os-test-runner-19884793-47639416353-1 os-test-runner-109335108-48123962000-1 os-test-runner-109335108-48057178753-1; do
  test -d "/var/cache/github-runner-test-state/$evidence_dir"
  printf 'retained-ci=%s\n' "$evidence_dir"
done
journalctl -u github-runner-runner.service --since '10 minutes ago' --lines=200 --output=cat --no-pager | grep -oE 'Connected to GitHub|Runner successfully (added|replaced)|Listening for Jobs' | sort -u
VERIFY
```

Expected: exact FQDN; current/profile equal the successful new build's toplevel;
active/running with nonzero MainPID; `.runner` name
`gh-runner5.int.vpsadminos.org`, poolId 3 / `vpsAdminOS runners`, URL
`https://github.com/vpsfreecz` (agentId may remain 12459); config
`noDefaultLabels:true`, `extraLabels:["intel-kvm"]`, same name/group; generated
flags `--labels intel-kvm`, `--no-default-labels`, exact name/group; no one-time
drop-in; all three retained directories; connection/registration readiness and
`Listening for Jobs`. A one-job listener may transition between invocations;
report such a state and inspect the bounded readiness evidence rather than
claiming a failed or successful listener from MainPID alone. This command does
not establish remote API labels/uniqueness or run a VM qualification.

## Executed post-deployment verification

implementer1 ran the exact bounded command above **once** at approximately
2026-12-08 20:13 UTC, after the lead reported successful activation of generation
`2026-12-08--21-05-56` and removal of its one-time drop-in. The lead retained
machine claim `989a228e-019c-459b-863a-c27c4e854a0f`. Command exit: **0**.

- Live hostname: `gh-runner5.int.vpsadminos.org`.
- Current system and `/nix/var/nix/profiles/system` both resolve to
  `/nix/store/mdb2iwjzsyrsq1p3g216j1ggp1gacah1-nixos-system-gh-runner5-26.05.20261205.3c1b4ae`.
- Unit state: active/running, MainPID **1442**; `DropInPaths` empty and
  `90-livepatch-register-once.conf` absent.
- New `.runner`: agentId **12483**, agentName `gh-runner5.int.vpsadminos.org`,
  poolId **3**, poolName `vpsAdminOS runners`, gitHubUrl
  `https://github.com/vpsfreecz`.
- Persisted declarative registration: `extraLabels=["intel-kvm"]`,
  `noDefaultLabels=true`, exact name and runner group.
- Live configure script
  `/nix/store/k9zq0a4q7r2clh0b7a40glkzhm57aciy-github-runner-runner-configure.sh`
  has `--labels intel-kvm`, `--no-default-labels`,
  `--name gh-runner5.int.vpsadminos.org` and
  `--runnergroup 'vpsAdminOS runners'`; no additional labels.
- All three listed `/var/cache/github-runner-test-state` directories remain.
- Fixed journal readiness phrases observed: `Connected to GitHub`,
  `Runner successfully added`, `Listening for Jobs`.

This verifies the deployed generation, restricted local registration
configuration, successful registration/listener readiness, removal of the
temporary replacement input and retained evidence. No token, credentials,
environment or unfiltered journal was emitted. No API probes, live mutations
or repeated checks were performed. Remote administrative label/duplicate
inspection and a functional VM qualification remain unperformed; they are not
claimed by this result. Lead owns deployment acceptance, approved integration,
fresh remote lineage proof and machine-claim release.

## Integration and release receipt

The following facts are supplied by the lead's completed operation report;
implementer1 performed no additional Git/live reads or mutations for this receipt.

The lead integrated `vpsadminos-org-configuration` into remote `master` under
repository claim `16db6f7a-f1e7-4e27-a285-70e85cc1789e`, using the prepared clean
detached target. The fresh target remained
`2ddbd78421772bdf0ae793f64ec609876ba26711`; the final range contained one commit
and one changed file. Ordinary fast-forward merge, required hooks and SSH push
succeeded. Fresh remote master equality was proven at
`121793fecde95ab4f4a01d36b88558d158f1cebd`. Repository ownership was released at
**2026-12-08 20:14:22 UTC**, before records or cleanup.

The deployed, reviewed and integrated feature heads are that exact same commit;
there was no rebase or equivalence mapping, and no additional unmerged dependency
lineage. Complete actual source/input graph and store-path receipts remain in
[review-packet.md](review-packet.md), including the stale confctl metadata caveat.

After proving that `/nix/var/nix/profiles/system-4-link` protects the exact
deployed output
`/nix/store/mdb2iwjzsyrsq1p3g216j1ggp1gacah1-nixos-system-gh-runner5-26.05.20261205.3c1b4ae`,
the lead removed only the two temporary remote GC-root links. The old system
profile generation remains available; this caused no service mutation. All
command effects were settled.

The lead checked authoritative held status for exact machine claim
`989a228e-019c-459b-863a-c27c4e854a0f`, then released it at
**2026-12-08 20:15:00 UTC** and verified resulting `released` status. Deployment
verification and exact integrated lineage were established before release. The
previously declared remote-API and VM-qualification limitations remain; no
additional qualification or API check is required for this rollout. Claim
release does not close this session or authorize worktree removal.
