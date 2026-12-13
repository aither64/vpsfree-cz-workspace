# vpsadminos.org NixOS 26.11 rollout

## Preparation baseline, 2026-12-13 UTC

This is the read-only baseline for `vpsfreecz/vpsadminos-org-configuration`
at GitHub `master` `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9`. The exact
selectors below come from the 13 imported machine declarations in
`cluster/cluster.nix`. The builder's existing checkout has the same selector
set. All use NixOS `containerStable`. The builder is untagged.
See [design and verification](design.md) for the candidate and deployment gates.

### Builder, source transfer and SSH

- From the workspace, fresh strict `root@builder.int.vpsadminos.org` (port 22)
  works without forwarding. Unqualified SSH chooses `aither` and is rejected.
  The accepted workspace identity matches the builder's mutable
  `/root/.ssh/authorized_keys`, with zero matches in its generated root file.
  It differs from martyet. The current sshd reads both sources. Verify the
  candidate still permits the intended workspace identity through an effective
  key source, then verify a fresh login after reboot.
- The builder also reaches its own configured FQDN as root via strict SSH.
  Its local DNS maps that name to `127.0.0.2`. Use the configured selector and
  FQDN because confctl skips reboot for the literal target `localhost`.
  Nix 2.34.9 and Git 2.54.0 are on PATH, the daemon store answers, and sshd,
  Nix daemon/socket and node exporter are active. Local exporter HTTP is 200.
  `confctl` is absent from ambient PATH. Existing store binaries expose `ls`
  and `deploy`. The repository defines the usual tools shell. Confirm the
  exact reviewed pin with `nix develop -c confctl ls` in the later isolated
  checkout. The baseline did not realize or enter a remote Nix shell.
- `/root/vpsadminos-org-configuration` is on local `master` at
  `6b94c05a5dfd9aa26f464d9a2a3b93c457906cbc`, with a clean tracked tree and
  four untracked entries. The GitHub master object was absent there. The
  checkout locks `nixpkgsContainerStable` at
  `dd3cfcafd3168dacca0c76edcb40f60247041ade`. The builder's current and booted
  closures report effective Nixpkgs revisions `da6dc0e7b26060f2f71ce3ef7088fb56ee44fa36`
  and `c69ae8fb8faeb3472fd11234ba55a70ac3601f9b` respectively. The old closures
  have confctl input metadata but lack configuration-source metadata, so the
  live closure cannot be attributed to that checkout head.
- Strict outbound SSH to GitHub stops at missing trusted host key. HTTPS to
  GitHub responds. For activation preparation, transfer a bundle of the exact
  reviewed workspace branch from the workspace to a separate session-owned
  clone on the builder. Verify its refs, clean tree, exact commit and lockfile
  before using the pinned tools. Preserve the existing checkout and its files.
  The baseline did not stage or transfer a bundle.
- Builder root authenticates directly to 11 downstream FQDNs with fresh strict
  SSH and forwarding disabled. The twelfth, `gh-runner6.int.vpsadminos.org`
  (`172.16.4.42`), lacks a host entry in both builder trust files. Workspace
  strict SSH verifies its existing ED25519 entry. Feeding only that trusted
  entry to OpenSSH through an in-memory `KnownHostsCommand` made strict
  builder-to-runner6 SSH succeed with the retained configured builder key.
  For the rollout, provide only that pinned host record in the session SSH
  setup and test activation SSH (`CONFCTL_SSH_CONFIG`) and Nix copy
  (`NIX_SSHOPTS`) against the same effective trust. No credential forwarding
  is needed. The accepted builder key also matched the retained configured
  builder identity on cache, registry, runner 1 and runner 5.
- All 13 generated `/etc/ssh/authorized_keys.d/root` files contained one
  martyet match. There were zero matches in the separate mutable root files
  where present. After each reboot, check every effective key source without
  printing key material, verify revocation, and retest a fresh root login.

### Serial order, health checks and recovery closures

The proposed order keeps the proxy up for backend checks and puts runners 2
and 3 after the observed idle runners. Refresh runner eligibility before each
slot. Verify each host before moving on. Each `int.*` selector below uses SSH
`root@<name>.int.vpsadminos.org:22`; `org.vpsadminos/proxy` uses
`root@proxy.vpsadminos.org:22`. Every host reported systemd `running` with sshd
and node exporter active. On each host, the active system, the numbered system
profile and the absolute `/sbin/init` target matched. The profile target had
executable `init` and `bin/switch-to-configuration`.

| Order and exact selector | Prior active system, profile target and next init | Prior booted system if different |
| --- | --- | --- |
| 1 `org.vpsadminos/int.builder` | 45 `/nix/store/2bvqgd7in8zj5mvmzbaign4lgacavwmb-nixos-system-builder-26.05.20261021.da6dc0e` | `/nix/store/1zaixszwicwxjix5bc7xwaklcx0l1j4a-nixos-system-builder-26.05.20260818.c69ae8f` (44) |
| 2 `org.vpsadminos/int.cache` | 75 `/nix/store/wx4qzr79d4272f6kfw0qp92j8430wg9r-nixos-system-cache-26.05.20261021.da6dc0e` | `/nix/store/khx0hrrwaplci1nzfklix1pc2jr1yl3p-nixos-system-cache-26.05.20260818.c69ae8f` |
| 3 `org.vpsadminos/int.docker-registry` | 11 `/nix/store/gy1ll80f8j4xkyz6csxsabwi5sy88kly-nixos-system-docker-registry-26.05.20261021.da6dc0e` | `/nix/store/rk9p0xf11af7wfmbfxsamgs7ff9j2zc7-nixos-system-docker-registry-26.05.20260818.c69ae8f` |
| 4 `org.vpsadminos/int.images` | 59 `/nix/store/by5v6ym78ky2qkmb93qjy73awpqr2svx-nixos-system-images-26.05.20261118.4077fb9` | Same |
| 5 `org.vpsadminos/int.iso` | 64 `/nix/store/kbh3yrhvbgi4rw50ql23jzn3aqfa7dfh-nixos-system-iso-26.05.20261118.4077fb9` | `/nix/store/sdncvp6ibg1hxcppz77xyazin5y5903d-nixos-system-iso-26.05.20260818.c69ae8f` |
| 6 `org.vpsadminos/int.www` | 72 `/nix/store/sqw43ymy6qz7wgjakh12rk5bhg729dwn-nixos-system-www-26.05.20261118.4077fb9` | Same |
| 7 `org.vpsadminos/int.gh-runner1` | 48 `/nix/store/da0wmwzkbivjr98sp7nxbay9gjkmii90-nixos-system-gh-runner1-26.05.20261122.0dc498b` | `/nix/store/xg5v9fl8gx6vxaqggz69jrlszfdav4j5-nixos-system-gh-runner1-26.05.20260818.c69ae8f` |
| 8 `org.vpsadminos/int.gh-runner4` | 6 `/nix/store/cm0aawyl31ch2xjb281sckd1h0xn6m01-nixos-system-gh-runner4-26.05.20261122.0dc498b` | `/nix/store/qjp2vyi13md39y1dnnl74lp9axmdf30a-nixos-system-gh-runner4-26.05.20261021.da6dc0e` |
| 9 `org.vpsadminos/int.gh-runner5` | 4 `/nix/store/mdb2iwjzsyrsq1p3g216j1ggp1gacah1-nixos-system-gh-runner5-26.05.20261205.3c1b4ae` | `/nix/store/zq8vca4l98idjsvfzrnpnvpik5yhxzs2-nixos-system-gh-runner5-26.05.20261204.64ac961` |
| 10 `org.vpsadminos/int.gh-runner6` | 2 `/nix/store/3ih0v2kdfhzxx241mls8jl0hw0svb3a5-nixos-system-gh-runner6-26.05.20261204.64ac961` | `/nix/store/xw6fjs7cibxwjalr34g2aglvav4p6z9x-nixos-system-nixos-26.05.20261202.02c2b5b` |
| 11 `org.vpsadminos/int.gh-runner2` | 49 `/nix/store/wxjj5bh61fy9c5gpmaa30x74xbsvj57l-nixos-system-gh-runner2-26.05.20261122.0dc498b` | `/nix/store/8yzjgksn52n8bmphdbzcan8gczp2wl0v-nixos-system-gh-runner2-26.05.20260818.c69ae8f` |
| 12 `org.vpsadminos/int.gh-runner3` | 9 `/nix/store/4cicnykrasypqclvh8j0h1453cznsjdr-nixos-system-gh-runner3-26.05.20261122.0dc498b` | `/nix/store/ldsjd1cp5rd1prg9s95jhw0rhbdkkvim-nixos-system-gh-runner3-26.05.20260818.c69ae8f` |
| 13 `org.vpsadminos/proxy` | 92 `/nix/store/b5bygwiidrp5nr7saxx5idpmv5cnfsac-nixos-system-proxy-26.05.20261118.4077fb9` | Same |

- **Cache and registry.** `nix-serve` active, `ci-gc` idle and cache info
  HTTP 200 on loopback and through the proxy. Use cache info and a known hit
  through the proxy after reboot because the proxy can mask a backend error
  as 404. `docker-registry` active and `/v2/` HTTP 200 on its private bound
  address `172.16.4.33:5000` from proxy. Loopback is unbound. Public `/v2/`
  HTTP 200 from all three general runners and from the workspace, HTTP 403
  from the builder as configured. Verify these paths and GC timers after boot.
- **WWW, images, ISO and proxy.** nginx active on all four. Public apex, man,
  ref, images, ISO and `check-online` returned HTTP 200. No failed ACME unit
  on proxy. ISO's inactive deployment oneshot recorded `Result=success` and
  exit 0. Check real document/image URLs and served ISO/checksum against the
  intended products. After proxy reboots, verify HTTPS for all vhosts,
  including cache and registry, and check its renewal timers and TLS.
- **Runners.** All six had one listener, active runner service and GC timer,
  and a `/dev/kvm` character device. No GC service was active in the samples.
  Runners 2 and 3 had both the marker `/run/github-runner/runner/job-active` and a
  `Runner.Worker`. The other four sampled idle. Runner6 is operational despite
  its current hostname `nixos` from the stock booted generation. Its role
  comes from active/profile generation 2. Runners 1–3 are general purpose,
  4 and 6 are AMD livepatch, and 5 is Intel KVM. Preserve group, labels,
  registration, GC and `/ci` runtime behavior. Check for listener connectivity
  after each boot. Read the marker, worker, listener and active GC immediately
  before each reboot and let in-flight jobs finish. The org runner-status REST
  query returned 403 under current workspace access. These idle snapshots
  cannot exclude new dispatch. Establish the maintenance drain with the
  runner operator if it needs provider-side control. No drain or registration
  change was exercised.

### Builder staging and build preflight

The root-owned directory `/root/dev-session-2026-12-13-nixos-26-11-upgrade`
is mode 0700 on the builder's ZFS root. It contains the mode-0600 `ssh_config`
and `runner6.known_hosts`. The runner-specific stanza pins the existing
workspace-trusted ED25519 entry. Other targets use existing trust. Fresh
strict SSH to runner6 passed via the same `ssh -F … -l root` form confctl
uses. A read-only `nix path-info --store ssh://root@gh-runner6.int.vpsadminos.org`
against runner6's recorded system passed with `NIX_SSHOPTS` set. Strict SSH
to cache through the same file also passed. Existing checkout and SSH files
were preserved.

The lead authorized staging candidate
`da9f12e1c9d7c5c4782544520437a027de993735` while independent review runs.
From the clean workspace worktree, `git bundle create` exported only
`refs/heads/2026-12-13-nixos-26-11-upgrade` and its complete history. The
bundle was transferred over strict root SSH and cloned under the session
directory with `git clone --origin bundle --no-tags --single-branch --branch
2026-12-13-nixos-26-11-upgrade`. `git bundle verify` passed on the builder.
The builder's `checkout` HEAD and branch ref match the candidate exactly and
the working tree is clean.

| Staging identity | Value |
| --- | --- |
| Builder checkout | `/root/dev-session-2026-12-13-nixos-26-11-upgrade/checkout` |
| Bundle in session directory | `candidate-da9f12e1c9d7c5c4782544520437a027de993735.bundle` (534,696 bytes) |
| Bundle SHA-256, matched at both ends | `0f533a47c7d6943c467aa344c01f0af5a756561a16fed598d1796d25fc546a7e` |
| `flake.lock` Git blob | `24f1304d2315ae22402cd41fd8e96132e574aa24` |
| `flake.lock` SHA-256, matched at both ends | `7dcf41a132f3bfca94cd6a1b54d4d5375207528b249a3f2dcd5c5c24752e28da` |

`nix eval --read-only --no-update-lock-file --option max-jobs 0 --option builders "" --json .#confctl.machineKeys`
passed in the builder checkout and returned exactly the 13 selectors in the
serial table. Nix fetched locked source inputs for the metadata read. The
working tree and lock checksum stayed unchanged. The session SSH config passed
fresh strict root SSH to all 13 targets from the builder, including itself.
Verify the checkout again if review requires a successor commit.

At the December 13 sample, the builder had 64,728,203,264 bytes available (60.3 GiB).
`/nix/store`, `/root`, the checkout path, `/nix/var/nix/gcroots` and `/tmp`
share that capacity. The builder had no `nix-gc.timer`; its GC service was
inactive. The ISO guest had 39,106,248,704 bytes available (36.4 GiB) shared
by `/nix/store`, `/var/lib/vpsadminos-iso` and `/tmp`. Its largest existing ISO
is 4,232,200,192 bytes. Recheck room for the planned closures, ISO publication
and retained recovery data before consuming space.

After independent review is accepted for the staged head, run from the
builder under the lead's build ownership:

```sh
cd /root/dev-session-2026-12-13-nixos-26-11-upgrade/checkout
export CONFCTL_SSH_CONFIG=/root/dev-session-2026-12-13-nixos-26-11-upgrade/ssh_config
export NIX_SSHOPTS="-F $CONFCTL_SSH_CONFIG"
nix develop --no-update-lock-file -c confctl ls 'org.vpsadminos/*'
nix develop --no-update-lock-file -c confctl build -y 'org.vpsadminos/*'
```

The `ls` step uses the candidate's pinned tools and must list exactly the
13 selectors in the table. Shell realization and lock fetches use the
builder's normal Nix environment and HTTPS access. Builder HTTPS checks passed
for GitHub's archive service, the NixOS binary cache and RubyGems, which the
tools shell uses for Bundler. The two SSH exports carry the same trust to
subsequent activation and closure transfer. Before the
build, dry-run the evaluated toplevels, paying particular attention to the ISO
and WWW products. The watcher can see `[build]` versus `[fetch]` progress in
noninteractive confctl output and the full log under `checkout/.confctl/logs/`
during the command. Escalate an unexpected kernel build immediately so the lead
can stop the exact build. Record confctl build generations and verify
the resulting output roots with `nix-store --query --roots` on the builder.
No system build, closure copy or activation was run in preparation.

### Realized closure acceptance

The builder store passed the candidate checks on December 13 at 16:07:18 UTC
for `org.vpsadminos/int.builder` and 16:07:45 UTC for all thirteen machines.
Every confctl `current` link resolved to the explicit generation
`2026-12-13--16-56-27`. Its recorded inputs and toplevel matched the reviewed
source paths and each exact derivation/output pair in the
[configuration evidence](configuration-review.md#evaluated-toplevels).
The builder toplevel is
`/nix/store/fa63kvajq9xz4c9dm4vqi5hp09jz5i2d-nixos-system-builder-26.11.20261212.ff8c166`.
All outputs were valid in the builder store.

Each root under `/nix/var/nix/gcroots/per-user/root/confctl-29312142` is named
`<selector-with-colon>-generation-2026-12-13--16-56-27-toplevel` and points
through its generation's `toplevel` symlink. The Nix registry query confirmed
each per-generation symlink and its exact output. Each closure contains
clean configuration revision `da9f12e1c9d7c5c4782544520437a027de993735` and
NixOS 26.11 with nixpkgs revision `ff8c1669a92f2e940794464130164ea73ed8c9a6`.
The builder checkout's tracked files, index and lock matched the staged
identity above. The only untracked entry was the tools shell's
`.bundle/config`.

The generated root authorization file contains exactly the three retained
keys on every closure. The cache closure also contains its expected
separate push key. The realized nginx unit and config paths agreed for
images, ISO, WWW and proxy. Each rendered config has one main-context
`worker_processes auto;` directive. These checks cover files in the
builder's store. Running service and HTTP behavior are covered by the
[post-reboot health probes](health-probes.md).

Exact per-machine selectors, derivations, outputs, roots and nginx paths are
in the [builder receipt](closure-builder.log) and
[fleet receipt](closure-fleet.log).

### Guest SSH recovery boundary

The builder runs in LXC. Its self-reboot can terminate builder-side confctl
and the initiating SSH session. Observe from the workspace independently
and use fresh strict guest SSH for verification. The existing supported
`vpsfreectl user current` call returned HTTP 401. `vpsadminctl` was absent and
no verified hosting console or authorized operator route was available. No
hosting node or console was contacted. The user confirmed that no independent
route is available and requested notification if it is needed. Proceed after
the planned checks using guest SSH. If the builder fails to return with the
expected boot verified, stop before any downstream activation, keep the
machine claim and notify the user.

In the December 13 follow-up, every guest still matched the current system,
profile and next-init paths in the serial table. The guest datasets supply exact CTID
evidence. The nine known node hints agree with CTIDs in
`vpsfree-cz-configuration:master` at `b49a80dfc1230463f1166364e9b1b17da003e9d5`.
They describe configured placement. Live host access and placement were not
verified. Refresh these guest boot markers before each activation.

| Guest | CTID | Configured node hint | PID 1 start (UTC) | Boot ID |
| --- | --- | --- | --- | --- |
| builder | 20830 | Unknown | 2026-10-18 20:15:38 | `2df663f3-3fb9-49e8-b34a-fe558cff8894` |
| cache | 14573 | `node23.prg.vpsfree.cz` | 2026-10-19 01:19:51 | `3e163395-779a-4e80-aa3b-73f4d1a747e9` |
| docker-registry | 29199 | Unknown | 2026-10-19 01:37:17 | `bba90d36-e332-4403-9a4d-3b935fba16ea` |
| images | 14561 | `node20.prg.vpsfree.cz` | 2026-12-06 06:42:16 | `aa8bebd0-44f4-4b90-ba7d-12d86400858e` |
| iso | 14562 | `node24.prg.vpsfree.cz` | 2026-10-20 17:13:42 | `8b87db7c-8d2d-4390-90db-175bef77b252` |
| www | 14563 | `node20.prg.vpsfree.cz` | 2026-12-06 06:42:39 | `a8d766cb-9e26-432e-ab22-e0c55bb1c557` |
| gh-runner1 | 27535 | `node2.stg.vpsfree.cz` | 2026-10-18 20:24:23 | `a47cc278-e28a-40b0-a860-13abbbf7e87e` |
| gh-runner4 | 30102 | Unknown | 2026-11-14 18:58:53 | `92547df8-f00a-4860-9ce6-cecebf9f20fd` |
| gh-runner5 | 31016 | `node1.stg.vpsfree.cz` | 2026-12-08 19:46:52 | `cd287f07-db4c-45ee-97b7-715378cc2960` |
| gh-runner6 | 31023 | `node23.prg.vpsfree.cz` | 2026-12-07 09:58:23 | `47725923-d367-453e-a21b-1e7173cff421` |
| gh-runner2 | 27536 | `node1.pgnd.vpsfree.cz` | 2026-10-18 23:21:06 | `55a5734b-6219-44d5-b395-cb84d20eedf9` |
| gh-runner3 | 29654 | Unknown | 2026-10-18 20:24:24 | `08cc1ebd-0728-4e74-8749-60e7b7272b2f` |
| proxy | 14006 | `node20.prg.vpsfree.cz` | 2026-12-06 06:42:22 | `8f83b16d-9339-48ad-b344-a3bab48dff62` |

`boot` first installs the next init, then confctl switches the system profile
and requests reboot. The confctl `switch`/`test` auto-rollback does not cover
this action. After a disconnect, inspect the init wrapper, exact active and
booted paths, profile and container PID 1 start before interpreting the exit
or retrying. For rollback, select the exact role-capable path in the middle
column, restore both init selection and system profile, and verify a new boot
and role health. In particular use builder generation 45 as the prior active
system. Runner6's stock booted system lacks the working runner role. The old
closures restore the revoked generated key. Their paths are emergency
references. Stop and notify before considering an original generation.
Recover only with an explicit decision and verified access containment. See the [rollback detail](design.md#interrupted-boot-rollback-and-integration).

## Serial activation

Builder generation `2026-12-13--16-56-27` passed exact realization and GC-root
checks. Machine claim `5620686b-21cc-4519-9e82-6549f651ad09` verified held
for `org.vpsadminos/int.builder` against configuration `da9f12e1`.
The previous active profile still resolved to generation 45. The lead
started `confctl deploy --reboot org.vpsadminos/int.builder boot` on the
builder. A separate workspace watcher is observing the expected boot over
fresh SSH. No downstream activation has started.

The builder-side SSH connection closed after confctl set the boot profile
and issued the reboot. Fresh independent SSH returned. PID 1 began at
16:09:13 UTC, boot ID changed to `b8d99ea9-bd7a-434c-a404-1ab1d6240261`,
and current, booted and system profile resolved to the expected 26.11 closure.
Configuration metadata reports clean exact `da9f12e1`. Its common SSH, Nix,
node exporter and multi-user units are active. A hostname D-Bus probe
triggered `systemd-hostnamed.service`, which failed on denied access to
`/sys/firmware/acpi/`. The current and static hostname are both builder.
The rollout is held at the builder while that failure is diagnosed.

The builder passed the complete role checks on system profile 46 with full
site NixOS revision and exact clean configuration commit. Direct workspace
login and downstream access from the new builder both worked, including
runner6. Confctl listed the full fleet from the persistent checkout. The
root key files report three generated keys and one retained mutable key,
with zero revoked fingerprints.

The optional systemd hostname D-Bus probe exercises an ACPI access failure
under the existing unprivileged container restriction. Exact systemd source
for both former 26.05 versions and candidate 26.11 has the same fatal
behavior on EACCES; the old journals did not exercise it. The unit is socket
activated and unrelated to the site roles. Kernel hostname and the declared
`/etc/hostname` agree. The lead cleared only the failed-state marker from
the incidental probe, verified an empty failed-unit list, and continued
with the local hostname comparison. No service definition or permission
was changed.

Cache activated next under claim `87dca213-5d28-4575-b10c-3e336a83de83`.
Confctl completed with health check pass after a 46.5-second reboot.
The guest reports system profile 76, expected exact 26.11 closure and new
boot ID `deda273e-3257-4699-b9ff-48691b099078`. SSH and common checks pass.
The revoked fingerprint is absent from both root sources and the cache push
source. Both the cache service and GC timer are active. The first HTTP cache
probe timed out after eight seconds. App-layer acceptance is pending, with
no further host activation.

Cache recovery restored public service while keeping profile 76 active.
Under the held cache claim the lead installed only a runtime `ExecStart`
drop-in at `/run/systemd/system/nix-serve.service.d/90-vpsadminos-26-11-cache-recovery.conf`.
It runs the exact program from retained profile 75 with the current
nix-serve unit and its existing signing credential, dynamic user and daemon.
The original closure was not activated. Rechecked loopback and public
`nix-cache-info`, the known narinfo's exact store path and NarHash,
cryptographic signature using the configured public key, and a bounded NAR
fetch. All passed. `/run` is tmpfs. The drop-in is temporary and will disappear
when the reviewed successor reboots this guest. The current OS, root access,
boot target, SSH revocation and public ACL were not changed by the repair.

### Cache successor staging

The lead authorized staging `a754571a238879eeb4346bcc61b95e05e595c88d`
while independent review runs. The builder's existing session checkout at
`/root/dev-session-2026-12-13-nixos-26-11-upgrade/checkout` fast-forwarded
on `refs/heads/2026-12-13-nixos-26-11-upgrade` from its direct parent
`da9f12e1c9d7c5c4782544520437a027de993735`. The only change is two lines in
`cluster/org.vpsadminos/int.cache/config.nix`.

The single-ref bundle passed `git bundle verify` on the builder. Both ends
reported SHA-256 `a775a73df0f9993e44de6eb7d852a43f588963192a9a38b6c0da1017d02337dd`
and size 535,284 bytes. `git fetch` placed the exact ref at
`refs/dev-session/staged/a754571a238879eeb4346bcc61b95e05e595c88d` before
`git merge --ff-only`. `flake.nix` and `flake.lock` are byte-identical to
the parent. The lock blob is `24f1304d2315ae22402cd41fd8e96132e574aa24` and
the lockfile SHA-256 is `7dcf41a132f3bfca94cd6a1b54d4d5375207528b249a3f2dcd5c5c24752e28da`.
The cluster import list and all 13 machine metadata modules are byte-identical.
The committed declarations enumerate the same 13 selectors as before.

The tracked tree is clean. The existing tooling-generated `.bundle/`, prior
bundle, SSH files and original `/root/vpsadminos-org-configuration` checkout
were preserved. The generation directory identity and all 13 manifests and
their links matched before and after the fast-forward. The aggregate manifest
SHA-256 is `db41c570b5a35d1354cdcd1ee067bf7d5aa5ecc6810bfd2953df35646436397c`
and the aggregate link SHA-256 is
`30c2599328d08a2eb8b424590581dfd7b590dd662b32153b961e45eed75cd120`.
New realization receipts must be tied to the full successor SHA after review.

### Cache successor realization and acceptance

The reviewed revision `a754571a238879eeb4346bcc61b95e05e595c88d` realized
all thirteen generations on the builder. The builder check passed at
16:37:02 UTC and the full fleet closure check at 16:37:23 UTC on December 13.
Every `current` link resolved to generation `2026-12-13--17-32-09` and
each closure reported the exact clean configuration revision and NixOS
26.11 at `ff8c1669a92f2e940794464130164ea73ed8c9a6`. Each generation records
the reviewed source paths from the unchanged lock graph. All thirteen
generated root authorization files match the retained key set. The cache
push key matches, and the four nginx configurations each contain one
main-context `worker_processes auto;` directive.

For each selector below, replace `/` with `:` to obtain its confctl
directory name. The root is
`/nix/var/nix/gcroots/per-user/root/confctl-29312142/<directory>-generation-2026-12-13--17-32-09-toplevel`.
Each root resolves through
`checkout/.confctl/generations/<directory>/2026-12-13--17-32-09/toplevel`
under the staged builder checkout. The Nix registry recognized each of
those per-generation links, and each target was valid in the builder store.
[Builder receipt](closure-successor-builder.log) · [Fleet receipt](closure-successor-fleet.log)

| Confctl machine | Derivation | Realized toplevel |
| --- | --- | --- |
| `org.vpsadminos/int.builder` | `/nix/store/cyq6y3ivxndnh76y3mqzf4202m4ngxz6-nixos-system-builder-26.11.20261212.ff8c166.drv` | `/nix/store/d1jhb3slsfsddmw36p67xarwc1m487b9-nixos-system-builder-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.cache` | `/nix/store/k824bf5nykxjra0h03bvbpr2jj4iz8np-nixos-system-cache-26.11.20261212.ff8c166.drv` | `/nix/store/ncvcjhji6k3an2sldif62l9fdgcwwc8l-nixos-system-cache-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.docker-registry` | `/nix/store/vsv1b51ybhqqh05cxqsgrn4l8akd374q-nixos-system-docker-registry-26.11.20261212.ff8c166.drv` | `/nix/store/dpkfphfss8vz4wfl5ablx0wz9xkfbjqw-nixos-system-docker-registry-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner1` | `/nix/store/pwam6znckhgly5hvdls8b3m5g13wbwm8-nixos-system-gh-runner1-26.11.20261212.ff8c166.drv` | `/nix/store/8x9gspd4dc6dfr9fd51rjh8kl18i2bb1-nixos-system-gh-runner1-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner2` | `/nix/store/8pwy2f02qdzfwb436560xi1frj5njk6y-nixos-system-gh-runner2-26.11.20261212.ff8c166.drv` | `/nix/store/ihjdj1qv0zbvbls7bmlpf6pgm8yrixhy-nixos-system-gh-runner2-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner3` | `/nix/store/xmya3xxqrkpfipg0dqny1sr6p71nr8cv-nixos-system-gh-runner3-26.11.20261212.ff8c166.drv` | `/nix/store/grf5k4r2rz3dsxin8xa6h6m8n7xzhiff-nixos-system-gh-runner3-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner4` | `/nix/store/aivcqsmjxm5gnjzhzyspgl2d5vvnwb7r-nixos-system-gh-runner4-26.11.20261212.ff8c166.drv` | `/nix/store/v3vfhinfpm6im27w4v5x851xb2iskb1c-nixos-system-gh-runner4-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner5` | `/nix/store/9b9ml1c9hb71rn96sc7wzlv70y0j526x-nixos-system-gh-runner5-26.11.20261212.ff8c166.drv` | `/nix/store/n50a4002kiqi7nml78r8rh3bmivk9fx6-nixos-system-gh-runner5-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.gh-runner6` | `/nix/store/s0x93bl2rxzwnq1qgg3shc62c57f8xj8-nixos-system-gh-runner6-26.11.20261212.ff8c166.drv` | `/nix/store/nkgjfbs6qccj0qfjfvsmjlgkqc68ampr-nixos-system-gh-runner6-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.images` | `/nix/store/izg9gzfjhk59rjzprn0c9igb4h1fwbw0-nixos-system-images-26.11.20261212.ff8c166.drv` | `/nix/store/i45p3fp73r9r5265i89lcgrx1cvq9rf1-nixos-system-images-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.iso` | `/nix/store/dx80qgjbr0gzjpmc6k5s8xhww4gik3xr-nixos-system-iso-26.11.20261212.ff8c166.drv` | `/nix/store/fa1l0k0ajn00xvfn78qxj24rvh58n6zd-nixos-system-iso-26.11.20261212.ff8c166` |
| `org.vpsadminos/int.www` | `/nix/store/ddwcb370j5x249nax093n8ayygzjjsfa-nixos-system-www-26.11.20261212.ff8c166.drv` | `/nix/store/f6inxfd00jsw5kr9yia5zivr10gs9j4x-nixos-system-www-26.11.20261212.ff8c166` |
| `org.vpsadminos/proxy` | `/nix/store/l3581z30mnizlpj9a0spmrzrr020d12y-nixos-system-proxy-26.11.20261212.ff8c166.drv` | `/nix/store/m8x551wx750gfwad2d5wfawl0h66bnvc-nixos-system-proxy-26.11.20261212.ff8c166` |

The exact cache closure’s start script selects
`/nix/store/q7365s1lzvvwc7l2m1wjzn5rbpk238si-nix-serve-0.2-a7e046d/bin/nix-serve`.
At 16:39:09 UTC the wrapper passed a pre-activation HTTP check on the builder
as UID 65534 over a private Unix socket. It used `NIX_REMOTE=daemon` against
Nix 2.35.6. `/nix-cache-info` and the known `.narinfo` both returned HTTP
200. The latter matched the unprivileged daemon query for
`/nix/store/fa63kvajq9xz4c9dm4vqi5hp09jz5i2d-nixos-system-builder-26.11.20261212.ff8c166`,
`NarHash` `sha256:1hkgf2ms8b1z8n43kzygdafkw52wrbxmibscg0jzwil6hj6nhkwl` and
`NarSize` 14912. An earlier HTTP attempt passed the response assertions but
needed forced shutdown. Its temporary process group was confirmed absent.
The final wrapper run stopped gracefully and its private socket was cleaned
up. The fixture used no signing key or production listener. Public signed
cache and NAR checks remain rollout gates. [Private HTTP receipt](cache-successor-http.log)

## Final successor serial activation

The final build is generation `2026-12-13--17-32-09` at clean
`a754571a238879eeb4346bcc61b95e05e595c88d` with the original lock. All
thirteen drv/output pairs, confctl generations, roots and source metadata
passed. The actual cache program in this closure served cache-info and
known-path narinfo via a private Unix socket as an unprivileged user
against the 2.35.6 daemon. The expected store path, hash and size matched
independent daemon metadata. The test process and scratch state are gone.
The production signing credential was not used for this isolated test.

The retained builder claim was reverified at the final source revision.
The lead invoked its final `confctl deploy --reboot ... boot` first.

The builder reached its exact final closure on `system-47-link`.
The independent observer and direct workspace checks confirmed boot ID
`7f52e8c9-5229-4eb5-8ccc-f52fcedc3121`, PID 1 epoch `1797180008`, exact
current/booted/profile paths, clean final source, full NixOS revision,
live SSH with no revoked keys, daemon and exporter. Confctl listed all
thirteen targets, and builder-to-runner6 access passed with strict trust.
The cache slot started after this acceptance.

Cache completed its final reboot in 82.2 seconds with system profile 77,
boot ID `699e79d4-cf96-4225-9391-74e160d5c2ce` and PID 1 epoch
`1797180155`. Exact closure, SSH fingerprints, daemon and exporter passed.
The installed successor service returned local and public cache-info,
expected narinfo StorePath/NarHash/NarSize, and verified the current
signature and full bounded NAR via the site cache only. The temporary
runtime drop-in is gone. The registry slot started after cache passed.

Registry completed its final reboot in 72.7 seconds (profile 12).
Required system units and revocation passed. The private bound registry
endpoint returned the expected API header, public access from the workspace
returned the same header, and the unlisted builder side remained HTTP 403.
The registry GC timer is active.

Images completed its final reboot in 20.6 seconds (profile 60).
Common checks, SSH revocation and nginx passed. Public image index and
the local and public archive lengths matched the recorded 8,917,504-byte
artifact. The ISO slot waits for its exact store copy before activation.

ISO completed its final reboot in 33.8 seconds and reached profile 65.
The startup health check passed once the publisher finished. Its
successful oneshot published the exact versioned ISO and checksum
symlinks. The public length matched the 4,009,754,624-byte local file.
The computed local SHA-256, immutable checksum and public checksum all
matched `1ce9220f63d816f57b0e81f0c70096b2a815901e21626ba6fe208f01fb82f7f8`.
The WWW slot started after this pass.

WWW completed its final reboot in 25 seconds (profile 73). Nginx
served the local vhosts. Public apex, setup page, osctl manual and osctl
gem reference all returned their expected pages.

Six guests are verified at the final revision. The first runner is staged.
Runner 2 and 3 had in-flight work in the scheduling probe and are deferred
behind the four candidates that looked idle. Each runner gets a new
check for active job, worker, invocations and GC before the listener
is stopped, independently of this planning sample. The lead accepted
the narrow dispatch race recorded in [the design](design.md#runner-maintenance-and-proxy-activation).

Runner 1 rebooted in 16.9 seconds (profile 49). Fresh listener connected,
listened and accepted a job, so runtime dispatch is proven. Its persistent
registration digest, KVM, `/ci` bind and active GC timer passed. No earlier
job was admitted between the idle snapshot and the verified stop. Runner 4
is next.

Runner 4 rebooted in 46.6 seconds (profile 7) after clean idle drain.
Listener connected and the registration digest, KVM, `/ci` bind and
GC timer passed. Runner 5 has the next serial slot. Runners 2 and 3
still had real worker processes, so their reboot is deferred.

Runner 5 rebooted in 30.8 seconds (profile 5) after clean idle drain.
Listener connected and the registration digest, KVM, `/ci` bind and active
GC timer passed. Runner 6 has the next serial slot.

Runner 2 and 3 still have active jobs. After runner 6 passes, the proxy
takes the next serial slot. The five proxy backends already passed their
checks, so changing this order allows the two runner jobs to finish.
No runner reboot proceeds with an active job.

Runner 6 rebooted in 90.1 seconds to profile 3. Fresh strict SSH used
the previously verified host key. The formerly stock-booted guest
now reports hostname gh-runner6 and the final closure. Listener connected,
its registration digest stayed the same, and `/ci`, KVM and GC timer
passed. The proxy now takes its serial slot before busy runners 2 and 3.

Before proxy activation, strict guest SSH and the held claim
`e1c77994-c0f4-42a4-a86a-63f153dea514` were verified at the final source.
The lead captured the previous ACME tree on the proxy while holding the
existing writer locks. The archive comparison passed. The root-only
archive on the proxy is `/root/proxy-acme-26.05.tbbLtsxJ/acme.tar`,
614,400 bytes, mode 0600. Recorded SHA-256
`e29c3b742e516034cb2814974e381852842c8e64536a889bb535d6362b3e9494`.
It remains on that guest as the legacy-state recovery copy.

Proxy reboot took 25.5 seconds and reached profile 93. Common checks,
SSH revocation and nginx listeners passed. The effective account migrated
to the new lego layout. ACME setup, account migration and all six initial
order units succeeded on this boot. All six timers are active. All nine
public names serve an expected, publicly trusted P-384 certificate matching
the on-disk leaf. HTTP redirects and the dual-scheme check-online passed.
Repeated registry access/denial, cache signed NAR content verification,
WWW/man/ref, images, and ISO digest and length through the proxy all passed.

Eleven of thirteen final boots are verified. Runner 2 and 3 still have jobs
in progress. The session is observing their eligibility for final slots.

The read-only GitHub repository job APIs independently confirm the active
workers: runner 2 is executing the vpsAdmin required integration scripts
in CI run `49132886564`, and runner 3 is executing the Linux 6.12.121 r1
builtin-ZFS build in vpsAdminOS run `49134615747`. These jobs remain owned
by their original runs. The NixOS rollout waits for a verified idle slot
and has not canceled or restarted them.

Runner 3's kernel job reached an idle point at 17:33:35 UTC. Its claim
was acquired and reverified, but the final gate rejected the slot when
a new worker was dispatched before the listener could be stopped.
No reboot or job disruption occurred. The lead will observe the worker
and perform the same idle-stop gate directly when a maintenance slot opens.

Runner 3 opened a later idle slot at 17:36:13 UTC. The final gate passed,
the listener stopped cleanly, and confctl completed its 14.1-second reboot
to profile 10. Postboot checks verified the same persistent registration,
a connected listener, KVM, `/ci` and GC timer. The previous aborted slot did
not disrupt the active job. Only runner 2 remains, using the same serialized
idle gate.

Runner 2's integration job ended before the maintenance slot at 22:00:03
UTC. The exact claim was held and verified. The runner was still idle
immediately before its listener stopped, with no raced job observed.
Confctl rebooted it in 19.7 seconds. Profile 50 has the final exact system
closure and full release. GitHub listener connected and returned to
listening with the same registration digest, KVM, `/ci` and GC timer.
No CI job was interrupted.

## Final fleet acceptance

All thirteen expected final boots passed strict SSH, role health, clean
configuration revision and key revocation. A fresh fleet pass checked
the same boot markers, active profiles and all common services.

| Host | System profile | Boot ID | PID 1 epoch | Running toplevel | Machine claim |
| --- | --- | --- | --- | --- | --- |
| builder | `system-47-link` | `7f52e8c9-5229-4eb5-8ccc-f52fcedc3121` | `1797180008` | `/nix/store/d1jhb3slsfsddmw36p67xarwc1m487b9-nixos-system-builder-26.11.20261212.ff8c166` | `5620686b-21cc-4519-9e82-6549f651ad09` |
| cache | `system-77-link` | `699e79d4-cf96-4225-9391-74e160d5c2ce` | `1797180155` | `/nix/store/ncvcjhji6k3an2sldif62l9fdgcwwc8l-nixos-system-cache-26.11.20261212.ff8c166` | `87dca213-5d28-4575-b10c-3e336a83de83` |
| docker-registry | `system-12-link` | `c6ca1243-037c-4588-b988-e54dfbc76a22` | `1797180314` | `/nix/store/dpkfphfss8vz4wfl5ablx0wz9xkfbjqw-nixos-system-docker-registry-26.11.20261212.ff8c166` | `410fe7a0-de28-4f77-afb5-b21585c3294b` |
| images | `system-60-link` | `1bf079cd-2225-430f-8caf-67cf8a50a337` | `1797180428` | `/nix/store/i45p3fp73r9r5265i89lcgrx1cvq9rf1-nixos-system-images-26.11.20261212.ff8c166` | `d0a4057f-a1f1-4ddb-a58b-ff3a846bc5a0` |
| iso | `system-65-link` | `416919b4-4869-49a6-afe7-8fb59d2ee353` | `1797180552` | `/nix/store/fa1l0k0ajn00xvfn78qxj24rvh58n6zd-nixos-system-iso-26.11.20261212.ff8c166` | `c507b2dc-3183-4616-99fa-378cc52e9aeb` |
| www | `system-73-link` | `1dd4096b-fd56-4afb-bb6c-93e891820bc7` | `1797180630` | `/nix/store/f6inxfd00jsw5kr9yia5zivr10gs9j4x-nixos-system-www-26.11.20261212.ff8c166` | `fa7fdd81-b70a-48b3-9d0d-3aaff61407c7` |
| gh-runner1 | `system-49-link` | `f6346ddd-5175-4887-b9e5-b5693537a612` | `1797180747` | `/nix/store/8x9gspd4dc6dfr9fd51rjh8kl18i2bb1-nixos-system-gh-runner1-26.11.20261212.ff8c166` | `73bdbece-4bfb-4273-addc-cfcdac8ed29a` |
| gh-runner4 | `system-7-link` | `7adcee57-f001-42f9-909b-9523d615ec29` | `1797180828` | `/nix/store/v3vfhinfpm6im27w4v5x851xb2iskb1c-nixos-system-gh-runner4-26.11.20261212.ff8c166` | `eee41a59-ea14-4dfd-b5a1-84f14c08d44a` |
| gh-runner5 | `system-5-link` | `fb2286e5-398a-4b26-bbab-aa1fea5f38ac` | `1797180905` | `/nix/store/n50a4002kiqi7nml78r8rh3bmivk9fx6-nixos-system-gh-runner5-26.11.20261212.ff8c166` | `5d9738ba-4871-4386-b936-2282fd03b208` |
| gh-runner6 | `system-3-link` | `3730f21a-cc85-4e4e-b2fb-829c2a6e6602` | `1797181014` | `/nix/store/nkgjfbs6qccj0qfjfvsmjlgkqc68ampr-nixos-system-gh-runner6-26.11.20261212.ff8c166` | `15470fb5-c7b8-4dba-a49c-02f959c3af36` |
| proxy | `system-93-link` | `1f831469-e755-43c2-a36e-a3c6cda192d2` | `1797181116` | `/nix/store/m8x551wx750gfwad2d5wfawl0h66bnvc-nixos-system-proxy-26.11.20261212.ff8c166` | `e1c77994-c0f4-42a4-a86a-63f153dea514` |
| gh-runner3 | `system-10-link` | `3d53aacf-49e8-41cf-b933-49af0138f318` | `1797183401` | `/nix/store/grf5k4r2rz3dsxin8xa6h6m8n7xzhiff-nixos-system-gh-runner3-26.11.20261212.ff8c166` | `dccd9ba3-d74e-4e22-a2c6-302588529823` |
| gh-runner2 | `system-50-link` | `3934a7bb-679e-4d60-9a02-c728548d3842` | `1797199380` | `/nix/store/ihjdj1qv0zbvbls7bmlpf6pgm8yrixhy-nixos-system-gh-runner2-26.11.20261212.ff8c166` | `1474579b-add6-41e3-b264-62da71c00bdb` |

Remote master advanced to `6b0fd211549c2fa38cbd98d000949cf1a79135ed`
between its previous check and the merge check. Its one commit from
the reviewed base changed only the generated lock, to vpsAdminOS staging
`ce7d6e43`. No local merge or push executed. The short repo claim
`0591ea03-f560-47d5-97be-2ae9e64d2c40` was released. The lead asked the user
whether to integrate the already deployed pin or redeploy with the newer
pin before integration.

## Default-branch integration

The user chose the verified staging pin `9f346619`. Reviewer0 independently
passed the exact range `6b0fd211549c2fa38cbd98d000949cf1a79135ed..6a00190129599fcaa1099a7ea54e89cbef15ac1a`
and the comparison against all 13 deployed derivations. The sole content
change in those derivations is the Git SHA in confctl's configuration metadata.
The actual running closures come from `a754571a238879eeb4346bcc61b95e05e595c88d`.
[Reviewed derivation comparison](integration-equivalence.md)

Publication preserved the original deployed commit on
`2026-12-13-nixos-26-11-upgrade-deployed` and updated the dated feature ref
using an exact lease. Remote `master` was fast-forwarded from
`6b0fd211549c2fa38cbd98d000949cf1a79135ed` to
`6a00190129599fcaa1099a7ea54e89cbef15ac1a`. The remote ref and ancestry were
verified at 22:34:08 UTC on December 13, 2026. Repository claim
`882925a5-7e6f-425c-b5ac-3930cc74c722` was then released.
[Merge receipt](merge-equivalent.log)
