# Bounded real local Nix and OpenSSH measurement tier

The user chose Go and stopped further measurements on 2026-10-10. The
[Go rewrite plan](go-rewrite-plan.md) supersedes the remaining benchmark work
and Ruby comparator. This document retains the completed evidence and historical
tier design; its prepared run/capacity instructions do not schedule more work.
The [cancellation receipt](evidence/benchmark-cancellation-2026-10-10.json)
records removal of the exact container and absence of all four owned PIDs.
Partial warm2 is excluded; fresh1/fresh2 never started. No active benchmark
container or imported store remains after the authorized cleanup below.

Current checkpoint, v20: clean published head
`f11172130d246f47b88d2cdc013e729a8547a10d` contains the bounded manifest receipt
correction, three actual shell-segment regressions and minimal README. The
[implementation receipt](evidence/manifest-receipt-implementation-v20.json)
records 22 tests passed in 139.124 seconds (139.347-second capture) and active
hooks passed through the documented cached declared-tool fallback. Generic
regular-input, byte and owner-executable guards are unchanged. The failed default
shell activation did not build or bootstrap anything; shell measurement remains
separately blocked.

All four affected review lanes and the complete four-commit/history review
finished with no findings or migrations; see the
[review closure](evidence/manifest-receipt-review-closure-v20.json). All three
[exact-head CI workflows](evidence/ci-published-head-v20.json) passed.
Lead accepted the [17-output replacement plan](evidence/image-build-plan-acceptance-v20.json):
eight new assembly nodes, nine previously accepted nodes, and 2279 identical
shared graph records. It includes no standard package/compiler/kernel/client
build. The [offline realization](evidence/image-construction-v20.json) passed in
145.014 seconds with exactly those 17 outputs, a complete 245-node registered
closure and all 15 required direct rootfs references. Both outputs have retained
Nix roots. The [current design checkpoint](design.md#current-checkpoint-v20)
records their exact paths and the new image identity.

The [archive audit](evidence/image-archive-acceptance-v20.json) passed in a
17.062-second capture, and the capacity-monitored
[fresh rootless-vfs import](evidence/image-import-acceptance-v20.json) passed in
255.022 seconds. The accepted private store was
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-storage.nqft_8tp`, with
recorded import usage of 25,001,021,440 allocated bytes and 1,610,372 inodes.
Architect verified the linked completed-artifact hashes and closure evidence.

The [first warm N1 run](evidence/real-n1-runtime-acceptance-v20.json) is accepted:
fresh automatic receipt, isolation and exact runtime/source/settings/cache
agreement at all four scales, with 297 complete samples (270 timed, 27 warmups)
and no failures. Lead's receipt inventories 404 artifact hashes. Architect
checked the completed receipt and selected linked raw records/hashes; the
[summary](evidence/real-warm1-summary-v20.json) records median Ruby/Go wall times
of 26.6215/25.2712 seconds for `ls`, 61.3428/60.1646 for status-none and
1.1332/0.0160 for help. These are one-run results inside the recorded rootless
and observation boundary. They do not subtract external process costs.

Repeatability and fresh-cache conclusions remain unestablished after cancellation;
the first accepted run is preserved. The actual untimed status diagnostic has
six Nix requests (three settings evaluations) and three SSH requests. The
[Ruby comparator proposal](design.md#proposed-ruby-settings-reuse-comparator)
is retired before implementation. The
[cleanup receipt](evidence/temporary-storage-cleanup-2026-10-10.json) records
removal of `nqft_8tp/storage` in 50.884 seconds, with all 17 diagnostic/evidence
hashes preserved. The observed 25,000,554,496-byte availability increase includes
concurrent writers. All four obsolete bulk-storage subtrees are now removed;
diagnostics, source and Nix roots remain retained. The shell blocker remains
historical, not a prerequisite to choosing Go. The session remains open.

Earlier checkpoint, v19b: reviewed head
`1d088845df8276514d5d2e37c8262dc68090e30a` passed the private Git projection at
all four scales. Lead accepted [29 prerequisite roots](evidence/image-prerequisite-retention-v19b.json)
and the [exact 26-derivation plan](evidence/image-build-plan-acceptance-v19b.json).
The [construction receipt](evidence/image-construction-v19b.json) records all 26
small fixture/helper/image builds completing offline in 155.015 seconds through
the unchanged guarded expression, with unchanged measured clients. Archive and
rootfs are retained under fresh session-owned roots; their exact paths are in
the [earlier design checkpoint](design.md#earlier-checkpoint-v19b).

The complete registered closure contains 245 nodes, and lead verified all 15
required direct rootfs references. Architect checked the linked record hashes
and closure completeness. The literal-derivation attempt failed before building
when unrooted recipes disappeared; the same expression regenerated identical
recipes during the successful build. The earlier manual-output root check also
stopped on an incorrect realpath comparison and resumed with exact readlink and
closure validation. Both failures remain recorded, without GC-actor attribution.

The corrected archive audit and import passed. The first N1 container run then
exited 1 after 1375.108 seconds at final manifest-receipt hashing. The
[failure receipt](evidence/real-n1-receipt-failure-v19b.json) records matching
runtime/source fields at all four scales, equal status bytes and nine matching
external request arguments in two untimed real Nix/SSH diagnostics. It contains
no passed preseed receipt, samples or result, so it establishes no timing claim.
The [manifest symlink correction](design.md#manifest-receipt-symlink-correction)
is now implemented and reviewed at v20. Its replacement build, archive audit and
import and first N1 runtime acceptance passed; repeatability was not established
before the user canceled the remaining measurements.

Under explicit user cleanup authorization, lead removed all three obsolete bulk
`storage` subtrees in `AVa9kJ`, `ylx9ej4y` and `g1adsguy`. The
[cleanup receipt](evidence/temporary-storage-cleanup-2026-10-10.json) supersedes
earlier preservation wording only for those exact subtrees. Diagnostics, owner
and init records, source and Nix roots remain retained. The last removal passed
in 57.376 seconds with all ten diagnostic hashes preserved; the observed
23,285,039,104-byte availability increase includes concurrent writers. At that
cleanup checkpoint, no active container/run remained. The subsequent v20 import
passed the unchanged capacity gate. Lead owns provisioning; the session stays
open.

Earlier v17c checkpoint: the intended fixture correction was committed at
`278ec81a77230f9a255d4fe4223c23f5c553f8cb`, with all 161 frozen source hashes
retained according to lead. All nine source-verification stages passed in
43.909 seconds. The [acceptance receipt](evidence/fixture-source-acceptance-v17c.json)
covers exact image-producer JSON bytes and split provenance, four matching
original/normalized NAR pairs, four empty-reference source registrations and
unchanged clients. Architect independently inspected those retained receipts;
the [design checkpoint](design.md#source-verification-checkpoint-v17c)
records the accepted synthetic inventory and hash.

That checkpoint accepted source identities only. Review, disposable Git
projection and corrected image construction followed later, as recorded above.
It did not establish corrected-image runtime agreement or real-tier timings.

Earlier v10 checkpoint: the shared image-storage launcher was implemented at
`4773f6a08734e7c06abfb73eabf625d493f05552`. Lead closed its two direct review
fixes under step 9 after 24 actual-launcher stub tests passed in 68.710s and all
160 source hashes matched. Namespace setup and v5 image construction/loading
have prior evidence. These do not establish acceptance for the corrected image.
See [launcher review closure](review.md#storage-review-narrow-fixes-verified)
and [current session status](state.md#current-status).

## Decision and read-only feasibility

Use **one rootless disposable Podman container** containing both measurement clients, the driver, a real local Nix store and a real sshd. Set network=none, publish no ports; both clients connect to 127.0.0.1:2222 inside that namespace. Container root can authenticate as root while mapping to the invoking unprivileged host account. This addresses MachineControl's forced `ssh -l root`; client `User` settings cannot override that argument. No host root sshd, host networking, host Nix daemon socket/store mount, operator home or SSH agent.

Initial read-only findings: process uid1000/gid100; own subuid/subgid ranges100000:65536; newuidmap/newgidmap installed; Podman5.8.8, unshare2.42.3, OpenSSH10.5p1 and Nix2.34.8 present. Neither bwrap nor qemu-system-x86_64 is on ambient PATH. The architect's agent sandbox was already namespaced, with NoNewPrivs1, Seccomp2 and no effective capabilities. Its `podman run --help` failed trying to chmod read-only `/run/user/1000/libpod`. That directory failure was not proof that the watcher's private-path rootless route was unavailable.

Subsequent watcher evidence: the exact implemented `tests/compat/real-local/preflight.sh` returned exit0 in 0.60s (lead-reported duration). Its retained `/tmp/2026-10-09-evaluate-confctl-rewrite-language-rootless-probe.L5x19j/{info.json,uid_map,gid_map}` was inspected: Podman5.8.8 reports rootless=true; uid0 maps to host1000, gid0 to host100; ids1–65536 map to host100000–165535. This proves private Podman storage/runtime initialization and `podman unshare` in that execution environment. It does not prove an OCI container can start with the proposed mount/network/capability settings.

| Gate | Evidence / remaining obligation |
| --- | --- |
| Design and rootless namespace | Prepared design; watcher probe passed as above. |
| Fixture source and encoder | v17c accepted exact producer JSON and source NAR/reference receipts; no runtime agreement implied. |
| Corrected-source review and Git projection | v20 head `f1117213` passed all four affected lanes and complete history review. Prior v19b private host projection passed at all four scales; no new container acceptance is implied. |
| Image build and closure seeding | v20 exact 17-output build, 245-node closure, 15 required direct references and archive audit passed. First N1 run also passed all four runtime cache/source identity checks. |
| Shared-storage launcher | Earlier review/fixes and 24 stub tests retained; v20 fresh import/capacity accounting and first N1 completion passed. Further serial runs were canceled; the unused bulk store was removed. |
| OCI startup and isolation | First v20 N1 receipt accepts actual startup/isolation. Canceled partial warm2 adds no accepted measurement; prior receipt/mount-guard failures remain retained. |
| Real SSH and local Nix | Accepted v20 N1 diagnostics match status bytes and nine external requests; all four runtime/source records and the fresh final receipt passed. This is local loopback evidence. |
| Differential integration and timings | First warm N1 run accepted: 297 complete samples, including 270 timed, zero failures. Remaining runs were canceled; repeatability and fresh-cache conclusions are unestablished. |

Keep private runtime/storage/**tmpdir** paths, matching the successful preflight. If a later namespace, mount or OCI gate is refused, record that exact blocker; do not weaken the host or switch to rootful/host-network execution. The namespace result removes the earlier feasibility uncertainty only at its tested boundary.

Primary references: [Podman run](https://docs.podman.io/en/latest/markdown/podman-run.1.html) documents rootless mappings and network modes; the [maintainer's network-none explanation](https://github.com/podman-container-tools/podman/discussions/25199) confirms private loopback use. [Nixpkgs dockerTools](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/images/dockertools.section.md) documents image store registration. These support the design; successful pinned-image workload execution remains a separate gate.

## Accepted capacity direction and bounded launcher brief (2026-10-10)

Lead supplied these observations, not new architect measurements: v5 archive
`/nix/store/206jag98wcndh1wckqr0b260vw5yk3bh-confctl-real-local.tar.gz`, image ID
`sha256:02620ee43d15211b0a072b28a50a8dadb4512962709f14395cd0942472386cda`,
99 layers, approximately 286MB compressed and 1GB of uncompressed layer archives.
One private vfs import occupied about 24GB; host free space was about 146GB.
Archive size is therefore an inadequate import budget. Four further independent
imports could repeat roughly 96GB of that observed cost before container growth
and artifacts; this is an extrapolation, not a measured peak.

Use one **new** session-owned private loaded-image store and run fresh containers
**serially** from that immutable image. Preserve the failed root
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real.AVa9kJ` completely: do not
reuse, mutate, move or delete it. Sharing image storage avoids repeated imports;
it does not promise small writable layers or bound scale-dependent artifacts.
The alternative of reducing image layers/rebuilding is deferred: it changes the
image ID and requires renewed image/closure evidence, while storage reuse needs
only a launcher change. Keeping four loaded stores is not accepted merely because
146GB is currently free; it would need its own demonstrated capacity budget.

### Concrete interface and ownership

The implemented interface replaces the former per-run three-argument launcher:

```text
run.sh init IMAGE_TAR IMAGE_ID CAPACITY_JSON
run.sh run STORAGE_ROOT RUN_JSON CAPACITY_JSON
```

`init` creates a private0700 directory with mktemp under the fixed prefix
`/tmp/2026-10-09-evaluate-confctl-rewrite-language-real-storage.`. It accepts no
existing storage path. It prints that allocated path before expensive work and
retains it on every failure. `run` accepts only a store initialized by this mode;
the existing failed run root and arbitrary existing directories are refused.
Both modes require the verified DEV_SESSION_SLUG/DEV_SESSION_WORKSPACE pair for
this literal session/workspace (watcher explicitly supplies both when absent).
Refuse host uid0, mismatched binding, symlinks/escaped paths, wrong ownership or
group/world-writable tuple directories. This is ownership validation for a trusted
test runner, not a security boundary against another process with the same uid.

Keep graphroot=STORAGE_ROOT/storage, runroot=STORAGE_ROOT/runroot,
XDG_RUNTIME_DIR=STORAGE_ROOT/runtime and tmpdir=STORAGE_ROOT/tmp fixed together.
Record their canonical paths and root device/inode in a schema1 owner manifest,
with session slug, absolute workspace, uid/gid, unique store ID, archive realpath
and SHA256, exact image ID, Podman version and vfs/rootless configuration. Recheck
these fields and live rootless/driver/path facts before every Podman mutation.
Do not point a new runroot/runtime tuple at the retained graphroot.

Use one nonblocking exclusive store lock across initialization or the entire
foreground container run, including evidence finalization. A concurrent caller
fails before load/run; no background worker or queue. Write setup status
`initializing` before loading, and atomically mark `ready` only after successful
load, exact image inspection and import accounting; record the load log and inspect digest. Missing,
malformed or non-ready manifests refuse without repair/reload. Load only in init.
Every run inspects the manifest's exact image ID; a missing/mismatched image fails,
never pulls, silently reloads or follows a tag.

Each run allocates a new private evidence directory outside the shared tuple,
new container ID/name and immutable copied run specification/capacity record.
Record store ID/owner-manifest digest/image inspection plus container ID. The
launcher marks the run in progress, uses `podman create --rm` with the fixed
isolation flags, validates the actual full ID from `podman.cid` and fsyncs it to
`container.id` before `podman start --attach --sig-proxy=true EXACT_ID` under the
same lock. Completion uses that durable ID because automatic removal also
removes Podman's cidfile. An interrupted/unknown prior run refuses reuse
until lead-directed diagnosis, with no guessed recovery or automatic removal.
Container writable root, HOME, keys, configuration, local Nix DB/store changes and
profiles are fresh each time; no volumes, commit-to-image or reuse of a prior
container. Only the new artifact directory is bound. Retain existing `--rm` for
the foreground container; add no prune/rm/store deletion, delayed cleanup or
session lifecycle operation. Preserve partial setup/run evidence on error.

### Capacity gate and evidence

CAPACITY_JSON is a small launcher-only record, separate from benchmark semantics:
schema1, positive integer `reserveBytes`, `reserveInodes`, `budgetBytes`,
`budgetInodes`, and nonempty `basis` identifying the measured/estimated input and
intended import or exact run-spec hash. It is not an application cache policy.
Before init/load and before each run, record filesystem available bytes/inodes
using the invoking user's available capacity and require
`available >= reserve + budget` for both. Check each distinct filesystem holding
tuple/evidence; missing inode information or a missing justified budget blocks
the operation. Preserve capacity inputs and raw readings; do not infer readiness
from compressed image size, apparent size alone or yesterday's free space.
The v10 launcher repeats the enforced gate after accounting immediately before
container creation, then again before attached start. Capacity loss during
creation retains the captured identity and refuses start.

Lead accepted these bootstrap values on 2026-10-10, for both the initial import
and the first bounded N1 calibration run:

```json
{
  "schema": 1,
  "reserveBytes": 21474836480,
  "reserveInodes": 5000000,
  "budgetBytes": 51539607552,
  "budgetInodes": 26000000,
  "basis": "v5 retained import; lead-accepted initial import budget, 2026-10-10"
}
```

The byte values are 20GiB reserve and 48GiB budget. For N1 use the same numbers
and replace `basis` with the calibration designation and exact run-spec hash.
Later runs use observed growth and their own recorded budget basis. These are
allocation margins, not measured CLI costs or new confctl defaults.

Inode basis supplied by lead: the filesystem containing the complete retained
v5 import in AVa9kJ reported 65,536,000 total, 12,554,021 used and 52,981,979 free
inodes. The retained import cannot account for more than the entire filesystem's
used count. Twice 12,554,021 is 25,108,042, conservatively rounded to 26,000,000.
Budget plus reserve is 31,000,000; the reported free count exceeds it by 21,981,979.
This is a sound deliberately loose bound on the retained import's inode footprint,
provided the complete import and proposed tuple are on that same filesystem and
the recorded count includes the completed import. It avoids a competing recursive
scan while replay was running at budget acceptance.

It is **not** a proof of peak import temporary-file usage or arbitrary N1 workload
growth: the twofold margin and first-run budget are conservative envelopes whose
adequacy still needs capacity monitoring/calibration. Recheck available bytes and
inodes immediately before the operation, including any applicable user/quota
limit. The reported `df -i` count is a snapshot, not a reservation; other work
may continue allocating. A store lock excludes only its own tuple's callers.
Replay has now completed; lead keeps import/calibration serialized against other
measurements rather than treating these budgets as simultaneous allocations. No replay
stop or cleanup is authorized by this record. No capacity check may silently
default unknown values to zero or proceed merely because a previous run fitted.

First authorize one bounded calibration run, not all four large runs. Record
allocated storage/evidence bytes and inode counts after import, before container
creation and after foreground completion. Watcher records available-space/inode
high-water consumption during the run with lightweight filesystem queries; no
recursive storage scans during timed samples. Shared-host filesystem activity
limits attribution of that high-water mark and must be reported conservatively.
Watcher uses its existing owned-test cancellation path if the reserve is threatened;
no new cleanup/recovery service is introduced.
Use measured per-run writable-layer and retained-artifact growth to set subsequent
budgets with at least a twofold margin, including any larger scale/spec multiplier.
Recheck free capacity before each run because retained artifacts accumulate.
Do not extrapolate a tiny-scale artifact size unchanged to1000 hosts. If a scaled
budget cannot be justified or met, narrow the next calibration cell or report
that cell unavailable; do not change status concurrency, trim evidence or delete
AVa9kJ. Preserve unknown/high-water uncertainty explicitly.

Reuse shares immutable image data and host page cache, not application state.
Continue to label warm/fresh application modes accurately; independent container
sessions are not independent cold disks. Image load/container setup remain outside
sample timing. Provenance must expose shared store ID and fresh container IDs so
the storage change is reproducible and cannot masquerade as a language speedup.

### Implementation, review and remaining acceptance

Implementer changed `tests/compat/real-local/run.sh`, focused launcher tests
and real-local README for this storage interface. The accepted v10 fixes retain
image.nix, package closures, image ID, workload driver and measured CLI semantics.
The committed `--no-hosts` correction retains capabilities, networking, host-mount
restrictions and the mount guard. No general storage manager was introduced.

The assigned quick-check requirements were shell syntax/style and stubbed
command/FS tests proving
one load, per-run image validation, two fresh run identities, fixed tuple, lock
exclusion and refusal of arbitrary/symlink/foreign/incomplete stores; missing or
mismatched image; interrupted run marker; insufficient bytes/inodes; failed load
never ready; no cleanup command or weakened isolation flags. Existing 41 reference
bytes/normalizers and benchmark scheduling are unaffected. Test the actual
launcher control flow with stubs; do not execute Podman or mount operations in
these quick checks. The watcher completed all 24 launcher stub tests with exit 0
in 68.710s (69s elapsed). They model automatic cidfile removal, durable actual
identity and two serial completions, plus capacity loss during accounting and
creation. Lead verified the full three-path diff and all 160 v10 source hashes.

The retained reviewer examined general, risk/compatibility, architecture and
scope/proportionality lanes at `4c6e67d`, including the complete four-commit
history. Lead closed S-B1 (cidfile lifetime) and S-I1 (capacity recheck timing)
under step 9 after the requested direct fixes and focused checks. Final head
`4773f6a08734e7c06abfb73eabf625d493f05552` retains the first three commits
unchanged. The public interface, schema, isolation, image and measured binaries
did not change, so lead recorded no affected-lane rerun for those direct fixes.
The [review record](review.md#storage-review-narrow-fixes-verified) retains the
findings, dispositions and exact log paths. This reconciliation adds no design
change or new review assignment.

Watcher acceptance after that review: init loads the exact image once; two small
serial runs show fresh container/key/config/HOME/writable-store state, identical
base image, unchanged mount/network/credential boundaries and no mutation of the
failed root. Evidence shows tuple import size does not grow by another import per
run, records actual additional container/artifact cost, and supports capacity
budgets before scaling. Namespace/source and stub success are insufficient.
At the current v20 checkpoint, archive validation, fresh import and the first N1
run passed, including isolation, cache/source agreement, capacity calibration
and its bounded timing cells. Further serial runs were canceled; repeatability
is unestablished. Prior failed-run diagnostics remain retained; all four obsolete
storage subtrees were removed only under the recorded authorization.

## Image contract

Approved minimal implementer scope under tests/compat/real-local/: image.nix, fixture generator and run.sh alongside the existing namespace-only preflight.sh. Keep one image; no sidecar or new general orchestration framework. Use pinned pkgs.dockerTools.buildLayeredImage, no runAsRoot VM build, includeNixDB=true and no fromImage. Verify this argument against the chosen pinned nixpkgs implementation before building. Include all runtime/data/source/seed paths explicitly as dependencies of contents; do not assume paths referenced only by config.Cmd get registered in the image DB. Approval is for this source shape; provisioning and success evidence remain lead/watcher-owned.

Image contains the unchanged original package, confctl-go-prototype, current comparison driver, real Nix/OpenSSH/Git, bash/coreutils/iproute2 and required shared libraries, NSS files, fixture files and source/seed closures. The original package's fixed tool paths must remain present. Do not replace its SSH/Nix with image wrapper stubs. Record package/source/tool hashes separately: the original package runtime dependencies need not equal the fixture's Nixpkgs revision.

Filesystem inside the image:

- Writable disposable /nix/store and /nix/var/nix (image/container storage only), /work/config-{1,10,100,1000}, /root, /run/fixture and /tmp. No host bind of any of these. Only /artifacts is a host bind to a new session-owned empty output directory.
- /etc/passwd has root uid0/gid0 with shell /bin/bash and an sshd privilege-separation account (e.g. uid/gid74), plus matching groups; /var/empty is root-owned0755. /etc/shadow root entry uses a valid nonlocked synthetic hash, **not** `!`/`*`; password login is disabled. This prevents locked-account rejection of public-key login. Use a fixture-only password/hash, never operator credentials.
- /bin/bash and /bin/sh are real shell links; SSH remote command PATH includes image coreutils/bash. /etc/nsswitch.conf uses files for passwd/group/hosts; /etc/hosts has localhost only. No inherited host accounts/configuration.
- /etc/nix/nix.conf: experimental-features=nix-command flakes; build-users-group empty; sandbox=false; substituters empty; builders empty; max-jobs=0 for timed runs. This is a local single-user test store inside the container, not a production Nix setting. No daemon required. Entry sets NIX_REMOTE=local and USER=root; preflight checks Ruby Etc.getlogin returns root before allowing generation writes (Ruby's getlogin fallback uses USER).

No runtime downloads. The image build preloads source trees, required runtime closures and the tiny measurement outputs described below. Time image construction/loading separately from CLI latency. Abort unexpected kernel derivations or broad missing dependency rebuilds; obtain expected cached closures through the lead before proceeding.

## Real module fixture, not static JSON

Use confctl source cc40679d267165aecfa569128438bb55fe910268 and Nixpkgs e4bae1bd10c9c57b2cf517953ab70060a828ee6f (reference flake.lock narHash `sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=`), or a separately named, explicitly recorded variation. Do not silently substitute the host channel. Copy only audited synthetic files; no import of the live site flake, production machine configurations, ignored kernels.json, private datasets or credentials.

Generate and freeze flake.nix/flake.lock before timing. Substitute immutable store paths for the two capitalized placeholders; make confctl a non-flake source input so its unrelated test/development transitive inputs need not be fetched. Nixpkgs remains a real flake, including lib.nixosSystem. A path-locked fixture may have null revision metadata; this is an explicit fixture property, not fake revision equality.

```nix
{
  inputs.confctl = { url = "path:CONFCTL_SOURCE_STORE"; flake = false; };
  inputs.nixpkgs.url = "path:NIXPKGS_SOURCE_STORE";
  outputs = inputs@{ self, ... }: {
    confctl = (import (inputs.confctl + "/nix/flake/mk-confctl-outputs.nix")) {
      confDir = ./.;
      inherit inputs;
      system = "x86_64-linux";
      channels.fixture = { nixpkgs = "nixpkgs"; };
    };
  };
}
```

cluster/module-list.nix is `[ ./inventory.nix ]`; count.nix is the literal scale; data/default.nix is `{ lib }: { }`; modules/module-list.nix is `{ nixos = []; vpsadminos = []; }`. configs/confctl.nix explicitly sets list.columns `[ "name" "spin" "host.fqdn" "labels.site" ]`, nix.impureEval=false and nix.legacyNixPath=false. Inventory module:

```nix
{ lib, ... }:
let
  count = import ../count.nix;
  names = map (i: "lab/nodes/node" + lib.fixedWidthNumber 4 i) (lib.range 1 count);
in {
  cluster = lib.genAttrs names (name: {
    spin = "nixos";
    managed = true;
    inputs.channels = [ "fixture" ];
    host = {
      name = builtins.baseNameOf name;
      location = "local";
      domain = "example.invalid";
      target = "127.0.0.1";
      port = 2222;
    };
    tags = [ "fixture" "node" ];
    labels = { site = "lab"; rack = "a"; detail = { inherit name; }; };
    netboot.enable = true;
    buildAttribute = [ "system" "build" "confctlMeasurement" ];
  });
}
```

This exercises the unchanged mkConfctlOutputs cluster evalModules, defaults/derived host fields, stable keys, settings eval-config, machinesJson writeText realization and per-machine inputsInfo. It measures synthetic site-shaped metadata, **not full site/NixOS system evaluation on ls/status-none**. Full systems are lazy until build outputs are requested. Keep heterogeneous/carried/error fixtures in the characterization suite; no need to start1000 daemons or import full vpsAdminOS for this tier. All N hosts deliberately share one local SSH service; report this as a transport/startup stress workload, not a fleet network model.

Source boundaries: [mk-confctl-outputs:44–70](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L44), [settings:309–336](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L309), [outputs:508–523](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/nix/flake/mk-confctl-outputs.nix#L508). Preserve hashes of generated fixture files, exact lock and source store paths in every run manifest.

## SSH configuration and startup contract

Entry generates new fixture-only host/client ed25519 keys in /run/fixture, never in an operator home; chmod0700 directory/0600 private keys. Public client key goes in /run/fixture/authorized_keys, root-owned0600. Generate known_hosts directly from the generated host public key (no trust-on-first-use/keyscan race). It is keyed by HostKeyAlias `confctl-fixture`. Validate sshd config with the **image's pinned binary** before starting it.

```text
Port 2222
ListenAddress 127.0.0.1
HostKey /run/fixture/host_ed25519
PidFile /run/fixture/sshd.pid
AuthorizedKeysFile /run/fixture/authorized_keys
PermitRootLogin prohibit-password
PubkeyAuthentication yes
AuthenticationMethods publickey
PasswordAuthentication no
KbdInteractiveAuthentication no
UsePAM no
PermitEmptyPasswords no
AllowUsers root
StrictModes yes
UseDNS no
AllowAgentForwarding no
AllowTcpForwarding no
X11Forwarding no
PermitTunnel no
PermitUserEnvironment no
MaxStartups 2048:100:2048
LogLevel ERROR
```

Client /run/fixture/ssh_config:

```text
Host 127.0.0.1
  HostName 127.0.0.1
  HostKeyAlias confctl-fixture
  IdentityFile /run/fixture/client_ed25519
  IdentitiesOnly yes
  IdentityAgent none
  UserKnownHostsFile /run/fixture/known_hosts
  GlobalKnownHostsFile /dev/null
  StrictHostKeyChecking yes
  BatchMode yes
  ProxyCommand none
  ProxyJump none
  ControlMaster no
  ControlPath none
  LogLevel ERROR
```

Set CONFCTL_SSH_CONFIG to that file for both candidates; metadata supplies port2222 and confctl supplies root. Do not set target literal `localhost`, which would bypass SSH. No new confctl connection timeout or worker cap. MaxStartups is an explicit server fixture capacity setting; preflight must detect fd/pid/memory saturation or sshd throttling at1000 and record an unavailable cell rather than reduce confctl's selected-machine-count concurrency. Inspect the pinned sshd's effective per-source limits/penalties; relax those **only in the fixture server**, explicitly recorded, if they otherwise throttle this shared-loopback workload.

Entry runs `/bin/sshd -t -f /run/fixture/sshd_config`, then supervises `/bin/sshd -D -e -f /run/fixture/sshd_config`; validates `/bin/ssh -F /run/fixture/ssh_config -l root -p 2222 127.0.0.1 'id -u'` returns0. Supervision, key generation and readiness are outside measured samples. Save sshd stderr and process status. Source [MachineControl SSH argv](https://github.com/vpsfreecz/confctl/blob/cc40679d267165aecfa569128438bb55fe910268/lib/confctl/machine_control.rb#L177); settings documented in [sshd_config](https://man.openbsd.org/sshd_config).

## Cached no-op build and existing generation

For the single-node config only, add cluster/lab/nodes/node0001/config.nix defining a distinct measurement output, **not overriding system.build.toplevel**:

```nix
{ pkgs, inputsInfo, ... }: {
  system.stateVersion = "25.11";
  system.build.confctlMeasurement = pkgs.runCommand "confctl-measurement-system" {} ''
    mkdir -p "$out/etc/confctl"
    cp ${pkgs.writeText "inputs-info.json" (builtins.toJSON inputsInfo)} \
      "$out/etc/confctl/inputs-info.json"
  '';
}
```

This requests real NixOS module evaluation through the original build path and realizes only a tiny fixture output plus the unchanged autoRollback derivation. It does not build a bootable OS or kernel. Preseed/cache those outputs and each scale's machinesJson in the image; include complete valid store registrations. All timed builds use max-jobs0 and empty substituters/builders; any missing output is a failed prerequisite, not permission to build a kernel. Before image construction, watcher checks `nix build --dry-run --json` for the exact selected installables; only expected tiny fixture derivations may be built after dependencies are cached. Missing base toolchain/Ruby/kernel closure is escalated to lead.

Concrete preparation command shapes (untimed, in generated fixture CWD): `nix flake lock --offline` creates its local-path lock while assembling image inputs; freeze/hash it before runs. For each scale, `nix build --offline --no-link --no-write-lock-file --no-update-lock-file --max-jobs 0 .#confctl.machinesJson` verifies the preseeded output. For config-1 obtain the exact safe key with `nix eval --offline --raw --no-write-lock-file --no-update-lock-file .#confctl.machineKeys --apply 'x: x."lab/nodes/node0001"'`; the driver uses that returned value as an argv element, never shell eval. Exact build installables are `.#confctl.build.KEY.toplevel` and `.#confctl.build.KEY.autoRollback`; pass both to `nix build --offline --no-link --no-write-lock-file --no-update-lock-file --max-jobs 0`. A missing output fails this cache gate. The earlier image-assembly dry run uses these same two attributes; do not realize an entire flake's packages/checks/tests or default system toplevel.

Inside disposable store, untimed Ruby `build --yes --max-jobs 0 lab/nodes/node0001` creates authentic generation.json/current/GC roots. Confirm Etc.getlogin=root and actual root links under container /nix/var/nix/gcroots/per-user/root, with no host mount. Record generation name and resolve its toplevel. Seed /run/current-system, /nix/var/nix/profiles/system and system-1-link to that fixture toplevel, and copy its inputs-info.json to /etc/confctl/inputs-info.json; capture these artificial remote files as fixture data. Real cat/realpath/bash/stat execute over actual SSH; only their filesystem contents are synthetic.

Measure separately: Ruby status --yes --generation current; Ruby plain status --yes (cached no-op build); optional Ruby build --yes --max-jobs0. These are **Ruby-only diagnostic cells**, never compared with unsupported native generation behavior. Repeat from a declared warmed generation state; generation reuse should prevent new roots after initial setup. No generation remove/rotate/GC, profile activation, reboot or deploy command is required. Actual full-system cached-build timing remains unavailable unless a separately verified complete cached OS closure and suitable protected fixture are supplied.

## Run specification and unchanged container boundary

The shared-storage interface above supersedes the former per-run load recipe and three-argument run.sh invocation. The following specification is consumed by `/bin/fixture-run` inside each fresh container. It validates allowlisted workflows and runs the existing driver **inside** the container; Podman setup is outside timed sample intervals. No commands in this document were executed by the architect.

```json
{
  "schema": 1,
  "tier": "real-local-container",
  "scales": [1, 10, 100, 1000],
  "workflows": ["help", "ls", "status-none"],
  "rubyOnly": ["status-current", "status-cached-noop-build"],
  "samplesPerCell": 30,
  "sessionIndex": 1,
  "pairOrderSeed": 20261009,
  "cacheMode": "warm",
  "trace": false
}
```

Caller remains uid1000; no sudo. The bounded sequence is:

```text
bash tests/compat/real-local/run.sh init IMAGE_TAR IMAGE_ID import-capacity.json
bash tests/compat/real-local/run.sh run PRINTED_STORAGE_ROOT run-1.json run-1-capacity.json
bash tests/compat/real-local/run.sh run PRINTED_STORAGE_ROOT run-2.json run-2-capacity.json
```

The fixed tuple retains vfs/cgroupfs/file-events settings and removal of ambient
SSH_AUTH_SOCK/CONTAINER_HOST/CONTAINER_CONNECTION. Each fresh `podman create` retains
`--rm --pull never --network none --userns host --user 0:0 --cgroups disabled`,
no-new-privileges, cap-drop ALL and only CHOWN/DAC_OVERRIDE/FOWNER/SETUID/SETGID/
SYS_CHROOT/KILL, pids-limit0 and nofile65536:65536. The implementer's separate
`--no-hosts` fix prevents an extra generated hosts bind without relaxing the mount
guard. Only that run's new artifact directory is bound to /artifacts. The image ID
comes from the validated owner manifest, never a caller-supplied replacement tag.
The launcher captures the actual ID durably and starts that exact container with
attached output and signal forwarding under the same store lock, as described above.

`run.json` must be populated before run. Rootless `--userns host` refers to Podman's rootless mapping, not host UID0; require info rootless=true and record inside/outside uid/gid maps. Namespace loopback must already be up under network-none; if it is not, report a fixture preflight failure, not a switch to host networking. No NET_ADMIN capability is needed by this recipe. If ulimit cannot be satisfied, record actual limits and reject cells exceeding verified server capacity.

Before samples, supervisor verifies: uid0 mapped to unprivileged caller; no non-loopback interface/default route; only listener127.0.0.1:2222; no host socket/bind besides /artifacts; empty agent/API credential environment; real Nix local DB/store seeded and offline; original/candidate hashes match manifest; SSH root handshake works; runtime max-jobs0 and no substitutions. Container environment is explicit: USER=root, its own HOME=/root, XDG_CACHE_HOME=/root/.cache, NIX_REMOTE=local, CONFCTL_SSH_CONFIG fixture path, CONFCTL_TTY=0, NO_COLOR=1, PAGER empty, TZ=UTC, fixed locale. PTY cells are separate and fixed-width.

Actual timed argv in /work/config-N: `[original,"--help"]`, `[candidate,"--help"]`, `[binary,"ls"]`, `[binary,"status","--yes","--generation","none"]`; Ruby-only cells above use /work/config-1. Keep original package absolute executable path, not a symlink wrapper that edits args/environment differently. Measure first useful output and total time, same pairing protocol and trace separation as main brief; repeat a second fresh container session with distinct keys and writable application/store state, sharing only the pinned image storage tuple. Warmup and first eval/source-copy costs are reported separately; no cold OS-cache claim.

## Failure, fallback and evidence limits

Any namespace/rootless/SSH auth/seed-store failure blocks this real tier. Retain successful fake-tool/source results but never rename them real SSH/Nix integration. The existing tests/suite/deploy/base.nix and tests/make-test.nix show a Nix test VM route; a fallback requires an explicitly owned runner, cached kernel/boot closure and fresh watcher. It must first inspect the complete build plan and refuse a local kernel build. No existing other-session VM/worktree or cluster may be reused. Ambient lack of qemu is not solved by an unreviewed download or starting host root sshd. Report the blocker if neither authorized route is feasible.

The supervisor owns only the disposable test process tree; the foreground run's container lifetime ends with the existing --rm behavior. Retain artifacts and shared storage. This brief authorizes no cleanup, including deletion of failed or old roots, and no development session stop/archive/delete.

Artifact manifest adds image derivation/hash/ID, pinned source/Nixpkgs hashes, seed store path inventory, effective sshd/client/Nix configs, uid/gid maps, network/mount/limit evidence, environment allowlist, exact fixture bytes and real process trace. Store raw/normalized outputs under this session's verification/compat and verification/bench directories. Rootless vfs/image filesystem overhead and one-server contention are limitations; results cannot establish WAN latency, independent-host scalability, complete site evaluation cost or deployment parity.
