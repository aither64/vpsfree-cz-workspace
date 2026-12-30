# Runtime-boundary preparation and original interactive failure diagnosis

## Current diagnosis — 2026-12-30 20:16Z (accepted cause; no fix released)

**Concrete cause:** the first 140×24 resize activates a pre-existing footer
cursor-position query. `ct top` writes `ESC[6n` and blocks reading stdin until
uppercase `R`. The PTY fixture does not implement that reply. Its lowercase
redraw `r` and cleanup `q` are consumed by that raw read, not `Curses.getch`.
The first unsuccessful assertion is the wide-frame wait at frozen
`tests/suite/osctld/restart.nix:631`; the cleanup error masks that timeout.
This is a newly exercised terminal-protocol assumption exposing an existing
product blocking path, **not an established reconnect or SIGWINCH regression**.
Lead accepted this cause in Team message62; architect independently confirmed it.

### Exact original evidence and supported recovery

The unchanged parent `56fad02a-cbe8-46ae-a8b2-08cd81569c10` failed exit1,
622588ms, at **2026-12-30T15:57:10Z** (authoritative lead result): seven examples
passed, interactive example5 failed63.6s. Original logs were recovered read-only
through `/proc/1031190/root/tmp/cttop.NPkXoFjS/os-test-osctld__restart-b891f158/`.
The process was same UID1000, mount namespace `mnt:[4026531832]`, start ticks
`352045635`, verified stable before/after copying. The observing process stayed
in namespace3737. No namespace entry, service action or guest command was needed.

Diagnostic-only copies are in
`vm-socket-poll-failure-diagnosis.20261230T201620Z/`:

| Artifact | SHA256 |
| --- | --- |
| `origin.json` (exact original paths, source, namespace/PID and all10 hashes) | `82766474362cc6f7d29a55271f969a05d416fe7ecf3a1ea8c6e27bb0ad36f3b4` |
| `test-runner.log` | `3fedec92f0d54c18320993e49a91ffede8c09233055ee477f5e6ccfd9958c8fa` |
| `machine-shell.log` | `6d91c2eed96850a887c897d764be9396b77d5c028552bb6a010f684107a88886` |
| `machine-failure-diagnostics.log` | `67e49742c82f1c4c7bd5b1362faaefabe7691a39b0bf86d4b4e6604f8ef44e6a` |
| `embedded-ct-top-terminal.raw` | `fefa4cb5eeafd7d6cdcffe5f1ddd558beed150e497c92f22f8b78c4a6fa09d61` |
| `embedded-ct-top-terminal.screen` | `f7f5124a12929a1ab06be95b8aa21a98900410d1fbd0195e7b8655da6fed3594` |

Six bounded original regular logs were copied with unchanged identity/metadata;
four exact sections were extracted from the retained failure-diagnostics log.
These are **embedded diagnostic sections**, not newly recovered standalone guest
files. Original host pull directory was empty. No disk/socket copy or guest access.

### First failing phase and causal excerpts

Times here are **UTC** (original shell log uses UTC+01:00):

- 15:51:04 confirmed container frame; graceful stop then retained `?`+retry.
- 15:51:06 pause, disable automatic tank import and start daemon.
- 15:51:10 initialized daemon; 15:51:11 pool list `[]`; pending frame and
  init PID3329 existence check; hold11s (> rate10).
- 15:51:24 send `2:p`, re-enable/import tank; 15:51:27 active tank.
- **15:51:28 recovered confirmed frame** (CT `testct-cd7c-..`) and send
  **`3:wide`**. This is the immediately preceding successful reconnect phase.
- Raw section is36874 bytes,55 clear-delimited segments. Its **only** cursor
  query is the **final four bytes**, offset36870: hex **`1b 5b 36 6e`**.
  The402-byte last screen remains the16:51:28 compact frame through15:51:59;
  no wide `load average` frame is produced.
- 15:51:59 cleanup sends `4:q` after the30s wide-frame wait expires.
  15:52:02 helper raises `ct top did not quit within three seconds`.
  `test-runner.log:23–27` records that secondary error at immutable helper
  `/nix/store/a2mryvmc74fzkzihi4xdynri5h91j6bn-ct-top-terminal.rb:30`.
  The primary timeout text was replaced by the ensure failure; its identity
  is established by the preceding command, frozen wait predicate and elapsed30s,
  not inferred from the63.6s example duration alone.

Frozen source `/nix/store/h2bccmxyhx72dz080inv50l5alkg6jk3-source`:
`osctl/lib/osctl/cli/top/tui/main.rb:9–11` sets the stats threshold18 rows;
`:503` calls stats before refresh`:505`; footer`:837` calls `fill_row`:1185
at column0; `cursor`:1191–1203 flushes the query and loops on raw stdin until
`R`. Helper source`:22–27` resizes/sends keys but never answers a query.
Assigned baseline `f5686f310b1f58af0f0ca6e2d9377489cd35fd25` independently
contains the same footer/query at`:1151–1170`; it predates the feature.

### Scope, remaining assumptions and smallest correction proposal

**No source correction or rerun is released/performed.** Recommended next change:
clear the footer using `Curses.clrtoeol` at its existing column0 **before**
yielding text; remove the now-unused raw cursor helper and retain page/search
positioning. Keep real140×24 coverage: do not shrink height or synthesize DSR
replies. Add24-row render coverage that rejects stdin/raw access and asserts
footer/page/refresh. Preserve the primary exception when cleanup also fails,
but fail cleanup alone when it is the only error.

Remaining lifecycle phases **did not run**: wide-frame success, compact return,
held-down abrupt restart/recovery, final init/top PID equality and offline quit.
Keep their gates. Existing single-overwritten `.input` has no ACK; identical
pre/post-unpause pending predicates can accept an old screen, and compact is not
explicitly observed before kill. Check fresh clear-delimited frames/observable
transitions rather than last input/screen when correcting coverage. Pause must
freeze data, not coverage; retain11s>rate and unpaused retention proof. Preserve
three node loads, confirmed/unconfirmed IDs, same processes, both geometries and
offline quit deadlines. No timeout increases or relaxed predicates are proposed.

HEAD remains `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`; source/index,
original49-file packet, launchers, roots and state artifacts were not modified.
No test/check execution, capture replay, monitor wrapper, service/VM/guest action,
cleanup, history/migration/pin change or staging/readiness claim. Capture9106/0f
and observation092e/1ae execution still lack start/exit proof; that independent
monitor gap is not needed to explain the recovered test failure. No further
infrastructure investigation is proposed. Next dependency: lead's bounded source
correction and verification release, not evidence access recovery.

Prior accepted document/42-file manifest are preserved byte-for-byte in the
new diagnosis directory as `pre-diagnosis-evidence.md` and
`pre-diagnosis-files.sha256` (the archived manifest describes that archived
checkpoint). The active manifest updates this document and adds13 diagnostic
files; all other previously recorded hashes are retained without rerunning
product/runtime checks. Historical statuses below are explicitly superseded.

## Historical accepted preparation handoff — 2026-12-30 15:47Z

**Preparation passed and was accepted in the actual runtime.** Lead reported
operation `e93ba129-52de-46ac-a07f-2687ff445ff3`, runtime-local service ID
`59fc5bdb-2adf-5fb4-b17b-52d054181bfb`, exit **0**, duration **44797 ms**, terminal
**2026-12-30T15:43:22Z**. Accepted script SHA256 remains
`c4fcf6559ed8d89bf0b3c713e4c69771b0e0ba2c2dfba9894ccdcd5ce305c750`.

Completed receipt directory: `vm-socket-poll-preparation.mMSJRsjH`.
Its recorded context is **2026-12-30T15:42:36Z**, canonical registered cwd,
`mnt:[4026531832]`, exact revision `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6`,
frozen source `/nix/store/h2bccmxyhx72dz080inv50l5alkg6jk3-source`, Nix2.35.6.
The actual receipt records both exact `.drv` roots and all10 cached-input roots.
Lead accepted full preflight equality and the unchanged16-item dry-run. This
supersedes the earlier missing-boundary-input gap for that preparation result;
it does not prove parent/helper/boot/test success. The remover/collection remains
unproved. No further collector/namespace investigation or repeated checks ran.

**Parent registered once by lead:** operation
`56fad02a-cbe8-46ae-a8b2-08cd81569c10`, runtime-local service ID
`e389b6c3-b230-5705-ad4b-c861c2eebc42`, unchanged accepted launcher
`db3b6de6925aae17e51030286b57c4a7a0f105daf5de2480c2658bfac40a2917`.
Lead subsequently supplied attempt `vm-osctld-restart.0t7EO5w8` and state
`/tmp/cttop.NPkXoFjS`. In message244 lead reported the required realization/interface
gates **PASS before the whole parent once**, with actual config SHA256
`31dd47da7295bcefede77958e0bad30521f7f291c34390f673f21e68b91a10c8` and helper SHA256
`d03b672c1d7300e7a88c6d250c0545535151d300abb751990104fe400795f0af`.
This is authoritative lead-supplied evidence, not implementer observation.
**No boot/terminal result is claimed here.** Lead is the sole observer;
implementer did not poll, read the live parent/state or run a second operation.

**Capture ACCEPTED by lead, parked, NOT EXECUTED:**
`vm-retain-socket-poll-terminal.rb`, SHA256
`2ed0a230fb4707a7cd0efb56bf920901f69e9c71304d1b3bf0e6ad7bfeae1b3c`.
Only the three authorized attempt/state/service template literals changed.
SERVICE maps the runtime-local service ID to the proven unit naming form
`workspace-session-e389b6c3-b230-5705-ad4b-c861c2eebc42.service`, not the operation ID.
Ruby syntax passed. Complete reversible deltas are +3/-3 against the accepted
template and +5/-5 against the proven readiness predecessor (also wrapper/config
identities); all other bytes and accounting/quiescence/lock/config/copy guards,
allowlists, bounds and host-only limitations are identical. Full maps/diffs/check
receipts are `socket-poll-terminal-identity-map.json`,
`socket-poll-terminal-template.delta.patch`,
`socket-poll-terminal-readiness.delta.patch`, and
`socket-poll-terminal-map-check.rb` / `.log`.

Next dependency: authoritative parent terminal from lead, then lead-only capture
registration (capture was accepted in message244). **Do not run capture before terminal.** No source/index/
launcher changes, duplicate runner/status checks, guest action, retry or cleanup
are authorized or performed by implementer. All roots/state/receipts are retained.
Existing VM coverage gaps and staging-refresh/current-target-readiness limits
remain unchanged; preparation success is not a new suite or product claim.

Structured completed-preparation/context/root/hash evidence and exact parent/
capture identities are in `socket-poll-runtime-boundary-preparation-receipt.json`.
The active `socket-poll-runtime-boundary-files.sha256` includes the updated packet,
completed preparation regular files and mapped capture artifacts. No source or
actual runtime check was rerun for this evidence update.

## Historical diagnosis/proposal — before accepted runtime preparation

The historical text below records the earlier unexecuted proposal checkpoint,
not current execution state or approval. Its exact original bytes are preserved
as `socket-poll-runtime-boundary-proposal-evidence.md`, SHA256
`0e468d1f9fadd3809058d53fdb9dccc35c1625a04ebbab863cda3d16ba9edde0`.
The old21-file manifest is retained verbatim as
`socket-poll-runtime-boundary-proposal-files.sha256` (its document entry corresponds
to that archived document). Original49-file feature packet is untouched.

### Scope and first failure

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

### Confirmed cause versus unproved removal mechanism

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

### Exact-input regeneration and availability evidence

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

### Smallest correction and preparation-only proposal — NOT EXECUTED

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

### Retained receipts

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
