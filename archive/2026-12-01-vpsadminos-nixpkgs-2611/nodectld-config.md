# CONFIG nodectld deployment check

The registered CONFIG worktree is `configuration-nodectld-health`, on branch
`2026-12-13-nodectld-health` from canonical CONFIG master
`6dd6cb5c477783809474d8877115584434e64c78`. The health check commit is
`bd35030a9f3c0c10192bd24bb84ea000e1fbbe7d`, tree
`910531c617dcc634b3761b934d18460543a74cc2`. It adds 20 lines in three files.
The provider lock was `528dba356fce31ff2ecb0a0b2ea9383e1f2d7e38` at the
health-check commit. A separate generated commit pins the package fix.
There are no migrations.

## Health check

The DNS hosts `ns0` through `ns4` enable nodectld in their common DNS service
module. Their shared DNS health configuration now imports the same check as
the NixOS mailer `int.vpsadmin1`. The mailer's existing systemd unit check,
the DNS queries, and the vpsAdminOS default checks are preserved. Full Confctl
machine metadata comparison changed only the six NixOS registration rows.
The final common placement produces byte-identical metadata to the tested
explicit registration. [Coverage](nodectld-config-evidence-1/metadata-result.txt)

The check runs `/run/current-system/sw/bin/timeout --kill-after=1s 5s
/run/current-system/sw/bin/nodectl ping` on the selected machine. The CLI's
read-only local socket RPC must exit zero and print exactly `pong` with a
newline. A connecting client can hang in the protocol, so each attempt has
its own deadline. Confctl retains its ordinary 60-second retry window and
three-second cooldown. The command checks socket responsiveness, with no
state-changing RPC or database query.

## Quick checks

Normal Overcommit hooks and the final Git diff check passed. A local fixture
used the actual pinned Confctl `deploy_one_by_one`, `run_health_check_loop`,
`RunCommand` and process execution. It replaced copy and activation with local
recording and mapped the client to a disposable process. Ready and
second-attempt startup continued to the next machine. A disconnected process,
`pong` with status 1, wrong output with status 0, and a hung process terminated
with status 124 all made normal Confctl stop before the next machine. The
fixture shortened retry timing while retaining the configured per-call limit
and output/status checks. The first fixture used a relative log path and
stopped before the health command. The corrected run used an absolute path.
[Process and Confctl evidence](nodectld-config-evidence-1/deploy-health-result-final.log)

The fixture covers the enabled NixOS registration and default noninteractive
Confctl behavior. Existing explicit skip and keep-going options still apply.
The provider's source and frozen bundle checks are recorded separately.
[Provider evidence](nodectld-package.md) ·
[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)

## Composed source for review

The confirmed published provider fix is
`1fe3b39d769ab563a59ec6506fea367b2ab37faa`. The ordinary `confctl inputs
channel set --commit vpsadmin vpsadmin` operation with that revision updated just
`vpsadminServices` in commit `3b3847d5ef47c63fa86aefd76db0939df3aaee05`,
tree `be8551151902c83e9dc1853a1f929d03c947c24c`. The generated lock SHA256 is
`2585bb10a835bf50adf3d20c1ec71383102f92df0cf5e168b6774d3c81234b3a`.
The other eighteen input roots are unchanged. The WebUI and notification
follow edges still select `vpsadminServices`. Normal hooks passed. The
config history is one health-check commit and one generated pin, with no
obsolete changes or migrations. [Lock scope](nodectld-config-evidence-1/lock-scope.txt)

The exact final ns0 composition evaluated in 15 seconds. It keeps stable
nixpkgs `66c57d83` and the selected vpsAdminOS `9f346619`. The native daemon
unit points to the store output
`/nix/store/d616756077hmvrg90vnlzdx3c10zvgbm-nodectld-4.2.1`, and the system
profile selects `/nix/store/id5c7y0ixqd8w4cwdafqqf0sfyf0yqa2-nodectl-4.2.1`
and the unchanged coreutils-full package that provides `timeout`. Both
nodectld and nodectl derivation and output identities equal the provider's
composed 26.11 package projection. The projected ns0 system output is
`/nix/store/1flkpmfwcjys9kfgm5vaw7l6j71vqyg0-nixos-system-ns0-26.11.20261211.66c57d8`.
The host build below consumed these exact inputs.
[Exact ns0 plan](nodectld-config-evidence-1/ns0-final.json)

Independent review accepted the combined health check and provider pin.
The provider owner built and rooted the two package outputs and retains
the separate OS watchdog and variant checks. The CONFIG owner took the
26.11 packaged socket check after confirming it had never started. The
initial local Confctl fixture supplies the deployment error-path evidence.
Production deployment remains with the operator.

## Published source and ns0 build

Canonical SSH verified feature `2026-12-13-nodectld-health` at reviewed
`3b3847d5ef47c63fa86aefd76db0939df3aaee05`, with master at `6dd6cb5c` at the
time of the read. The exact base-to-head comparison was captured in the
portal. [Publication refs](nodectld-config-evidence-1/config-published.refs)

The clean feature worktree launched `confctl build --yes --max-jobs 2
--cores 4 cz.vpsfree/containers/ns0` at 22:25:06 CET. Its dry plan selected 36
ordinary system and configuration derivations and 11 ordinary substitutions
(5.7 MiB transfer, 21.4 MiB unpacked). The provider outputs were already
available and the plan selected no kernel compilation.
[Build plan](nodectld-config-evidence-1/ns0-build.plan.stderr)

The command completed in 66 seconds and retained Confctl generation
`2026-12-13--22-25-30` for `cz.vpsfree/containers/ns0`. The rooted system is
`/nix/store/1flkpmfwcjys9kfgm5vaw7l6j71vqyg0-nixos-system-ns0-26.11.20261211.66c57d8`
and the rooted rollback program is
`/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`. The realized
metadata reports clean CONFIG revision `3b3847d5`. The installed unit matches
the raw planned unit text byte for byte and selects the exact `d6167560`
daemon. The earlier saved text had one extra newline from `jq -r`. Reading
with `jq -j` removed the added newline at extraction. The system profile
resolves `nodectl` to the exact `id5c7y0i` package's executable and supplies
GNU `timeout` from `coreutils-full-9.12`.
[Build transcript](nodectld-config-evidence-1/ns0-confctl-build.log) ·
[Generation and inputs](nodectld-config-evidence-1/ns0-build-identity-final.txt) ·
[Realized byte and path checks](nodectld-config-evidence-1/ns0-realized-readback.log)

## Packaged control-socket check

The registered disposable fixture ran as root inside private user, mount
and network namespaces. It mounted a fresh `/run` and pointed its
`/run/current-system` at the built ns0 system. The first launch stopped
before starting Ruby because `findmnt` reported both stacked `/run` mounts.
The corrected check identified the fixture mount by its unique source name
and verified that it masked the original `/run` before starting the listener.

The server ran the exact packaged daemon binstub's frozen Bundler setup and
the unmodified `NodeCtld::RemoteControl` and `Ping` handler from its
`libnodectld` gem. It bound the default `/run/nodectl/nodectld.sock` with
mode `0600`. The installed ns0 `timeout` and `nodectl ping`, invoked with
the exact health-check argument vector, exited `0` with `pong\n` and empty
stderr. After the server exited and was reaped, both `ping` and `status`
exited `1` with empty stdout and `Cannot connect to nodectld` on stderr.
The fixture removed its socket, exited `0`, and its service registration
was retired. The host `/run` mount inventory matched before and after.

This verifies the packaged local control protocol and CLI failure behavior.
Full daemon initialization and successful DB-backed `status` remain outside
this fixture. The test did not read production credentials, activate ns0,
or contact production services. The lead independently fast-forwarded and
verified CONFIG master at `3b3847d5` and vpsAdmin master at `1fe3b39d`.
[Socket transcript](nodectld-config-evidence-1/ns0-control-socket.log) ·
[Fixture retirement](nodectld-config-evidence-1/ns0-control-service-stop.json) ·
[CONFIG merge](nodectld-config-evidence-1/merge.log) ·
[Provider merge](nodectld-package-evidence-1/merge.log)
