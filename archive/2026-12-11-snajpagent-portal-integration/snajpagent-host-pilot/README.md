# Installed snajpagent host pilot

Prepared for one disposable x86_64-linux NixOS test VM on aitherdev. The
fixture imports the published host module and boots its installed systemd
unit template. It uses the actual candidate in the guest closure through
`virtualisation.additionalPaths`, without selecting a user profile. The
inputs use the portal's existing Nix graph with a pilot-local native override.

| Input | Exact revision | NAR hash |
| --- | --- | --- |
| `aither64/dev-workspace` | `e8bbf7f99a9bae4eed3d0bbd29bf1963698b4904` | `sha256-qu3hYjlnEbGZxgaC/B9vQoYGt2wChII86Ywvv/vIQFE=` |
| `vpsfreecz/snajpagent` | `9a88bb9babba15f2af9715e324c8f60e9f860a41` | `sha256-9v4whNvGk5ilpclaycIRFGINGnYpdurSh1Bad4ol2I0=` |

`src/flake.lock` records the full graph and follows. Portal and VM nixpkgs is
`a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4`. Native nixpkgs is
`dd3cfcafd3168dacca0c76edcb40f60247041ade`. The pilot candidate has the same
Nix derivation as the published portal's `.#snajpagent-candidate` evaluated
with `--override-input snajpagent github:vpsfreecz/snajpagent/9a88bb9babba15f2af9715e324c8f60e9f860a41`.
The candidate's derivation is
`/nix/store/3dkvkf2rasgscma6sj144vilkkdmg9xv-dev-workspace-0.2.0.drv` and
its expected output is
`/nix/store/0yf8sxgdrbq1vg2880hr05m1ajifnxj3-dev-workspace-0.2.0`.
The exact native dependency is
`/nix/store/n7wac8bskfqnbny62p4zgqhn8c6mf9hq-snajpagent-0.99.9-9a88bb9b`.

## Run after lead handoff

Use one registered local verification watcher, with the session tracking
directory as cwd and this argv:

```text
["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-11-snajpagent-portal-integration/snajpagent-host-pilot/run.sh"]
```

The runner verifies the fixture source digests and cached kernel, prints the
dry-run plan and rejects a pending local kernel build. It builds and roots
the candidate first, then runs the NixOS test and verifies the result root.
The roots live under the session's `gcroots` directory beside this fixture
and have distinct `snajpagent-host-pilot-candidate-e8bbf7f9-9a88bb9b` and
`snajpagent-host-pilot-vm-e8bbf7f9-9a88bb9b` names. Use fresh attempt names if
an approved retry would collide. The candidate root preserves the selected
closure across any VM failure. Retain the earlier packaging and provider
roots until the lead accepts matching replacement evidence.

The aitherdev preflight found KVM API 12, Nix features `kvm` and `nixos-test`,
and `/nix/store/q0l4jdiipfm38m9xd5gra3yv3b6mzm03-linux-6.18.49/bzImage`.
The VM uses two cores, 2 GiB RAM and a 1.5 GiB writable disk with a
read-only store share. The test QEMU guest network is restricted and has no
private VLAN. The plan contains only the native/application rebuild and VM
assembly/test work, with the initial cache plan at about 53 MiB compressed
and no local kernel build. Budget roughly three to six minutes with the
observed cache; this is an estimate, not a cancellation deadline.

## Expected evidence

1. The workspace account calls the installed helper through scoped sudo. A
   real `LoadCredential` snapshot supplies the original frozen bytes and
   digest. Fresh helper inspect, systemd properties and authenticated Unix
   peer observation agree on boot, invocation, cgroup, PID and start tick.
2. The worker launcher accepts the staged lead through the actual wire with
   the candidate's bundled executable. Its private dotdir stays outside the
   scratch mounts, and the worker holds the exact canonical shared auth
   directory open. The empty auth directory and `model = none` need no
   credential, provider request or loopback provider server.
3. The worker and supervisor run as the configured UID and groups in the
   host user namespace and share one cgroup and mount namespace. An outside
   same-UID process attaches through the CLI, reads passive SV/1 on that
   same owner while attached, and detaches without changing the owner or its
   committed frontier.
4. Independent inside and outside sentinel paths prove both scratch binds.
   A stale invocation stop is refused while the exact invocation stays
   running. The exact stop proves terminal systemd state and a drained
   cgroup. The native session ID and journal bytes are unchanged and both
   backing scratch markers survive.

The watcher should report the build exit, exact store outputs, the JSON
`PASS` line and the test log. On failure it should preserve the bounded
systemd journal diagnostic and the failed derivation's build log. A VM
failure establishes neither boot nor worker readiness. This pilot covers
one installed unit and lead. Hot add, simultaneous independent units,
credential rotation, cross-invocation resume and the browser route are
outside its coverage. No product file changes or persistent CI coverage are
needed to run this pilot. If promoted, preserve the installed bootstrap,
namespace and exact drain assertions in the repository VM suite.
