# Config derivation missing at the registered runtime boundary

## Scope and first failure

This is the same interactive `ct top` reconnect package, following the lead's
bounded releases at 2026-12-30 15:27Z and 15:32Z. The accepted source remains
`1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`, frozen over assigned base
`f5686f310b1f58af0f0ca6e2d9377489cd35fd25`. Source/index, publication, captured
comparison, all 49 accepted packet artifact hashes, and the original launcher
remain unchanged. No migrations, history edits, pin changes, product changes or
current-target-readiness claim arise from this diagnosis. Staging-refresh deferral
and the earlier VM coverage gaps remain as recorded in `implementation-evidence.md`.

The lead accepted/registered the narrow packet at **15:27Z**, once:

- operation ID: `24f3b935-14fb-4cbd-8217-5e4d32eace86`
- runtime-local service ID: `93cbaa90-edab-58aa-b4d1-2e38c1a55616`
- authoritative terminal supplied by lead: failed, exit 1, duration 2813 ms,
  terminal time **2026-12-30T15:27:11Z**
- exact retained runtime log (read directly):
  `/home/aither/.local/state/dev-workspaces/managed-monitors-v1/6c47517bb6dd10a44b0ae21605f8685cb01c94db2bc409acc4f776721e587839/2026-12-30-ct-top-reconnect/24f3b935-14fb-4cbd-8217-5e4d32eace86.json.log`

Its sole line is:

```text
error: path '/nix/store/7bibfpc1h3jisxyg4cp911w9nx7qxy6r-os-test-osctld-restart.json.drv' is not valid
```

The unchanged launcher checks this derivation at lines 39–40, **before** its
attempt/state allocation at lines 42–45, before roots, source-wrapper realization,
its later exact config instantiation, product realization, helper gate or VM.
Consequently no attempt/state was assigned, and no new capture placeholders can
be mapped. This result is not a VM/helper-gate/product failure or coverage claim.
The script's preceding canonical namespace/head/clean-source/override guards were
before this error; the sole-line runtime log does not independently print their
values or provide a complete runtime store-context receipt.

## Confirmed cause versus unproved removal mechanism

**Confirmed failure cause:** the launcher required an evaluated config `.drv`
which was no longer present/valid at the runtime boundary. Preparation verified
it once but did not durably root that derivation across the preparation/registration
gap. Its later in-launcher instantiation was unreachable because the early
validity guard failed first. The guard correctly failed closed and must remain.

The 15:16 preparation receipt recorded exact `7bib…` from the actual packaged
runner and successful config validity. At 15:30 local inspection, config `7bib…`,
guest `vm2…`, and squashfs `iyw…` derivations were absent/invalid; frozen source
`h2…` and source-wrapper derivation `xa5…` were valid. At 15:34 the wrapper `.drv`
was also absent. The regenerated config had no durable roots reported by the
local `--query --roots`. Fresh actual-runner instantiation also explicitly warned
that the unrooted result might be removed by the garbage collector.

**Not established:** who or what removed these paths. Collection is a hypothesis,
not a proved cause. Previously admitted bounded journal reads provided no
attributable deletion evidence; investigation stopped at the lead's bounded
regeneration/retention direction. No collector, namespace or infrastructure work
is proposed.

Local diagnostics ran in `mnt:[4026533737]`; the accepted runtime launcher guards
`mnt:[4026531832]`. Local `/nix/store` is a read-only ext4 bind mount, with the
normal `auto` store setting and no inspected NIX_REMOTE/store override. This does
not substitute for actual runtime-context validity or prove runtime/local input
or store equivalence. The proposal performs regeneration and root checks in the
guarded runtime context rather than relying on local path lifetime.

## Exact-input regeneration and availability evidence

All checks below are **local**, not an executed runtime repair or durable rooting:

1. Offline, no-IFD reevaluation of the exact frozen `h2…` source with the accepted
   `sourceInfo` produced a JSON object equal in every field to the accepted
   preflight: config/guest/squashfs, sourceInfo, rendered script hash, unchanged
   kernel/initrd/QEMU/virtiofs and resource/bound fields.
2. The actual packaged source resolver expression, using its exact `vxpk…`
   nixpkgs input and x86_64-linux, regenerated the identical wrapper identity.
3. Fresh **actual packaged runner** `nix/evaluate-tests.nix` instantiation against
   frozen `h2…`, mode `testJson`, path `osctld/restart`, configuration `null`, and
   the same sourceInfo returned exactly `7bib…`. No IFD or output build occurred.
4. Wrapper and config derivation closures contained **3189 paths**, all valid at
   the local check. The regenerated guest derivation JSON exactly matched the
   retained accepted guest derivation JSON.
5. The config dry-run exactly matched the accepted **16 userspace/config**
   derivations: no fetch or selected-kernel build. The four new wrapper/config/
   guest/squashfs outputs remained absent/unrealized at the check.
6. Existing runner/package/resolver nixpkgs/Ruby/helper/selected kernel out+drv/
   initrd/QEMU/virtiofs availability was checked. Source flake.lock and helper
   hashes remained those in the accepted packet. Local store settings reported
   keep-derivations=true, keep-outputs=false: rooting `.drv` files alone must not
   be mistaken for retaining all cached outputs.

Exact regenerated paths:

| Item | Derivation | Output (not realized) |
|---|---|---|
| Wrapper | `/nix/store/xa5wy9d370glyxahnjr2g93vls59sax8-test-runner-repository-source.drv` | `/nix/store/1pc3qivkwgjznbib99gyi73p76sysn79-test-runner-repository-source` |
| Config | `/nix/store/7bibfpc1h3jisxyg4cp911w9nx7qxy6r-os-test-osctld-restart.json.drv` | `/nix/store/r3dryl8fpway65vf03qh5b7b4mqnmdx6-os-test-osctld-restart.json` |
| Guest | `/nix/store/vm2s7bd9fw763j91nk9370kpaiv7aczx-vpsadminos-system-vpsadminos-26.11.git.1007a7d.drv` | `/nix/store/xy6zbvcfw2v7095rl04zdbwn6qa2x34q-vpsadminos-system-vpsadminos-26.11.git.1007a7d` |
| Squashfs | `/nix/store/iyw9h7bya185kh8wy697ilx789q257j4-squashfs.img.drv` | `/nix/store/cpmd2cl36ghq7xnb3cssn9rjk4c0v75z-squashfs.img` |

Actual frozen source remains `/nix/store/h2bccmxyhx72dz080inv50l5alkg6jk3-source`,
revision `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`, shortRev `1007a7d`,
dirty=true with the same seven ignored extras (not a pristine commit-only source).
The executable runner remains `/nix/store/3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner`
and packaged runner `/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner`.
The script/helper hashes, actual wait helper, shell/resource/assertion bounds and
prior VM gaps are unchanged from the accepted packet.

## Smallest correction and preparation-only proposal — NOT EXECUTED

Preserve the accepted launcher byte-for-byte, including its early `.drv` validity
guard. **Before any separately authorized future launch**, prepare its exact
prerequisites in the guarded runtime namespace and retain them through handoff:

1. Recheck canonical cwd, exact clean HEAD/frozen source and no inherited overrides.
2. Create a distinct durable **preparation receipt** directory in the existing
   work root, not a test attempt or /tmp VM state. Retain every outcome.
3. Register explicit roots for the 10 exact already-cached source/runtime inputs.
   The proposed cached-output root calls disable substitution and both local and
   remote builds; missing inputs fail instead of fetching/building. This is not
   source-wrapper/config/guest/squashfs realization or a kernel-dev requirement.
4. Use the actual packaged resolver and runner to instantiate/root precisely the
   existing wrapper and config **derivations**, atomically via `--add-root` and
   `--indirect`. Enforce their expected `.drv` and wrapper output identities.
   The config `.drv` root retains its guest/squashfs/kernel derivation closure;
   explicit cached-output roots avoid relying on keep-outputs.
5. Verify the full frozen preflight equality, all derivation requisites/required
   membership, registered roots, selected cached kernel out+drv, and the exact
   accepted no-fetch/no-kernel-build dry-run. Stop on any difference.
6. Return **that actual runtime preparation terminal/log/root receipt to lead for
   acceptance**. Do not invoke the launcher. Leave roots/receipts in place.

Prepared file: **`vm-prepare-socket-poll-derivations.proposed.sh`**

SHA256: **`c4fcf6559ed8d89bf0b3c713e4c69771b0e0ba2c2dfba9894ccdcd5ce305c750`**

This proposal passed `/bin/sh -n`, exact approved store-path/root-literal checks,
cached-only legacy option parsing via a read-only validity invocation, and static
checks excluding a parent launch, new product build or cleanup command. It has
**not been run, registered, accepted or used to create roots**. The first combined
local check stopped after its successful live checks only because the static
whitelist omitted the already-approved initrd store-root prefix. The corrected
standalone static validator passed; those unchanged live checks were not repeated.
A separate constant-only option check established that legacy `nix-instantiate`
does not accept `--offline`; the proposal correctly does not use it there. Its
modern frozen-source/preflight reevaluations are offline, and all instantiations
forbid IFD. Failed checks and their receipts are retained rather than hidden.

The accepted launcher is unchanged:

- file: `vm-osctld-restart-socket-poll-fixed.sh`
- SHA256: `db3b6de6925aae17e51030286b57c4a7a0f105daf5de2480c2658bfac40a2917`
- no guard removal/movement, timeout/attempt/job/assertion/resource change,
  kernel build, capture mapping, launch, registration, retry or cleanup

**Next dependency:** lead acceptance of this preparation-only proposal and a
separate release to execute it in runtime. Only a successful accepted runtime
preparation receipt can establish the missing boundary input/retention evidence.
Any subsequent parent registration/launch remains another lead decision, retains
fresh host/source/capacity/quiescence checks and all original realization/helper
gates, and executes the same whole parent once under unchanged bounds. Capture
attempt/state/service placeholders remain unassigned and not runnable. No cleanup
is authorized. Local success here is neither VM coverage nor current-target readiness.

## Retained receipts

All files are in the same work root as this document:

- `socket-poll-runtime-boundary-store-context.log`
- `socket-poll-runtime-boundary-availability.json` (pre-regeneration local state)
- `socket-poll-runtime-boundary-lifetime.log`
- `socket-poll-runtime-boundary-preparation-options.log`
- `socket-poll-runtime-boundary-evaluation.json` / `.stderr`
- `socket-poll-runtime-boundary-regeneration.log`
- `socket-poll-runtime-boundary-source-wrapper.json` / `.stderr`
- `socket-poll-runtime-boundary-runner-interface.txt` / `.stderr`
- `socket-poll-runtime-boundary-derivation-requisites.txt`
- `socket-poll-runtime-boundary-guest-derivation.json` / `.stderr`
- `socket-poll-runtime-boundary-config-build-plan.log`
- `socket-poll-runtime-boundary-preflight.log` (successful live checks, then the
  retained static-whitelist-only failure)
- `socket-poll-runtime-boundary-proposal-check.rb` / `.log` (final static pass)
- `vm-prepare-socket-poll-derivations.proposed.sh` (NOT EXECUTED)
- `socket-poll-runtime-boundary-files.sha256` (separate supplemental manifest;
  original 49-file accepted packet and its hashes stay unchanged)

Task-service member-context limitation is unchanged; status/proposal is reported
to lead through the addressed Team room. No broader service outage is inferred.
