# int.blog native publication lifecycle preflight

## Final result

The exact `dc9e236b20d78a53786577976dc40976348a77ad` verification passed at
`2026-12-13T17:32:26Z`. The real one-host confctl build ran once and built
41 local derivations with no fetches. Its normal generation
`2026-12-13--18-26-23` has registered `toplevel` and `auto_rollback` roots
under the checkout's
`.confctl/generations/cz.vpsfree:containers:int.blog/2026-12-13--18-26-23/`.
They bind the expected system `pqm40v0k…` and rollback `5pzrqss…`.
Built configuration metadata records the exact clean commit. The built
input metadata and generation record match stable `66c57d83` and OS
`9f346619` from the exact dry plan.

The rooted test driver built 93 local derivations after sharing outputs from
the host build, and copied the planned 43 cache paths. It ran one disposable
VM with one persistent disk, two genuine later boots and no production data.
The native test ran for 194 seconds and finished with six passing assertions:

- The original publisher answered on guest loopback and entered schema-2
  resumed state through the existing helper.
- Native boot staging left the running system, boot ID, receiver invocation
  and control bytes unchanged.
- Native live switch started a new ready receiver and resumed publication on
  the selected candidate, with a matching activation record and stable lock.
- The first later boot selected the staged generation and resumed from the
  exact previous generation and policy.
- A manual pause survived the next real boot with byte-identical state.
- The deliberately failed native activation returned 2, selected the
  destination, and started a new receiver that served HTTP 404. The receiver
  logged `activation-unverified`. The root-only activation record retained
  its attempt without a success hash. The exact automatic source/destination
  pause and stable lock survived.

The guest, driver and watcher joined. The test driver removed guest state.
The compact scratch data and driver root remain for lead acceptance. Full
host, fixture build and native logs are in `dc9e-run-checks`, with the joined
terminal receipt, root paths and built metadata. The JUnit result is
`runtime-dc9e/junit.xml` (one test, zero failures or errors). Native log
SHA256 `25102914cdb4ddce959e07e2f7352f7b6f01aa0c6523e7c1c4ed4a7f0257d620`.
The CONFIG checkout is clean. No actual host connection, copy, activation,
publication or merge was performed by this package.

The terminal lead report `2d38b186-2466-4f5d-b2b6-49e4c5edb3b6` was submitted and retried.
Delivery could not be confirmed, so this record provides the handoff.

## Amended fixture and exact plans

Amended CONFIG `dc9e236b20d78a53786577976dc40976348a77ad`, tree
`2d8a522b4e1f971a7cdb8eb0f4b7fa376c6be543`, was clean before and after the
two dry plans. Each exported product file matches its committed Git blob.
Lock digest `43aa2124d78c75373291bf01804d96d0194c7647b67e818ac1147503a5816056`.
Independent reviewer0 returned zero findings on the amended commit, and
the lead released both checks. The local execution wrapper
`/tmp/blog-native-2611-Xx3yKr/run-dc9e.sh` runs the real host build and its
output checks before the single disposable guest. Its SHA256 is
`f42af7607322423631ea9291db876254dfde6955830d6e2909ad10541aaed232`.
The fresh watcher was resolved from installed dev-workspace 0.2.0 catalog
`54c79c454ebaece417c854fba158866eb41fa593259c0b9e6c1c7d9c910305f1`,
utility `verification_watcher`, GPT-6 Luna at low effort. Logs and first
terminal result are written under `dc9e-run` in the same scratch directory.

The first wrapper stopped before either build. Its `confctl ls` command
succeeded and emitted the dev-shell banner plus the one expected host.
The host guard counted the banner as a second row and exited 1. The original
selector and terminal files stay in `dc9e-run`. The continuation validates
the recorded single host after dropping that exact banner, then starts the
first unrun build. It does not rerun selection. Its script is
`run-dc9e-checks.sh`, SHA256
`ff482e378f45fa708e74a50e60b3143dd340c2f6dab476fd90c29f59e2c412fb`.
The continuation records its own logs under `dc9e-run-checks`.
The exact-plan report was submitted to the lead and retried with the same
message ID. Delivery remains unconfirmed.

The scratch drafts `amended-fixture.nix` and `amended-lifecycle.py` add one
failure case to the existing guest. The fixture still stages boot, switches
successfully once, boots the next generation, and proves manual pause survives
another boot. It then manually resumes and uses the first specialisation
again, this time through its native `switch-to-configuration test` with a
guest-private `/run/blog-fixture-fail-activation` marker. The marker makes a
fixture-only NixOS activation snippet fail after `etc`. The real activation
script records that failure while still setting `/run/current-system`. The
real switch command continues through the systemd start operations and reports
the activation failure. The test requires the exact failure diagnostic, a
selected destination, a newly started receiver serving its loopback endpoint,
and a schema-2 pause still owned by the exact source and destination. It also
checks the stable lock inode and verifies that the boot ID does not change.
This adds no generation build, guest, or reboot to the original topology.

Static Nix parsing and Python compilation passed. The exact amended fixture
dry plan passed with 101 local fixture derivations and 43 cache paths
(213.5 MiB download, 1.2 GiB unpacked). It uses the same cached QEMU and Linux
initrd as the first plan. No cold kernel, compiler or QEMU build appeared.
KVM was accessible with 251 GiB free disk and roughly 64 GiB available memory.
The original dry-plan evidence is retained below.

The fixture derivation is
`/nix/store/03p8vmz7lh380vix70x150ff35wlj4gf-nixos-test-driver-blog-publication-native-lifecycle.drv`.
Expected output
`/nix/store/h8415anr2ymzyjxrl4jic5xwir9pcjhx-nixos-test-driver-blog-publication-native-lifecycle`.
Scratch `/tmp/blog-native-2611-Xx3yKr` holds `dc9e-inputs.sha256` and
`dc9e-fixture-plan.stderr`. The latter has SHA256
`dce7890b7b2156f2dc31b5f1111816e7592a3f4046d2553cc2cad3e4df4c52f9`.

After review release, use the standard Nix build and driver in that scratch
directory, with one verification watcher (or visible parent fallback):

```sh
sha256sum --status -c dc9e-inputs.sha256
nix build --max-jobs 2 --cores 4 --builders "" --option fallback false \
  --option allow-import-from-derivation false --no-update-lock-file \
  --no-write-lock-file --out-link "$PWD/driver-dc9e" --file "$PWD/amended-fixture.nix" driver
mkdir "$PWD/runtime-dc9e"
./driver-dc9e/bin/nixos-test-driver -o "$PWD/runtime-dc9e" \
  --junit-xml "$PWD/runtime-dc9e/junit.xml"
```

Verify the driver output and registered root before launch. The first
evidence marker is the original receiver live and resumed. Allow about
8–12 minutes for build and native test and retain both logs. The driver
owns guest teardown. Confirm that it and the one guest have joined.

## Amended source and real host build

Implementer1 owns the current source amendment and confirmed that the
receiver will remain live while automatic resume requires successful native
activation. The fixture uses that boundary. The source-owner clarification
was delivered. The fixture checks the observer record's system, boot and attempt identity
and root-only mode. Successful live and boot activation must record the active
policy hash. The injected failure must retain only the attempt, without a
success hash.

The CONFIG repository also requires an ordinary build of
`cz.vpsfree/containers/int.blog`. The real closure and the synthetic VM cover
different boundaries. Exact CONFIG checkout
`worktrees/2026-12-01-vpsadminos-nixpkgs-2611/configuration-blog-deploy`
selects pinned confctl `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`. The
machine declares `nixos-stable` and `os-staging`. Its publication credential
is a runtime `LoadCredential` path. Preflight requires no access to that file
or to the machine.

The single public build-plan entry resolved to
`m_cz_vpsfree_containers_int_blog_f52cb361` with stable nixpkgs
`66c57d8321982360dbdfea29dc7815778ae28b97` and OS staging
`9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2`. Its two normal build
installables planned 41 local derivations and no cache fetches. The plan
is limited to the blog helpers, generated NixOS configuration and units,
and system assembly. It has no cold kernel or compiler. Expected output
`/nix/store/pqm40v0kpwmyb2iksys2r3hp3yk576yh-nixos-system-blog-26.11.20261211.66c57d8`
from `47m9dw0ax5j6h0qm5xhwcbm1cm74h0dy`, plus the already valid shared rollback
`/nix/store/5pzrqssyskbbi66kv3zfc1f52pqwcif5-auto-rollback.rb`.
The receipt files `dc9e-host-inputs.json`, `dc9e-host-outputs.json` and
`dc9e-host-plan.stderr` are in the same scratch directory. The plan digest
is `e27fd3b3e0242f2f12afad87515483948d50a6cf18a4679fa1a7aa9e10fe8bc9`.
The successful dry plan used these commands from the exact checkout:

```sh
host=cz.vpsfree/containers/int.blog
key=$(nix eval --impure --json --no-update-lock-file --no-write-lock-file \
  --max-jobs 0 --builders "" --option allow-import-from-derivation false \
  --apply "plan: plan.\"$host\".key" .#confctl.buildPlan | jq -er .)
nix build --dry-run --no-link --impure --no-update-lock-file --no-write-lock-file \
  --max-jobs 2 --cores 4 --builders "" --option fallback false \
  --option allow-import-from-derivation false \
  ".#confctl.build.$key.toplevel" ".#confctl.build.$key.autoRollback"
```

Keep the two derivation/output identities and the ordinary signed-cache
plan. Report missing inputs, any unexpected IFD, cold toolchain/kernel or
material cost before starting an actual build. The pinned CLI has no
`confctl build --dry-run` option, so the dry Nix command uses its published
installables. After review release, the normal build command from the clean
amended checkout is:

```sh
nix develop --no-update-lock-file --no-write-lock-file -c \
  confctl ls --managed yes --hide-header --output name cz.vpsfree/containers/int.blog
nix develop --no-update-lock-file --no-write-lock-file -c \
  confctl build --yes --max-jobs 2 --cores 4 cz.vpsfree/containers/int.blog
```

Require exactly one machine from `ls`. Verify the normal generation, root
links, expected toplevel and rollback paths, and built revision/input
metadata. Keep the fixture and host-build receipts distinct. No credential
read, copy, activation or production endpoint check is needed.

## Initial dry-plan evidence

The initial isolated fixture binds CONFIG baseline `8795177f1288d035db393cbfab558ddbfa6f0abd`
and original candidate `d389f205f06d329809591e410b29fed11ee02ba5`, tree
`6152f788c8c2d420923e30997ea683a3afbe3abb`. Each generation imports its
own committed `static-blog.nix` and `blog-upload.nix` and their two exact
Python sources. All four files were exported from Git for each revision.
The fixture uses the exact pinned stable nixpkgs `66c57d8321982360dbdfea29dc7815778ae28b97`.
The blog fixture bypasses the rest of the site configuration, which keeps
production credentials, host networking, the public nginx proxy and actual
blog data outside the test. It uses a public test string for LoadCredential
and checks HTTP on the receiver's guest loopback listener.

Use the existing NixOS `runNixOSTest` driver with one private KVM VM,
a persistent disposable 2-GiB disk, two virtual CPUs and 2 GiB RAM. Its
network is restricted and has no forwarding. The host Nix store is mounted
read-only in the guest. The standard test VM boots with GRUB. The guest
profiles and two native NixOS specialisations distinguish three actual
generation paths. The original generation uses the unmodified old module
and publisher. Two candidate generations use the unmodified new publisher
and differ by a fixture marker.

1. Establish the original publisher's real schema-2 resumed record through
   the existing `maintenance-exit` command, and verify its localhost receiver.
2. Stage the first candidate with guest profile selection and its native
   `switch-to-configuration boot`. Require byte-identical control state,
   unchanged publisher invocation, boot ID and live system.
3. Switch live once through the first candidate's native command. Require
   a new receiver invocation and an active publication target, unchanged
   boot ID and stable lock inode, and resumed control bound to the candidate.
4. Stage the distinct next generation and reboot the same disposable disk.
   Require exact real booted-system identity, a successful receiver start
   and a completed boot decision whose predecessor records the live switch.
5. Call ordinary `maintenance-enter` and reboot again. Require the exact
   manual pause record to survive and the startup decision to complete.
   The receiver can answer HTTP while publication admission remains paused.

This test measures lifecycle and native ordering. Owner2's existing Nix and
Python checks cover concurrency, policy and failed-start edge cases. The
fixture uses an empty disposable blog content store and makes no live
uploads.

## Bounded plan

The local KVM device is accessible. Preflight found about 255 GiB free and
64 GiB available RAM. Native driver
`51nc5a0srz5yw1j1n0lz6p7961fq02ii-nixos-test-driver-blog-publication-native-lifecycle.drv`
has a dry plan of 99 local fixture, unit, VM and driver derivations plus 43
ordinary signed cache paths (213.5 MiB compressed, 1.2 GiB unpacked). The
pinned native kernel's initrd and QEMU 11.1.2 are represented by binary
cache paths; no cold kernel, compiler or QEMU build is planned. The one
local guest disk image is just the disposable fixture.

Scratch `/tmp/blog-native-2611-Xx3yKr` holds the exact exports, driver
expression and lifecycle script. SHA256 binds the expression
`c767c035c3ea228899b4bfe5464c135810caadc1d773350c13d48e7753f883c1`,
Python script `b93000a21218c23ea00920444fe5e6f001646d384c019aee29d7d431a64b98e7`,
and accepted dry-plan output
`b5a75268270ed0e0cd5433f9e21124ed994d113fc23e6355e30d3115d67b28e7`.
The first two evaluation attempts exposed fixture-only package-set wiring
for independent NixOS specialisations; their logs are retained. The final
dry plan passed with the pinned package set explicitly supplied to both
children. No fixture derivation was realized and no guest launched.

