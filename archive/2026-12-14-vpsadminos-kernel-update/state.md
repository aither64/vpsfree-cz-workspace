---
lifecycle: archived
---

# vpsAdminOS stable kernel 6.12.122

## Verified staging integration

Published `refs/heads/vpsadminos-6.12.122-2` in `vpsfreecz/linux` at
`94fd94e70368d92109f5191be0ca9c37cbf208fd`. A fresh SSH read confirmed
the new version ref and date topic at that commit, and the original
`vpsadminos-6.12.122` ref at `94dbb72c4b3a0c0dff5062e710206b688087d0ad`.
The new source includes the GCC 16 STACKLEAK backport and the existing
NFSv3 lock repair. vpsAdminOS selects the exact archive from its sole
6.12.122 r1 entry and drops the duplicated package patch.

On 2026-12-16 at 02:18 CET, fast-forwarded `vpsfreecz/vpsadminos` staging
from `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` to
`076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`, tree
`aeb985873e0716aaa88c303ac9ec21861ae46166`, using normal hooks. Fresh SSH
confirmed both staging and the refresh topic at that head. The root lock
remains blob `9a03eddb31b00f5f88cd9869513d4bf24e8c6276` and the authoring
pin matches its root Nixpkgs `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978`.
Verified release of the repository claim
`a2b4d065-153d-4092-9656-d909aa254b18` after the remote check.
[Integration receipts](artifacts/integration-076f9fd8/)

Independent review passed. The full refreshed kernel matrix passed; both
signed 6.12.122 ZFS profiles, ABI, STACKLEAK, livepatch discovery and 191
focused guest examples are verified in the [verification record](verification.md).
The ordinary full guest run and execution of unaffected retained livepatch
rows were supplemental; the actual discovery showed zero affected rows and
the staging branch had no required checks. Deployment and older-boot
qualification were outside this source delivery. The earlier published
`3ed15b67` topic is separately recorded as superseded and unmerged, and
its registration is retained. The final refresh topic is fully integrated.

## Staging lock refresh history

Staging advanced while the signed matrix builds were queued. Fresh SSH and
the fetched commit show `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` is the
direct child of the reviewed base `038600925`. Only `flake.lock` changed.
The root system Nixpkgs is now `58ac2f0e900fb9d4929b18f4e4c5864aeabeb978`,
with NAR hash `sha256-cYyke1a3amlesLdu33moyhg7741pkxk5mSHfta6kYyo=`.
The root and container stable pins advanced together, and the unstable
pin also advanced. The prepared fast-forward from the previous base is
superseded. The refreshed candidate is `076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`,
tree `aeb985873e0716aaa88c303ac9ec21861ae46166`. Its two commits preserve
the reviewed docs patch and update the catalog's native pin and exact
checker transition. Quick checks and the independent final review passed.
Product verification needs the fresh signed matrix outputs and guest boots
on the refreshed userspace.

The reviewed vpsAdminOS topic `3ed15b672bd273de48bbf290c18cb7a09f334af7`
pins Linux `94fd94e70368d92109f5191be0ca9c37cbf208fd`, which carries the
GCC 16 backport. The topic removes the redundant package patch and updates
the kernel runbook and skill. Its full ordinary CI run and focused guest,
ABI and hardening checks passed with the previous lock. Keep those results
on the original topic. The new review and signed verification precede
publication of the Linux `-2` ref and the approved staging fast-forward.

Fresh SSH matched the dated OS topic and the new staging base. The dated
Linux topic points to `94fd94e7`, the original version ref points to
`94dbb72c`, and the `-2` ref awaits product verification. The user
confirmed the current staging build is unused and can be superseded in
the same catalog slot.

The refresh worktree is `worktrees/2026-12-14-vpsadminos-kernel-update/vpsadminos-lock-refresh`,
registered on local topic `2026-12-14-vpsadminos-kernel-update-lock-refresh`
at exact base `a3ddc6dd`. The original topic retains its worktree and
remote ref. The new checkout initially stopped at Overcommit's unsigned
configuration check. The configuration matches the reviewed base. The
normal signing and post-checkout hook then passed in the refreshed
`#rspec` environment, with a clean worktree. Implementer0 owns the new
topic and quick checks under the [refresh brief](design.md#staging-lock-refresh-before-publication).
The original temporary staging checkout remains at `038600925` and is
superseded for integration.

| Work | Owner | Status |
| --- | --- | --- |
| Final source and catalog design, compatibility and verification gates | architect0 | Refresh brief and verification delta accepted |
| Linux backport and candidate archive | implementer0 | Accepted and dated ref published; exact archive verified and rooted |
| Kernel runbook, update skill and AGENTS routing | implementer2 | Remediation committed, hook and link checks passed, index released |
| OS catalog, source pin and patch removal | implementer0 | Refreshed `076f9fd8` committed and quick checks passed; original `3ed15b67` retained |
| Product verification | implementer1 | Exact role, guest and livepatch graphs sealed; refreshed runtime checks pending |
| Independent review, signed builds and staging integration | lead and reviewer0 | Refreshed final review passed; signed product verification precedes integration |

Retained reviewer0 (`gpt-6.2-sol`, xhigh, read-only) independently reviewed
the complete high-risk range `a3ddc6dd5..076f9fd8` across general,
architecture and repetition, scope and proportionality, and risk and
compatibility. No findings were reported. The reviewed final tree is
`aeb985873e0716aaa88c303ac9ec21861ae46166`. The review confirmed the exact
catalog transition, preserved lock, unchanged Linux source and archived
old topic, two-commit bound and absence of persisted-state migrations.
The associated [V comparison](artifacts/package-v-076f9fd8/final-evaluation.json)
has SHA-256 `2f7402df169fb811872c3c51191511942c706f354c45967303aea34e85017bdc`.
It found 17 role roots with matching local kernel-level payloads and seven
guest systems with refreshed userspace. Match the new signed bytes to these
receipts before carrying ABI and hardening evidence to the new outputs.

Published the reviewed refresh topic over SSH using the normal hook path.
A fresh SSH read confirmed `076f9fd81b54a5b5c9106c84ac09d8ee8f36d4ae`
on the new topic, `a3ddc6dd5cbebc868c5b5947a42d3067076c3a8c` on staging,
and `3ed15b672bd273de48bbf290c18cb7a09f334af7` on the prior topic. The
portal saved the exact new comparison. Runtime registered these exact
GitHub attempts with `executionOwner: runtime-ci`:

| Work | Run | Observer |
| --- | --- | --- |
| Dedicated kernel matrix | [49678395626/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395626/attempts/1) | `383dc33e-1f77-4fe2-9c83-bc47ee2791eb` |
| Ordinary CI | [49678395609/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395609/attempts/1) | `b995b249-5ccc-4080-8b1e-338a757012f3` |
| Livepatch discovery and qualification | [49678395522/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395522/attempts/1) | `e4d7eaf7-2b98-4c7c-b358-580d4e625a71` |

Matrix detection passed. The new 6.12.122 jobs are `153021026075`
(built-in ZFS) and `153021026082` (external ZFS), both initially queued.
Package V owns the first-push discovery proof and pinned-runner preflight.
Check each exact signed publication and the actual booted guest identities
before publishing Linux `-2` and integrating staging.

The [runner bootstrap](artifacts/package-v-076f9fd8/runner-bootstrap-1/)
passed for the refreshed runner `1kqjr58h…`, rooted under
`gcroots/package-v-076f9fd8-runner1/runner`. Its manifest SHA-256 is
`e8f39d537865f64284e5828f53316b0dc0de9787b2342b5051ee3d8591f61ef7`.
Only the three planned shell and wrapper derivations ran. The host
selector found the four intended fixtures, preserved the seven-case
NFSv3 order and hooks, and registered the separate connected waiter.
Guest fixture prebuild and actual boot results are pending.

At about 01:10 CET the refreshed ordinary build `153020814719` was running
on runner 1. Both dedicated 6.12.122 jobs and the discovery job were still
unassigned.

Released guarded local assembly of the refreshed canonical OS toplevels
while the signed jobs wait. The [bounded plan](artifacts/package-v-076f9fd8/local-early-plan-1/command-contract.json)
adds 15 small OS or metadata assembly steps and no kernel, ZFS or compiler
build. The launcher checks the plan again before realizing anything. The
managed operation `f6028afa-bd42-4482-82b8-1e4de0496378` did not register or
start after the unchanged retry. The exact standalone Luna/low watcher
`01a27c39-3bb6-7d02-ad7c-5c515f883e92`, tool session `44361`, owns the
single approved command. The new clean, detached SSH scratch at
`/tmp/vp076f.98f5V4/os` is bound to the reviewed SHA, tree, lock and NFS
fixture. Local guest proof will require a matching signed-role comparison
before it can qualify the final outputs.

Both exact local canonical toplevels passed guarded realization. Command
session `65660` and watcher session `44361` joined successfully. The pair
matches the reviewed clean OS, locked root Nixpkgs and Linux source in
its system evidence and is registered under
`gcroots/package-v-076f9fd8-early-local1/{toplevel,toplevel-1}`. The
[realization manifest](artifacts/package-v-076f9fd8/local-early-plan-1/realization/receipt.sha256)
has SHA-256 `8207dc47075f5febe8afb3f66b44aa9fcb65a1bd4c63310112a34e55513d18e4`.
One fresh standalone Luna/low watcher
`01a27c3b-345c-7440-a369-adf02a42bd03` owns the focused `all` guest batch,
outer tool session `13074`. Launch uses the rooted runner, exact scratch
checkout and realized local pair. This will give refreshed boot evidence
to compare with the separately required signed publications.

The new detached merge checkout is `/tmp/vp-612122-lock-merge.1gLnGY/vpsadminos`,
clean at `a3ddc6dd5`. Signed Overcommit checkout and pre-push checks passed
under the refreshed `#rspec` shell. No integration claim has been acquired.
Recheck the live staging ref and root pair at the final merge boundary.

Package V sealed the [per-mode read-only signed comparison](artifacts/package-v-076f9fd8/signed-local-reconciliation-1/command-contract.json)
for the actual realized local pair. Its input manifest SHA-256 is
`23bcb80ed302abd37d7c72d7806269ec4e03e0db4137c54d09640b3abc1154fa`.
The comparison binds each exact job and profile to signed cache closure,
literal role links and the realized local reference graph. Offline smoke
checks passed. Once the named jobs publish, compare both separately and
cross-check shared signed path tuples; native acceptance remains separate.

At 01:28:39 CET the refreshed built-in ZFS job `153021026075` succeeded,
including cache copy and the new mode profile. Its exact toplevel cache
entry returned HTTP 200. Package V owns the read-only comparison. The
refreshed external job `153021026082` was still unassigned at 01:31 CET.
The previous topic's matrix `49586315484/1` also completed successfully;
its built-in and external publications are historical evidence for
`3ed15b67` and carry no new OS result.

Refreshed built-in signed comparison passed. The [receipt](artifacts/package-v-076f9fd8/signed-local-reconciliation-1/builtin/receipt.sha256)
has SHA-256 `da61b6955e57af64f712c6815e6a75023240cc5130186a089ba17bdaf436dccc`.
It verified the exact checkout, profile, toplevel and recursive signatures
for 736 paths. The local and published graphs, roles and source identity
match. The two differing plain kernel prerequisite NARs are the exact
previously accepted certificate/packing pairs. There are no unresolved
differences; all 152 built-in ABI role paths are eligible for carry.

Refreshed livepatch discovery `153020813924` passed. The
[artifact receipt](artifacts/package-v-076f9fd8/livepatch-ci-49678395522-1/receipt.sha256)
has SHA-256 `8914df8eba9324a0f3513885d6838af610b3b491a6eb2b7a049717daf9958aaf`.
It verified artifact `16947807382`, a zero-before first push using actual
staging merge base `a3ddc6dd5`, exact `076f9fd8` head and all eight changed
paths. All three retained sets and all 44 workflow rows matched. Affected
sets and rows were zero; the nine producer/target identities match staging.
The refreshed ordinary build and cache job also succeeded; its guest suite
is separate from the active focused native acceptance batch.

Refreshed external ZFS job `153021026082` succeeded at 01:35:26 CET,
including cache copy and the correct external profile. The
[comparison receipt](artifacts/package-v-076f9fd8/signed-local-reconciliation-1/external/receipt.sha256)
has SHA-256 `de64713e9a5b8ed4a3fd88621222a5489e95c595631cc182d08d6a5efc071914`.
It verified signatures for all 732 paths, literal roles, OS and source
identities and reference graphs. The earlier exact plain-kernel/dev pairs
still apply. One new NAR comparison remains on the direct-boot external
initrd `pzarxj77…`, with identical references and length. Package V owns
the isolated byte comparison. The production signed carry and joint
receipt stay open until that difference is explained. The latest staging
rules query returned no applicable rules, and ordinary guest job
`153034467961` has started.

Accepted the single exact external initrd normalization recorded in
[this receipt](artifacts/package-v-076f9fd8/external-initrd-equivalence-1/receipt.sha256),
SHA-256 `a57f55dc5b81652696347e2081fdb90eb86531bc36f90d586c1b04ee8721e007`.
All 584 ordered CPIO entries and their non-size headers agree; 515
non-module entries match byte-for-byte. The 69 changed module members
have the same unsigned ELF as each other and the accepted plain-kernel
members. Both sets of signatures verify against their matching embedded
kernel certificates. Compression and alignment account for the remaining
archive byte differences. The acceptance binds only the exact path and
both hash/size/reference tuples in candidate
`a8250e00b84b98c13da5ca0eab32544b30c22d2d661163096a336a582b723c0b`.
Package V is closing the joint signed receipt without discarding the
original external comparison result. The focused native batch continues.

Both exact signed publications and the joint ABI/hardening comparison
passed. The [joint receipt](artifacts/package-v-076f9fd8/signed-pair-acceptance-1/receipt.sha256)
has SHA-256 `f8c7db998e7dbf4191ec504eed6f17abb4c743c7189abd879bb3aba37647bb43`.
It verified equality of all 721 shared signed NAR tuples and 747 unique
signed paths across the two profiles. The only approved differences from
the tested local bytes are the two plain kernel prerequisite pairs and
the one external initrd pair above. The same 155-path prior ABI and
STACKLEAK role union carries. The active native guest batch remains the
product gate before final ref and staging checks.

Runtime observer `383dc33e-1f77-4fe2-9c83-bc47ee2791eb` reported terminal
success for the complete [refreshed kernel matrix](https://github.com/vpsfreecz/vpsadminos/actions/runs/49678395626/attempts/1)
at exact `076f9fd8`. The separate native watcher later joined with actual
child `31825` exit 0. Both batch lanes and all three runner/evidence status
pairs passed. Package V is sealing the per-guest acceptance before the
release ref and staging push. Fresh SSH still matches the reviewed head
and staging base, and the staging rules response is empty. The running
ordinary guest suite and queued retained qualification are separate from
the required focused and affected verification.

Final focused native acceptance passed. The [acceptance manifest](artifacts/package-v-076f9fd8/all/acceptance-receipt.sha256)
has SHA-256 `560b73b2380fda71ff8ffba476c4398b8f90d9bf57af769e27d4c324a896f780`.
It binds exact clean `076f9fd8`, K `94fd94e7`, root Nixpkgs `58ac2f0e`,
the actual local toplevels and the accepted signed pair. All 191 examples
passed across seven original NFSv3 cancellation cases, independent
connected waiter control, 165 CPU-view cases, 16 autoload cases and
both ZFS boot/data cases. Eight direct boots matched actual source and
fixture payload identities; the auxiliary cgroup guest used 6.18.49.
The focused and affected product gates are complete. The last SSH check
still showed `a3ddc6dd5` on staging and the exact reviewed feature ref,
and the inherited root lock pair matches. Publishing Linux `-2` precedes
the already approved staging fast-forward.

The merge claim will be acquired after verification. The dated Linux preparation ref
advanced normally to `94fd94e70368d92109f5191be0ca9c37cbf208fd`, tree
`fa2dab181a30c149c8f7a5961edaa55241e54a23`. Fresh SSH confirmed equality,
the original `vpsadminos-6.12.122` still at `94dbb72c`, and the `-2` ref
absent. The exact canonical archive is 247,018,581 bytes with flat SRI
`sha256-u1n5xcc6x5IHmK2mqRtAPSVRdgVVSeX9NSUJExBm+r0=`, rooted as
`gcroots/linux-source/linux-94fd94e70368d92109f5191be0ca9c37cbf208fd.tar.gz`.
Its file contents and modes match all 86,747 Git paths. The old and new
archives, after their respective package patch lists, produce the same
effective manifest. The final Linux version ref follows product verification.
The [verification record](verification.md) owns the publication and product
receipts. Asked for explicit authority to fast-forward vpsAdminOS staging after
the new Linux revision and rebuilt kernel are verified. The user answered
“Yes, merge the verified replacement into staging”. It covers
`git@github.com:vpsfreecz/vpsadminos.git` and `refs/heads/staging`, conditional
on the replacement's verification. No approval or deployment is pending.

Architect0's bounded activation checks found no 6.12.122 version or
current-candidate OS build ID in the monitored nodes and no matching pin in
the current configuration defaults. Those checks cannot establish whether
the build is staged for boot, used elsewhere or retained as a rollback target.
Asked the user about the current 26.11 build at `038600925`. They answered
“No, it is unused and can be replaced in place.” This authorizes superseding
the current catalog slot. Prior published source, OS commits and signed
evidence remain historical records. The backport's effective source proof
matches all 86,747 paths and modes. The final Linux commit has only the
upstream-equivalent GCC header change. Commit style validation passed with
the two old checker categories that also flag the exact upstream C++ syntax
excluded. The OS documentation commit `da2d8055fd8520575a2e9d7a2ce19948cd24b33c`,
tree `e3dd48ac57c22353f83e06f7a6b5a69b3416f744`, updates the runbook and
kernel-update skill, with hooks, docs build and link validation passed.

The final local OS range is
`038600925b8137e9d94cc870d6f173da6deabc05..08a124559f26e27a22cf866db7f16e82f297bb9e`
(head tree `4edcd1d19dfac44dc01e52ace096fc35e6eda5b3`). It has two
commits. The second repins the same sole r1 to K, deletes the private patch
and owner, and replaces the spent immutable-catalog exception with the exact
forward transition. Normal hooks, catalog and patch inventory, 12 checker
and 35 retention tests, both exact mode evaluations and ZFS parity were
accepted. The actual fetchurl resolved with builders disabled. The locked
system Nixpkgs tree rehashed to the expected SRI. An independent no-hash
prefetch hit its short transport bound. The private patch is absent from both
effective build inputs. [Linux and OS implementation evidence](linux-replay.md)

Reviewer0 found no Blocking or Important issues after independent review of
both complete committed ranges. The reviewer independently reconstructed
equal effective archives and checked protections of surviving and shared
build paths. One advisory remains. Repository `AGENTS.md` still names the
first Linux version branch for all deliveries, while the corrected runbook
distinguishes publication of a later revision. Implementer2 will align the
routing text and replay the unchanged catalog commit before publication.
Package V sealed the `08a124559` comparison. The final docs commit is
`8e348bccb4434db18d7b4f0dd063c754d0f63e59`. The catalog commit was replayed
without changing its patch, author or message. The clean candidate is now
`3ed15b672bd273de48bbf290c18cb7a09f334af7`, tree
`444098f9ee088ade1be4d477ddbd8a4e6f1d9c1a`. Its only tree change from
the reviewed candidate is the `AGENTS.md` routing hunk. The signed-config
hooks and committed checker passed again. The old candidate is retained
under the local backup ref. Reviewer0 independently closed the advisory
and confirmed the full prior review carries forward.

The OS feature ref advanced normally, and fresh SSH confirmed
`3ed15b672bd273de48bbf290c18cb7a09f334af7` on the dated ref while
`staging` remained at `038600925`. The comparison is saved in the portal.
Runtime observation was registered durably for each exact push attempt 1.

| Run | Work | Observer |
| --- | --- | --- |
| [49586315484](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315484/attempts/1) | Both ZFS kernel modes | `ba589a7c-820e-4d7f-ba36-d4a875dc09ef` |
| [49586315929](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315929/attempts/1) | Ordinary build and guest suite | `65ef2e99-02ac-4905-be93-9651607a7630` |
| [49586315700](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315700/attempts/1) | Livepatch discovery and qualification | `3589017f-8399-417a-84d0-ed48b905f0c2` |

Prefer the exact signed CI outputs for ABI and guest proof. Package V owns
the post-push readiness and final payload receipts. The final Linux ref and
staging merge remain pending.

Package V sealed the final inputs at `artifacts/package-v-3ed15b67/`, with
fresh detached scratch `/tmp/vp3ed.ZtYCna/os`. The built-in matrix output is
`d952b87zhkxria2343y5kxra3wwb409j…` and the external output is
`zdvl5qw1z6880qnlphw9hip20jbv2ka0…`. All seven guest identities are bound.
Immediately after publication matrix jobs `152691478911` (built-in) and
`152691479097` (external), ordinary build `152691162873` and discovery
`152691144987` were queued. The exact K archive is rooted locally, with no
cache entry observed at that sample. No local build has been released while
we assess CI progress. The local discovery comparator includes the private
file deletions and still matches all nine retained targets, with zero
specifically affected rows.

The previous exact OS construction at `038600925` finished its broad
ordinary [CI attempt](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991033/attempts/1)
successfully. It is a baseline receipt. The new ownership correction's
ordinary build has entered its toplevel build step.

The actual livepatch discovery artifact `16906327589` matches the exact
push range and changed paths. The selected 44 rows across three retained
sets keep all nine producer/target identities, with zero specifically
affected rows and no 6.12.122 set. Accepted the discovery receipt in the
[verification record](verification.md); retained-run execution is separate.

At 18:11 CET both dedicated targets were still waiting for runners. Exact
ordinary CI had been building its closure since 17:40. Package V found
no ready signed outputs and a cold external-only plan with 29 builds.
The prior cold local external build took 74 minutes, and ordinary CI may
publish the shared built-in inputs shortly. The distinct ordinary toplevel
does not fill the built-in matrix gate. Hold duplicate local compilation
and re-evaluate on CI failure, signed availability, or material queue change.

At 19:14 CET the matrix wait reached two hours, with both jobs still
unassigned. Ordinary CI remained in its closure build. Package V is
holding a conditional early ordinary-signed built-in guest lane until the
exact ordinary publication and signed payloads can be verified.

At 19:17 CET both matrix jobs were still unassigned and no matching local
build existed. Released one external-only build, one 12-core slot, from
`/tmp/vp3ed.ZtYCna/os` using the sealed launcher in
`artifacts/package-v-3ed15b67/local-external-early-1/`. The managed request
`8dcd4edc-b50c-4010-a6ab-ef0e51620b84` was unconfirmed twice, with no
registration, active lock or process. The fallback runs in standalone
GPT-6 Luna/low thread `01a27aed-e9ff-7940-a7de-34fcbd1add6d`, outer
command session `32639`. The built-in mode remains with ordinary CI and
the dedicated job. Both dedicated signed publications and payload
reconciliation are still required.

Ordinary CI published the expected exact built-in system output at
19:42:53 CET. All 746 signed remote paths and actual role links match the
evaluated ordinary closure. This is separate from the dedicated built-in
matrix toplevel. Two plain-kernel input paths are shared with the active
external local build, so early transfer is held pending those locks and
local-versus-signed metadata comparison. The [ordinary proof](artifacts/package-v-3ed15b67/ordinary-remote-49586315929-1/)
is read-only. No early guest has launched.

The external-only watcher joined successfully. Launcher timestamps show
19:19:20 to 20:37:17 CET (77m57s), one exact build. The complete
`zdvl5qw1z6880qnlphw9hip20jbv2ka0…` output is rooted locally.
The [local external receipt](artifacts/package-v-3ed15b67/local-external-early-1/build/)
SHA-256 is `978630f98ee9390929f30e66b6bf7c93f4e6ef9609f9845b77c671d7270cc050`.
The dedicated matrix rows and current ordinary guest job were still queued
at 20:37 CET. Package V is comparing the shared local and ordinary-signed
inputs before releasing early built-in test acquisition.

The local/ordinary comparison covered 720 shared paths. Only the plain
kernel and dev NARs differ, with the same references. The targeted
[payload comparison](artifacts/package-v-3ed15b67/ordinary-external-overlap-proof-1/)
accounted for both differences through per-build certificates, signatures
and derived packing. Configs, symbol versions, normalized boot ELF and
4,899 unsigned modules match. Accepted pair manifest SHA-256
`494fbd0e1b44e7a3ee14a9643d440bdaac23674cb0fc2a79aba1cb9e8acc0ec5`.

The ordinary-signed acquisition succeeded and registered its root at
20:44:11 CET.
[Receipt](artifacts/package-v-3ed15b67/ordinary-builtin-overlap-1/acquisition/receipt.sha256)
SHA-256 `7b20ad40275a7ca2c9052dc21704b4e9c4002e78f02bc2cf31da660299508711`.
The outer batch `26806` initially checked its relative manifest from the
wrong directory and exited before any VM launcher. The manifest verified
from its owning directory. No second transfer was made.

Released one fresh two-lane guest batch against the rooted ordinary-signed
built-in and exact locally built external payloads. Runtime request
`b28bfb76-c50c-4224-9f4b-29ba411adf78` was unconfirmed twice, with no
registered or attempted command. Standalone GPT-6 Luna/low
`01a27b3d-ea50-79f1-b654-76ece861a022` (outer session `52777`) owns
NFSv3 cancellation and connected control in one lane, and affinity,
autoload and both ZFS boot/data modes in the other. The lanes have distinct
test state and boot proofs. Package V owns preliminary realized ABI and
hardening on those payloads. Final signed matrix receipts and comparison
remain pending.

The NFS lane of that combined invocation stopped at its relative input
manifest check before creating a guest or runner state. The independent
related lane passed its acquisition guard and entered guest preparation.
Both NFS manifests verified from the evidence directory. Started the
unchanged NFS launcher once from that directory, command session `86500`,
with log `ordinary-builtin-overlap-1/native-nfs-resume.log`. The lead
monitors this command directly while the one native watcher continues the
related lane. No existing guest test was restarted.

The [realized ABI/hardening receipt](artifacts/package-v-3ed15b67/realized-mixed-abi-1/)
passed for the ordinary-signed built-in and local external payloads.
Both clean system receipts carry the exact new Linux and OS revisions.
All nine settings match the shipped configs and both exact
`vmlinux` files contain the expected STACKLEAK calls. The built-in
ZFS provider, external ZFS/SPL and module release/vermagic all match.
The external CRC comparison found zero mismatches or unknowns across
327 kernel and 98 SPL imports for ZFS, plus 188 kernel imports for SPL.
The proof remains attributed to these payloads until the dedicated
signatures and comparisons close.

The corrected NFS launcher joined at 21:04 CET with exit 0 and
`nfsV3=0`, `secondary=0`. All seven original cancellation examples
passed, including remote lock cancellation and reacquisition in 46.23
seconds. The separate connected waiter acquired in 30.91 seconds and
passed its exclusion/release/reacquisition test. The original related lane
joined at 21:35 CET. CPU view passed 165/165, including stable amd64 and
386 affinity. Module autoload passed 16/16, and both ZFS boot and data
cases passed. The related runner and evidence checks exited 0. Package V
independently accepted all eight direct-boot identities, exact test results
and source manifests. The [native acceptance receipt](artifacts/package-v-3ed15b67/native-acceptance-1/)
has SHA-256 `4a68eee29cdbffc8e462c6833f11ee5f043b39e0a1bd156e2cd17561c3a854c9`.

The shared runner queue remains the publication dependency. At the
21:10 CET check both matrix jobs and the ordinary guest job were still
unassigned. GitHub later showed runner 1 executing
[vpsAdmin master integration](https://github.com/vpsfreecz/vpsadmin/actions/runs/49613116327/job/152789461556)
and runner 3 executing
[vpsAdmin theme integration](https://github.com/vpsfreecz/vpsadmin/actions/runs/49609497412/job/152776499687).
Runner 2's host and service were up, but a job assignment was not visible.
The organization's runner inventory is outside this session's token scope.

The user reaffirmed “merge when verified” after the runner status update.
The [old staging CI diagnosis](artifacts/package-v-3ed15b67/staging-baseline-ci-49574575840-1/)
confirmed that the same OS SHA previously passed the full suite. Its later
NFSv3 run timed out at the old fixture's local release FIFO before
reacquisition. Exact current focused coverage passed that release and
reacquisition case, and the connected control passed. The old bridge failure
stopped at Arch guest readiness; tracing ran on the separate pinned 6.18.49.
Those are historical failures, with no change to the current exact gates.

At 21:39 CET, the two exact 6.12.122 matrix jobs were still queued.
The focused guest tests and realized ABI and hardening checks have passed
on the ordinary signed built-in and the locally built external payloads.
Both dedicated matrix publications and signed-payload reconciliation remain
open. The detached merge checkout at
`/tmp/vp-612122-source-merge.18bE2G/vpsadminos` is clean at the reviewed
staging base, with the normal pre-push hook verified in the `#rspec`
shell. Fresh SSH matched staging and the dated feature to the reviewed
base and head. The staging rules query was empty. No repository claim
is held. After signed verification, publish the later Linux version ref
and fast-forward vpsAdminOS staging as approved.

At 21:44 CET both exact rows were still unassigned and their signed cache
entries were absent. Package V then sealed the [per-mode signed comparison](artifacts/package-v-3ed15b67/signed-mixed-reconciliation-1/command-contract.json)
against the actual ordinary-signed built-in and local external evidence.
Its prepared inputs manifest has SHA-256
`b7210eb7434f7930efbca9385ef48fe4f73e721fb624678eddeb7e36c02315f2`.
The offline smoke tests passed. Each row can be checked immediately after
publication, even if other rows in the matrix are still running.
At 21:59 CET both rows were still unassigned and both exact cache entries
still returned HTTP 404. The latest SSH check found the original Linux
version ref and dated candidate at their expected commits. The later
version ref remains unpublished pending signed verification.

At 22:04 CET the current ordinary full guest job `152806138088` was
running its tests on runner 2. It started at 21:53 CET. Runner 1 had
completed vpsAdmin master integration successfully and was running the
vpsAdminOS Nixpkgs upgrade suite `152859924214`. Runner 3 was still running
the vpsAdmin theme tests `152776499687`. GitHub still reported both
dedicated 6.12.122 jobs queued without runner assignments.

At 22:33 CET the exact guest job `152806138088` was still running its
test step and both dedicated jobs remained unassigned. Runner 3 had
completed the theme suite and picked up the vpsAdmin pool expansion
integration job `152906700062`. Fresh SSH in this interval still matched
the reviewed staging base and dated feature head.

On 2026-12-16 at 00:17:51 CET, the full ordinary guest job passed at
`3ed15b672bd273de48bbf290c18cb7a09f334af7`. The runtime observer
reported success for exact [run 49586315929, attempt 1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49586315929/attempts/1).
The jobs API confirmed that the build and cache job `152691162873` and
the guest job `152806138088` both succeeded. The guest run and result
evaluation steps passed. The [bounded result receipt](artifacts/package-v-3ed15b67/ordinary-ci-49586315929-1/)
records 107/107 tests and 299 scripts, including NFS 66/66, CPU view
165/165, module autoload 16/16 and both ZFS boot/data cases. Its manifest
SHA-256 is `92cce30e73c0a6155bf72d493efa20d2c911a2e9fa4264e979b0ce4764369321`.
At 00:21 CET the two exact signed matrix rows were still unassigned, so
signed publication and comparison remain the delivery gate.
By 00:28 CET runner 2 had started matrix job `152691479014` for 6.18.49
external ZFS. Both exact 6.12.122 rows remained queued, and neither of
their canonical paths had a signed cache entry.

The original topic's livepatch run `49586315700/1` later failed its result
closure. Capture job `152724213293` was cancelled without runner assignment
or steps, leaving zero executed retained rows and no result artifacts. The
closure job rejected the missing results directory before counting
receipts. The cancellation cause remains unknown. Discovery still proved
zero affected-only rows and equal retained identities on the old base.
The [historical failure receipt](artifacts/package-v-3ed15b67/livepatch-failure-49586315700-1/)
has SHA-256 `b6943dc8ba464803617406ca87a985292851173cb520064ff6c36e58005e7413`.
Verification on the refreshed topic requires its own discovery and
affected-identity comparison.

## Prior 26.11 delivery

The verified 26.11 correction merged into vpsAdminOS `staging`.
Fresh SSH after the normal fast-forward and push confirmed both `staging` and
the dated branch at `038600925b8137e9d94cc870d6f173da6deabc05`. The remote
Linux dated and version refs remain at `94dbb72c4b3a0c0dff5062e710206b688087d0ad`.
The session stays open.

- [x] Use the system's locked Nixpkgs 26.11 input for the sole selectable
  6.12.122 build, keep the NFSv3 fix and STACKLEAK, and update the authoring
  procedure.
- [x] Pass quick checks and independent review of the complete two-commit range.
- [x] Pass both signed ZFS-mode matrix jobs, ZFS/SPL ABI and STACKLEAK checks,
  exact guest boots, autoload, stable affinity, seven NFSv3 cancellation cases
  and the connected waiter control.
- [x] Fast-forward the approved `staging` target with normal hooks, verify its
  exact remote head, and release the repository claim.

Claim `0d6beb6d-39b7-41e6-ac10-8c72782c25d9` was verified released at
2026-12-15 15:20:42 UTC. The [integration receipts](artifacts/integration-038600925/)
record the old and new remote refs, hooks, push and claim status. The
disposable detached merge checkout was removed after release.
[Matrix 49523991068/1](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991068/attempts/1)
passed both exact jobs. The 748-path signed union has the same executable
payloads, configuration and module ABI as the locally tested kernels.
See the [verification record](verification.md) for the accounted per-build
signing, packing and configure metadata differences.

Feature [ordinary CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991033/attempts/1)
passed Build OS and was still running its broader tests at integration.
The [retained livepatch campaign](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523990948/attempts/1)
failed on an older, unchanged 6.12.113 row's diagnostic-log validator.
Discovery found zero affected sets and no 6.12.122 target. The `staging`
push queued [ordinary CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49574575840),
[kernel CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49574575924)
and [livepatch discovery](https://github.com/vpsfreecz/vpsadminos/actions/runs/49574576031)
at the same verified SHA. That correction's integration is complete.

## Nixpkgs correction history

The dated branch was published at reviewed head `038600925b8137e9d94cc870d6f173da6deabc05`.
The local build of its predecessor `18d845fab51c746aa24f446d234ab29aca1e22bd`
failed while compiling the STACKLEAK GCC plugin.
The user approved merging the correction into `staging` after verification.
The user directed that the selected stable kernel use the exact Nixpkgs pin
already used by vpsAdminOS and that the kernel-update procedure select that
pin for future builds. At fresh staging `a8d9592a713ed5a23a6330a79cf4991d75a76a43`,
the root flake lock resolves `nixos-26.11` at
`ff8c1669a92f2e940794464130164ea73ed8c9a6`, tree hash
`sha256-8pBgmprtVWV3hA7J31K7NwHl9W8G9B27mjrBEAHa/yM=`. The current kernel
build 1 retains its earlier `3c1b4aef` pin. The published Linux source and
NFSv3 repair are the source inputs for the new build.

| Correction work | Owner | Status |
| --- | --- | --- |
| Selection, process, compatibility and test design | architect0 | Accepted |
| Verification preparation | implementer1 | Failed-build receipts sealed; exact `038600925` bindings and scripts verified; post-publication readiness pending |
| Sole 6.12.122 catalog entry, native build recipe and checker | implementer0 | Reconstructed and committed at `038600925`; GCC 16.2 plugin and final quick checks passed |
| Kernel-update procedure and repository skill | implementer2 | Accepted at `f81916cf`; examples, skill validator, MkDocs and hooks passed |
| Full review, builds, guest verification and integration | lead and reviewer0 | Final independent review found no issues on `a8d9592a..038600925`; exact CI observing |

The user directed that only the 26.11-backed build remain and confirmed that
the original 6.12.122 build was never deployed. This supersedes the earlier
coexistence plan. The kernel workflow enumerates every version/revision pair
in `lib.kernelBuilds` and builds both ZFS modes, so the corrected catalog should
produce two 6.12.122 jobs. Integration history, binaries published by prior
revisions, and other catalog versions are outside this retirement.

The accepted design keeps the single build-1 slot, with recipe v2 and the
locked 26.11 pin. The catalog validator will permit only this exact forward
6.12.122 replacement under the user's no-deployment premise. The general
immutability check, selector, workflow matrix, and aliases retain their rules.

Final review range is vpsAdminOS
`a8d9592a713ed5a23a6330a79cf4991d75a76a43..f81916cf03a5316962d0d1f32b15446610378f4d`
with final tree `0e628d8dd2a681410d8e83680c155eaea596deff`. The two commits are
the sole catalog replacement with v2, checker tests and nested recipe path filter,
and the separate runbook plus skill correction. No persisted-state migration or
repeated pin stream is present. Both C1 mode evaluations used the locked native
Nixpkgs tree and GCC 16.2.0, with retained ZFS userspace and Linux inputs. The
final documentation commit changes OS revision-bearing toplevel paths. It does
not alter the C1 kernel/ZFS build graph; the verification owner will bind the
required new receipts to the final head before product checks.

Reviewer0 (read-only, GPT-6.2 Sol/xhigh) covered all four high-risk lanes on
the complete correction range. No Blocking or Important findings. The sole
Advisory identified wording that could lead maintainers to duplicate an existing
compatible immutable recipe. Implementer2 owns the narrow clarification. The
review independently confirmed the exact forward catalog exception, continued
protection of other builds and recipe inputs, native toolchain scope, unmodified
Linux and ZFS pins, and the original evidence's old-build provenance. The lead
requested staging integration approval for the materially changed, verified build.

Implementer2 amended only the unpublished documentation commit to
`18d845fab51c746aa24f446d234ab29aca1e22bd`, tree
`35eb3210542a1adc4d342030c9494f73d43aff6e`. The lead checked the one-hunk
advisory clarification and accepted it. The pre-publication complete range
passed whitespace and normal hooks. The lead pushed the revised branch over SSH,
confirmed exact remote head equality, and saved the portal comparison from
`a8d9592a713ed5a23a6330a79cf4991d75a76a43` to the final candidate.

In this session's approval prompt after review, the user replied “Yes, merge
the verified 26.11 correction” to fast-forwarding vpsAdminOS `staging` after
verification of the sole 6.12.122 build. The approval covers
`git@github.com:vpsfreecz/vpsadminos.git` and `refs/heads/staging` and is
conditional on the new build and runtime evidence. No merge claim is held.

The runtime owns these exact push-attempt observers on the final candidate:

| Run, attempt 1 | Work | Observer |
| --- | --- | --- |
| [49516687763](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687763) | Kernel matrix has just two 6.12.122 jobs, `152445419763` built-in and `152445419781` external. Both initially queued. | `933d813e-2b02-40c4-8a57-4724715a1d8b` |
| [49516687623](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687623) | Ordinary build and guest suite | `95cc9183-9899-4c7f-bd0b-ae2ba268a8c7` |
| [49516687543](https://github.com/vpsfreecz/vpsadminos/actions/runs/49516687543) | Dedicated livepatch discovery and qualification | `931528c0-59ef-4efb-831d-aadc0ed82d63` |

Implementer1 is rebinding the verification inputs to the published SHA and
the distinct 26.11 build artifacts. Wait for the active exact matrix before
launching a local fallback unless its jobs are blocked or suitably diagnosed.

Final evaluation bound the built-in output `fxg7qpz2…-vpsadminos-system-vpsadminos-26.11.git.18d845f`
and external output `vsjxk56b…-vpsadminos-system-vpsadminos-26.11.git.18d845f`
to distinct kernel packages `pf3y4lz1…` and `n4asgxrn…`, with the exact native
Nixpkgs tree `plv709pf…` and GCC 16.2.0. All seven guest payloads were rebound to
the final OS revision. Both exact target outputs and stable kernel images are
absent from the public cache at the first check. The signed, unchanged Linux
source archive is available. The fresh job query shows both selected matrix
rows, ordinary OS build and livepatch discovery waiting for runners.

Package V sealed the signed transfer, ABI receipt and focused guest launch
contracts in the [verification record](verification.md). The local comparison
matched all nine retained livepatch producers, their output and target identities,
and the three dedicated sets' 44 rows to staging. No set targets 6.12.122. The
actual discovery plan remains a separate CI result. The launch state and final
signed output roots are absent; no local kernel build or VM check has started.

A local fallback preflight ran `nix build --dry-run` against both exact target
outputs from the detached `18d845fa` checkout. It found 55 derivations and 31
small substitutions (12.2 MiB download). Both corrected outputs and their native
kernel and ZFS builds miss the local and public stores. The unchanged Linux
archive, GCC 16.2.0 and binutils 2.46 are available locally. At 11:28 CET both
corrected kernel jobs, ordinary build and discovery still lacked a runner. Older
kernel rows remained queued after about 110 minutes. Package V is preparing a
bounded local build to unblock guest tests while CI supplies signed publication.
Local and signed output evidence will record their provenance separately.

At 11:32:20 CET one local two-mode fallback started from
`/tmp/vp18d.AG2bqV/os`. Managed watcher request
`6ec98249-13e7-4ab9-80de-cbe9c2a663f8` was unconfirmed on an identical retry;
the durable operation, active lock and attempt outputs were absent before
fallback. The standalone watcher verified GPT-6 Luna/low and full access with
approval mode `never` at native session `01a27942-6cb4-7862-9808-e0570c901818`,
outer command session `19367`. Script `build-local-pair.sh` with SHA-256
`a3896d36ab83128558d1e15ced0026622242cd39aeb046326c98d3295b3b4fd7`
started Nix PID `1081379`, two 12-core slots, in a single request. Logs and
result metadata are under `artifacts/package-v-f81916cf/local-build-1/`;
local roots are separate from CI pointers at `gcroots/package-v-18d845fa-local1/`.
The native watcher joined after the command terminated. No additional build
or merge claim is active.

The standalone local invocation exited 1 after about 330 seconds and its
watcher joined. The selected GCC 16.2 plugin headers no longer supply
`CONST_CAST_TREE` and `CONST_CAST`, which the Linux 6.12.122 STACKLEAK plugin
uses through `scripts/gcc-plugins/gcc-common.h`. See `local-build-1/build.log`
in the Package V evidence directory, first error at line 40734. Both complete
closures remain unavailable from this attempt. The [terminal receipt](verification.md)
records a compiler failure in the plain prerequisite and no independent
failure of the built-in closure. No retry or native guest run was launched.

Implementer0 identified [upstream commit 905c559e](https://github.com/torvalds/linux/commit/905c559e51497b8bfdbb68df8be56d2f70f0de8e)
in the failing GCC plugin header. The [revised design](design.md#gcc-16-plugin-repair--revised-c1-release-boundary)
scopes it to the sole 6.12.122 package while retaining the selected compiler,
STACKLEAK, the Linux archive and NFSv3 repair.

The reconstructed candidate is `038600925b8137e9d94cc870d6f173da6deabc05`,
tree `9f3dd5212948f1289b95c4dd9694f12f1983c59e`, with corrected construction
`9fb8364278fada588914f452648a7bbbb3af2900` on staging and the byte-identical
documentation change replayed. The old feature head is backed up as
`refs/dev-session/2026-12-14-vpsadminos-kernel-update/vpsadminos/pre-gcc16-plugin-repair`.
The fixed archive patch applies with zero fuzz. GCC 16.2 compiled and loaded
STACKLEAK at the configured 100-byte threshold, and the 320-byte frame
contains a tracking call with stack initialization retained. Both staged and
committed entry checks, 12 checker cases and 35 offline retention cases passed.
Both-mode evaluation proved the patch reaches the plain, config and final
derivations, and the ZFS parity sentinel passed. The [quick-check receipts](artifacts/package-c1-gcc16-plugin/)
preserve the plugin command, assembly, patch, exact evaluation and range-diff.
Reviewer0 (read-only, GPT-6.2 Sol/xhigh) independently reviewed the full correction
across all four high-risk lanes with no findings. The review matched the
context-adapted upstream header patch to the smoke-test header blob and traced
the exact committed bytes through both build graphs. This compile-only change
preserves the approved repository, target, sole-build scope, pinned compiler,
source and NFSv3 behavior. The user's staging approval remains conditional on
product verification.

The dated OS ref advanced from `18d845fa` under an exact lease through normal
hooks. Fresh SSH returned `038600925b8137e9d94cc870d6f173da6deabc05`. Saved
the comparison against `a8d9592a713ed5a23a6330a79cf4991d75a76a43`. The two
workflows with build work and the livepatch qualification run are registered
with the runtime as direct CI observers for the exact published SHA, attempt 1.

| Run | Work | Observer |
| --- | --- | --- |
| [49523991068](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991068/attempts/1) | Both ZFS kernel modes | `0456ba2b-6d3e-454a-aedc-e35047c368a8` |
| [49523991033](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523991033/attempts/1) | Ordinary build and guest suite | `406856e4-1cb7-49b2-90cf-0ef6cdec2e8e` |
| [49523990948](https://github.com/vpsfreecz/vpsadminos/actions/runs/49523990948/attempts/1) | Livepatch discovery and qualification | `bd335911-3e4e-4e16-8435-992774c63ab0` |

Old livepatch run `49516687543` reported cancellation after this development
branch push. Its result remains with `18d845fa`. The [verification record](verification.md)
binds both new closure paths, all seven guest configurations and the proof
scripts to the published SHA. Package V is checking exact runner assignments,
cache availability and local fallback readiness. The fresh builds, signed
cache and ABI, injected STACKLEAK calls in both kernels, and focused guests
remain pending. No staging claim or merge.

The old ordinary CI attempt `49516687623/1` also failed at the same
GCC 16 plugin header, confirmed in job `152445072170`; its guest job was
skipped. This corroborates the local failure of `18d845fa`.

The exact matrix jobs `152470925169` (built-in) and `152470925203`
(external) were still queued without runners at local release, as was ordinary
Build OS `152470641036`. Both toplevel cache queries returned 404. The fresh
detached clone is `/tmp/vp0386.zWZyTt/os`. Its both-mode dry run planned
54 derivations and 16 small substitutions. One local fallback is running with
two 12-core slots. Runtime request `8e2c32d3-e2f9-42fc-893d-2137fc5e1ba2`
returned unconfirmed on the unchanged retry, with no durable operation,
active lock, launch state or process. The standalone watcher verified
GPT-6 Luna/low and full access at thread `01a2795f-cb76-7db1-9431-b8b5796e2d6d`,
outer command session `3670`; it owns the single build command (session
`48221` inside the watcher). The exact launcher SHA-256 is
`12e5bfca2560c10fbf604e0bc799e3c3ebad09188c140d91e1bd8d684c7112d6`.
The build writes `artifacts/package-v-03860092/local-build-1/` and roots
under `gcroots/package-v-03860092-local1/`. The GitHub observers still own
remote CI monitoring and publication evidence.

Livepatch discovery job `152470651361` passed. Artifact `16875609875`
proves the exact push range `18d845fa..038600925`. The filtered plan
has zero affected sets or rows and no 6.12.122 batch. The three dedicated
sets, all 44 retained workflow rows and nine producer/target identities
match the staging comparator. Accepted the discovery receipt in the
[verification record](verification.md). The unchanged retained campaign
remains separate from the correction.

At 14:04 CET the local request passed its two-hour planning estimate. The
watcher had reported progress into the second kernel and the owned launcher
was still active, with compiler workers running and 203 GiB free in the store.
Continue the existing request without retry or interruption. The exact matrix
rows were still queued. Ordinary CI reached its disk-image reuse check on
`gh-runner2.int.vpsadminos.org`.

The local watcher joined the single command with exit 0. The launcher
ran from 12:04:33 to 14:26:35 CET. Both expected toplevel paths
`xs9ybz18k4v9h7n2qdhd9r04w0047jsn…` and
`cj5swc9ji0h9976ycixksydn2r4sfqxa…` were built and rooted exactly.
The [local build receipts](artifacts/package-v-03860092/local-build-1/)
record both roots, closure metadata and the complete log. Package V owns
local hardening and ABI collection before guest execution. Ordinary CI has
entered its toplevel build. Both current matrix rows remained queued at
14:27 CET. The old matrix failed at the same GCC plugin header in its
built-in job `152445419763` and cancelled its external job.

Local realized-closure proof passed at 14:32:42 CET. The valid union
contains 748 paths. Both generated and shipped configs match the required
hardening settings, and direct `stackleak_track_stack` call sites are in both
exact `vmlinux` files. External ZFS/SPL provider and vermagic match.
ZFS (327 kernel imports plus 98 SPL imports) and SPL (188 kernel imports)
have zero CRC mismatches or unknowns. The verification record preserves
the initial recipe-link check failure and full disassembly timeout alongside
the successful exact-link and bounded call-site evidence. Built-in matrix
job `152470925169` has started.

Ran the released focused guest batch `bash run-focused.sh /tmp/vp0386.zWZyTt all`
under standalone GPT-6 Luna/low and full access, thread
`01a279e8-4d0a-7a02-8531-5c2a2706b905`, outer command session `26019`.
Managed request `dc028339-b6db-4c79-9db6-8a8b964045cc` returned unconfirmed
twice, with no durable registration, active operation lock, or guest launch
before fallback. The watcher owns the one batch. Signed delivery and local
guest acceptance remain open.

The guest watcher joined at exit 1. `all/batch.exit` records `nfsV3=1`
and `secondary=0`. The connected control, CPU view (165 examples), module
autoload (16 examples) and both ZFS boot/data examples passed with zero
runner and evidence exits. The separate seven-case NFSv3 run failed before
its examples with a `NoMethodError` at `nfs-v3-seven.rb:30`. The host-only
evidence overlay called `fetch` on a runner test configuration object that
does not implement it. The watcher's interim message incorrectly credited
both NFS phases. The full ordinary CI guest job is active. Package V owns
the terminal receipt and preparation of a fresh seven-case-only retry that
uses the original cases and hooks. No kernel behavior result is inferred
from the overlay failure. Both required signed builds remain active.

Independent guest review accepted all seven successful direct boot receipts
and confirmed the connected waiter acquired in 27.64 seconds with exclusion
and reacquisition. The NFS-only retry uses the real pinned Ruby configuration
accessor, original fixture, same seven examples and fresh detached scratch
`/tmp/vp0386nfs.QsQz3I/os`. It runs once as
`bash run-nfs-v3.sh /tmp/vp0386nfs.QsQz3I` from the sealed
`artifacts/package-v-03860092/nfs-v3-retry-1/` directory. Runtime request
`c13eff24-f483-424b-b7ca-33a821922f96` was unconfirmed twice; registration,
lock, process and state checks found no launch. Standalone GPT-6 Luna/low
thread `01a27a26-7c3e-7281-a6a0-45634facae5d`, outer command session
`89153`, owns the one retry.

The exact retained livepatch campaign `49523990948/1` ended failed.
Discovery and all affected-plan comparisons stand. One retained Intel row
`152531631208` (6.12.113.7 vendor-aged transition) failed qualification;
the counts job `152612328065` also failed. Implementer3 owns bounded cause
and relevance diagnosis. Ordinary CI's main OS build passed and the test job
was active. No staging claim or merge.

Accepted the [retained livepatch diagnosis](artifacts/package-v-03860092/livepatch-failure-49523990948/).
The older Intel VM passed its transition example. A slow module-load
diagnostic copied earlier boot warnings into a log line that the existing
post-test validator rejects. That prevented its result receipt and caused
receipt-count closure to fail. The row, selected kernel/initrd, module
identities and checker are unchanged. The producer and target identities
match staging. This remains a failed retained campaign with a missing
receipt and no affected qualification gap for 6.12.122. Staging reports no
required GitHub contexts at this baseline.

The external matrix job `152470925203` succeeded. At 15:46 CET built-in
job `152470925169` was still in its build step. Package V owns staged
signed/profile and local-versus-signed reconciliation. The lead-owned
seven-case retry joined with exit 0 at 15:54 CET. Both runner and evidence
exit receipts are zero. All seven original NFSv3 cases ran in order on the
exact built-in guest, including lock cancellation, release, reacquisition
and remount. The last case passed in 47.42 seconds. Native guest coverage
is complete for the targeted plan.

The external matrix checkout, exact output, signed cache and dated profile
receipt passed. The external executable kernel and in-tree module payloads
match after accounting for per-build signing and derived packing changes.
The ZFS/SPL provider, config and kernel modules tree used for the ABI check
match. The built-in matrix and its signed payload reconciliation remain
pending.

Prepared a fresh detached integration checkout of
`a8d9592a713ed5a23a6330a79cf4991d75a76a43` at
`/tmp/vp-26_11-merge.qO319o/vpsadminos`. Fresh SSH matched that staging base
and the reviewed topic. The checked hook and shell inputs, including
`flake.lock`, match across the correction range. The pinned development
shell, signed Overcommit configuration and pre-push entry check passed.
No merge or repository claim has been made.

## Original update

Remote vpsAdminOS `staging`
and the dated feature branch both point to
`a8d9592a713ed5a23a6330a79cf4991d75a76a43`, which selects Linux 6.12.122 from
published Linux commit `94dbb72c4b3a0c0dff5062e710206b688087d0ad`. The
patch-equivalent refresh passed quick checks and independent review. The earlier
signed kernel builds, ABI checks and focused guest results apply to the preserved
build and runtime inputs. The former broad CI failure came from an obsolete Incus
test expectation corrected in the new baseline. The repository claim was released
after remote verification. The staging push queued new CI runs.

- [x] Identify the exact predecessor and target and release the Linux brief.
- [x] Prepare downstream Linux source and vpsAdminOS catalog and pass applicable quick checks.
- [x] Complete independent review of the original candidate.
- [x] Prepare the NFSv3 compatibility change and re-review the new exact heads.
- [x] Pass product build and focused runtime verification.
- [x] Publish the verified Linux version branch.
- [x] Reconcile the new staging base and broad CI failure, then fast-forward
  vpsAdminOS `staging`.

The remote default is `staging` at
`4150aa5a9d529d190cbd6780fd080666b4f35110` at initial inspection.
Its stable selector is 6.12.121. The downstream
`refs/heads/vpsadminos-6.12.122` was absent at the initial remote check and is
now published at `94dbb72c4b3a0c0dff5062e710206b688087d0ad`.

| Package | Owner | Status | Next dependency |
| --- | --- | --- | --- |
| [Linux replay and dated candidate](linux-replay.md) | implementer0 | Accepted | Candidate SHA and archive bytes established. Independent review and product verification pending. |
| OS catalog and quick checks | implementer0 | Accepted | Exact final two-file update, trusted hooks and both-mode metadata checked. |
| Independent final review | reviewer0 | Accepted | No findings. Both complete histories, exact inputs and staged scope accepted for testing. |
| [Focused verification execution brief](verification.md) | implementer1 | Accepted | Exact matrix/cache identities, local equality, roots, ABI and all required focused native coverage passed. Ordinary broad CI tail remains supplemental and in progress. |

Both projects have registered worktrees under
`worktrees/2026-12-14-vpsadminos-kernel-update/` on the same-named branch.
Linux started at the packaged 6.12.121 source,
`06c6191d104083b0d667f12bc3b7e9df20f2c397`. The OS worktree started at the
initial staging SHA. Its post-checkout hook requested a normal Overcommit
signature after the worktree and registration were created. Implementer0
inspected and signed the current configuration with Overcommit 0.76.0 in the
vpsAdminOS Nix shell. The actual post-checkout, pre-commit
(including KernelEntryCorrectness), and empty-input pre-push hooks passed.

The [Linux replay record](linux-replay.md) accounts for all 50 predecessor
commits. The full changed lines, file modes, order, author metadata and
messages carry forward. The scratch continuation recovered from the partial
clone stall at pick 44. The dated Linux topic was published over SSH, and
its fresh remote SHA matched `36e5266936bce294612791d92b1b0c56ea85a8fe`.
The canonical Nix prefetch recovered from HTTP 429. Its flat SHA-256,
`sha256-e2kzGFV4guG7/1viL+xgmh6dpydgO0MnzAdlYcZQOeM=`, matches an independent hash of the same archive. The archive's Makefile
reports 6.12.122. The temporary
source root is recorded with its path and consumer in the replay record.

The kernel-build fixture's incompatible-`osPkgs.hello` negative case fails
the same way on initial staging and on the candidate under Nix 2.35.6.
The fixture and the module producing the missing `kernelBuild` attribute
are byte-identical across those trees. Keep this baseline failure in review
and require the candidate-specific selection, source and CI input checks.

GitHub has no required staging contexts. Verification still requires both
target build closures, the exact-target guest checks in the brief, and
resolution of relevant failures. The older-boot transition is part of
future rollout qualification.

Progress response `quick-check-status-polling`: The implementer's completion
report supplied the exact committed candidate and quick results. The lead
verified its clean status and one-commit selection diff, then dispatched
independent review.

## Independent review outcome

Retained reviewer0, GPT-6.2 Sol/xhigh, completed all four lanes. Overall
risk is high due to host behavior, tenant boundaries, the module ABI and
ZFS. Linux review covered the old and new exact ranges and all 50 logical
commits. The sole context difference around the BPF declaration preserves
both declarations. The OS result is one atomic, two-file catalog change.
The reviewer found no obsolete history, repeated update streams or
migrations. Existing permanent docs own maintenance, versioning and
rollback guidance. The reviewer independently reproduced the baseline
negative fixture failure at both OS commits and confirmed the selected
derivation metadata. No findings or remediation.

## Feature publication and checks

The reviewed OS head was published through the normal pre-push hook on the
dated vpsAdminOS branch and verified by fresh SSH remote equality. Staging
still matched `4150aa5a9d529d190cbd6780fd080666b4f35110` before the push.

| Exact-head run, attempt 1 | Selected evidence | Runtime observer |
| --- | --- | --- |
| [49362826894](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826894) | The full kernel matrix passed. Jobs 151914596483 (external) and 151914596742 (built-in) both built and published signed closures. | `2a8434c3-389c-487c-899d-08b23aabed34` |
| [49362826700](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826700) | The toplevel build failed to fetch the Linux archive (HTTP 429). The VM job was skipped. | `3cd5130b-e9b1-42ae-b738-83389682fa2f` |
| [49362826952](https://github.com/vpsfreecz/vpsadminos/actions/runs/49362826952) | Livepatch qualification passed. Discovery confirmed zero affected numbered sets for the exact two-file range. | `cf9912d0-c69b-4e31-b57b-b99b80611ee4` |

Livepatch discovery job `151914336925` passed. Artifact `16801885931`
has the exact OS source revision and two-file push range. The selected
and affected qualification plans both report zero sets and empty matrices.

Ordinary CI job `151914336940` failed before kernel compilation while
fetching the exact reviewed Linux archive. The job logged four HTTP 429
responses and the fixed-output dependency failed. Its preceding checks
passed and the downstream VM job was skipped. The fetcher and workflow
match staging, which selects the prior source archive. The pinned
candidate source is rooted locally, and an independent fresh byte hash
matches the catalog. See the [CI diagnosis](verification.md) for the
failed log and exact comparisons. No rerun was initiated.

All three acknowledged runtime-owned CI observation. Durable observer records
bind the exact run, attempt and OS commit. Implementer1 owns job-level evidence
and preparation of the local fallback under the accepted verification brief.
The lead launches any long local commands through the watcher workflow.

## Local target build

The exact matrix rows and ordinary OS build were still queued at the
pre-launch recheck. Both expected toplevel cache queries returned 404 and
no matching local compiler was visible. The exact two-installable dry run
reported 47 builds and three small fetches. The new Linux source warrants
the verification procedure's intentional-kernel-build exception. Use two
12-core slots in one daemon request so both modes share dependency work.

Monitor operation `8f511ea2-c967-4f90-bd7d-84824cd6135a` acknowledged native
GPT-6 Luna/low execution with the selected full-access policy and native
launch receipt. It owns the exact closure invocation at OS
`e45fff3c7085e992a370f3afac89a5315f411485`. The two planned local roots are
under `gcroots/package-v-e45fff3-local1/`; log output is under
`artifacts/package-v-e45fff3-local1/`. The operation uses the same pinned
flake output targets as CI and expects only the two new 6.12.122 kernel
variants, their source/packaging dependencies and their paired ZFS build.

The local closure operation completed with exit 0. Both realized
toplevels match the exact pre-reviewed identities and the two links
under `gcroots/package-v-e45fff3-local1/` are registered roots.
The [verification record](verification.md) identifies the kernel, dev
tools, configuration, source and ZFS inputs for each mode.

## Focused guest verification

Native VM operation `ba42cef1-dedb-4651-a1ca-981a5c4d01ee` failed before
selection or guest execution. The command adapter did not preserve the
multi-line shell quoting. The clone and VM state remained clean. Put the
same verified command in an ignored script and checked its syntax with
`bash -n`. The new native operation
`320de3fc-b48c-4c1c-aa41-e5f329234ac8` invokes that script at exact clean
detached clone `/tmp/vp.SrJ9Yd/os` with state under `/tmp/vp.SrJ9Yd/vm`.
It runs the repository CI config and verifies the four selected cases
before testing. A fresh GPT-6 Luna/low utility and launch receipt were
verified. Both exact matrix jobs were active at initial VM launch.

Local ABI inspection passed for both rooted outputs. Built-in ZFS is
`CONFIG_ZFS=y`, has built-in module metadata and has no loadable ZFS
module. The external package resolves to the selected 6.12.122 provider
and has exact vermagic. All 327 imports supplied by its kernel's symbol
table match CRCs. All retained input links resolve within their respective
closures. Implementer1 owns remaining signed cache and guest evidence.

The exact external matrix job published its signed closure and profile.
All 799 store path names and reference lists match the local build.
The Linux out, Linux dev and initrd paths have different NAR hashes due
to build-generated signing keys. The comparison matched the extracted
kernel outside the certificate list, all 4,899 unsigned module payloads,
all 69 changed initrd module payloads, and the complete ZFS/SPL outputs.
Representative signatures verified against their respective compiled-in
certificates. The [verification record](verification.md) retains the
exact audit and the distinction between local booted and signed bytes.

The built-in matrix job also published the expected signed toplevel and
profile. All 803 paths and references match. Six NARs differ, including
the two shared plain-kernel/development paths. The built-in boot kernel,
development output and initrd differences follow the same kernel-module
signing comparison. The retained ZFS configure output differs only in
build environment metadata and probe-log ordering. Its generated
configuration header matches byte-for-byte. Both exact target jobs and
their signed publication checks passed.

## NFSv3 runtime finding

The local NFS suite passed cases 1–54. Case 55 timed out at about 15
minutes after the holder was told to release the lock. The candidate
shell trace shows a successful FIFO release followed by repeated failed
nonblocking flock acquisition and exit 124. Later immediate cases in the
same fixture appear to cascade from the stopped container. Preserve their
individual results until diagnosis concludes. The case and the complete
NFS test passed on exact staging/6.12.121, run `49343406268`, attempt 1,
job `151997754071`. An upstream NLM notification path changed in the
candidate. Merge remains gated on a resolved relevant finding.

The focused batch is terminal, exit 1. CPU affinity (native and 32-bit),
module autoload, and the two ZFS boot modes all passed. Their actual guest
input paths are being recorded for reuse. The NFS test failed in case 55,
with immediate failures in the same fixture after the timeout. The final
NFSv3 forced-stop/restart example passed, as did cases 60–65.

Progress response `nfsv3-lock-release-wait`: The original watcher has
joined. Released the pre-reviewed seven-case candidate diagnostic using
the already rooted image. Native operation
`98b5f8c5-ecbe-41bb-9033-ff9b0b650cbf` runs the reviewed fixture and unchanged
assertions with a host-only observation overlay. It compares release,
peer ownership and RPC behavior with the exact staging pass available
as control. Implementer1 owns diagnostic evidence. The architect's
conditional resolution in [design.md](design.md) remains gated on a
causal trace or other sufficient evidence.

The candidate trace shows that the surviving client successfully released
its original lock on tmpfs. With the waiter stopped and no matching server
CANCEL received, lockd granted the same deferred request to the departed
client. The new server lock persisted, the notification RPC was attempted,
and the surviving peer's reacquisition kept failing. Independent source
and trace checks agreed. No matched baseline trace was needed given the
intact candidate trace and the exact staging pass.

The lead released the repair to implementer0. It restores the prior
server-side NLM polling route for generic filesystems. It preserves
explicit filesystem async opt-ins and the existing downstream client
cancellation. Healthy Linux waiters can again take up to a poll interval.
Callback-only clients retain the predecessor's limitation.

The targeted diagnostic finished, exit 1. Its six setup/dependency
cases passed. The original seventh NFSv3 lock reacquisition case failed
after 953 seconds. The command separately flagged a dirty marker caused
by the wrapper's generated symlink. Exact tracked snapshot, fixture and
guest identities matched the first VM batch.

The repaired Linux head is `94dbb72c4b3a0c0dff5062e710206b688087d0ad`,
tree `55cbc2f6b84b872a82545a48f85d1d76489bddfe`. It adds one lockd
commit on top of the exact 50 previous downstream commits and is the
verified SSH head of the dated Linux candidate. The canonical flat
archive hash is `sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`.
The repaired OS head is `78f9de38f373ee729a2f54e35d753974e79d98f1`, one
commit over the same staging base, with only the source rev/hash changed
from the first catalog candidate. The first heads are retained at
local backup refs. Normal catalog, package and hook checks passed.

Reviewer0 retained GPT-6.2 Sol/xhigh and all four applicable lanes for
the updated committed ranges. No long repair checks have started.

## Integration preparation

Saved the portal comparison for vpsAdminOS at
`4150aa5a9d529d190cbd6780fd080666b4f35110..78f9de38f373ee729a2f54e35d753974e79d98f1`.
Prepared the session-owned detached target at
`/tmp/vp-612122-integrate.reNu1n/vpsadminos`, verified its clean baseline
against fresh remote staging, compared hook sources across the exact range,
and signed the integration worktree's trusted Overcommit configuration.
The target checkout is disposable once the integration receipt is complete.
Recheck the remote and target under the claim before making changes.

At 2026-12-15 05:10+01:00, the lead published the immutable Linux version
branch `refs/heads/vpsadminos-6.12.122` by a non-force SSH push. Fresh remote
reads show both the dated candidate and version branch at
`94dbb72c4b3a0c0dff5062e710206b688087d0ad`.

The user explicitly renewed approval in this session's chat after discussion
of the NFSv3 compatibility policy and its cause, replying “okay, that looks
acceptable. you can merge it” to the explanation of commits `d8da1e421dd4`
and `94dbb72c4b3a`. The approval covers `vpsfreecz/vpsadminos`
`refs/heads/staging` and the repaired update. The user then resumed the goal.

At resumption, remote `staging` had advanced to
`fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` through the 6.12.117 catalog retirement
and Incus Arch test expectation update. The previous integration checkout is
at the original base. The supplemental broad CI test job `152199010203` reached
failure after the OS build succeeded. The lead assigned the local feature
refresh to implementer0 and CI failure diagnosis to implementer1. No repository
claim was taken.

CI job `152199010203` failed because `incus/arch#latest` succeeded while
marked `expectFailure=true`. It was the sole terminal unexpected result.
Staging `4150aa5a` with 6.12.121 showed the same mismatch in job
`151997754071`. Baseline commit `fb66b3bf` updates that expectation. The
repaired candidate's broad NFS suite passed 66/66, and its CPU-view, module
autoload, and two ZFS boot checks passed. This CI failure does not block the
kernel update.

A fresh detached integration checkout of `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea`
is at `/tmp/vp-612122-final.f1zTBeQ8/vpsadminos`. The baseline preserved the
reviewed hook and development-shell inputs. The pinned development shell
and Overcommit 0.76.0 pre-push entry point ran successfully before the claim.

Implementer0 refreshed the OS branch locally to
`a8d9592a713ed5a23a6330a79cf4991d75a76a43`, tree
`0af696da1a6ae8e9ba60f6ca1eac42fc8e468708`. The full feature patch and
commit message match the reviewed `78f9de38` byte for byte. The complete OS
range is one stable selector and catalog commit without migrations or repeated
updates. The published Linux commit, ZFS inputs and effective kernel build graph
match the original verification. The rebased OS outputs have evaluation
receipts for their new revision-bearing identities. See the [staging refresh
receipt](staging-refresh.md) for all quick checks and derivation comparisons.
Reviewer0 (read-only, GPT-6.2 Sol/xhigh) independently reviewed the full high-risk
range `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea..a8d9592a713ed5a23a6330a79cf4991d75a76a43`
in all four lanes. There were no findings. The reviewer verified both baseline
commits, byte-identical feature patches, the unchanged 51-commit Linux series
and immutable version publication, and no obsolete commits, repeated streams or
migrations. Existing permanent kernel, NFS, testing and livepatch guidance
continues to cover the update.

A recursive comparison of the two modes' evaluated Nix derivations explained
the new OS toplevel and squashfs identities. The changed boot script, system
path, crontab, terminfo, release and evidence metadata carry the refreshed OS
version and store references. The only other payload change is the staging
retirement of 6.12.117 inside the bundled local channel. The refreshed branch
keeps explicit 6.12.121 and the same 6.12.122 and 6.18.49 selections. Both kernel
and ZFS build graphs, ABI inputs, guest kernel/initrd paths, scripts and options
covered by the required checks match. The lead accepted reuse of the earlier
signed kernel/ZFS, ABI and VM evidence for those behaviors after independent
confirmation. The signed and booted evidence remains attributed to `78f9de38`.
The refreshed OS toplevel and squashfs identities have evaluation evidence.

## Repaired-head review and feature publication

Reviewer0 completed all four lanes on Linux
`d55bde4653692400e0cbb40c5400b295da34bf82..94dbb72c4b3a0c0dff5062e710206b688087d0ad`
and vpsAdminOS
`4150aa5a9d529d190cbd6780fd080666b4f35110..78f9de38f373ee729a2f54e35d753974e79d98f1`.
Risk remains high due to NFS lock ownership across tenant shutdown.
There were no Blocking or Important findings. One advisory noted that the
prepared native evidence collector could accept missing guest records.
Implementer1 owns the acceptance correction. Require each tested guest's
booted source and payload evidence before crediting its runner result.
The reviewed histories have no obsolete commits, repeated streams or
migrations. See the [repaired review packet](review-packet.md).

Replaced the dated OS feature ref with a lease bound to the exact first
published head, after preserving the first candidate in its own local
backup ref. The normal pre-push hook ran. Fresh SSH equality proves the
repaired OS head, and the saved portal comparison now uses that head.
The old history remains traceable through the backup and original CI.

| Repaired-head run, attempt 1 | Selected evidence | Runtime observer |
| --- | --- | --- |
| [49432037018](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037018) | Full matrix passed. Exact targets 152159573809 (external) and 152159573831 (built-in) published the expected signed 799-path and 803-path closures. | `decf4391-156d-4c64-b2a2-3085b403dcb7` |
| [49432037012](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037012) | Exact-head Build OS job 152159359599 passed all checks, build, cache and profile steps. Broad test job 152199010203 remained in progress at the 05:11+01 read. | `d2c3aec9-a037-45b0-98ce-53dc95dd79bd` |
| [49432037123](https://github.com/vpsfreecz/vpsadminos/actions/runs/49432037123) | Qualification passed. Artifact 16828443787 confirms zero affected sets on the repaired pin-only branch update. | `dd488d8f-0aab-4c46-81af-04184dba2d40` |

Runtime-owned observer registrations are durable and bind the exact repaired
OS SHA, workflow, run and attempt. The lead-owned native batch completed once
with `batch.exit` `fullNfs=0`, `secondary=0`; every phase's runner and evidence
collector exited zero. Connected NFSv3 handoff passed 1/1, the unchanged NFS
suite 66/66, CPU view 165/165, module autoload 16/16 and both ZFS boot modes
2/2. Eight machine logs have exactly one launch, exit, direct-boot marker and
zero status; seven stable receipts bind the exact repaired Linux head and the
auxiliary cgv2 receipt binds its expected unstable pin. The connected trace
has zero overruns or drops and proves contention, holder release, waiter
progress, exclusion, relinquish and final peer reacquisition. See the
[verification record](verification.md#repaired-exact-head-native-batch-passed).

All 93 regular batch evidence files are covered by
`artifacts/package-v-lockd-repair/all/SHA256SUMS`. Exact signed roots, source
root, `/tmp/vpr.Sy3sPU` scratch and evidence remain retained; no cleanup has
run for those verification assets. Package V is accepted for the repaired head.
The refresh review above records the applicable results and their original
revision.

## Verified staging integration

The dated OS ref was published at `a8d9592a713ed5a23a6330a79cf4991d75a76a43`
with a lease against `78f9de38f373ee729a2f54e35d753974e79d98f1`. The portal
comparison records `fb66b3bf7168d8cfacfd72f2e67922fa5f8c7aea` to the new head.
The lead acquired repository claim `e33a3573-71dd-48e5-9861-9a467448a1af`,
rechecked the clean detached target and the two remote refs, fast-forwarded
with the normal hooks in the pinned shell, and pushed `staging` over SSH.
Fresh SSH checks confirmed both the default and feature refs at the new head.
The claim was released at 2026-12-15 09:36:34 UTC and verified released.
The clean temporary integration checkout was then removed with Git; its
generated development dependencies are reproducible from the pinned shell.

The remote default now selects stable `6.12.122` and unstable `6.18.49`.
A fresh check matches the Linux version ref, merged catalog pin and archive
bytes at `94dbb72c4b3a0c0dff5062e710206b688087d0ad` and
`sha256-oeFLtGS3Ay70IpatDNymgS4g7tetk6X8oEgx8oW7EXo=`. This merge completes the
kernel update. Production rollout and older-boot transition qualification are
separate work. The session remains open with its feature refs and evidence.

The automatic staging runs were queued at handoff. [Kernel matrix](https://github.com/vpsfreecz/vpsadminos/actions/runs/49509487930),
[ordinary CI](https://github.com/vpsfreecz/vpsadminos/actions/runs/49509488028),
[livepatch qualification](https://github.com/vpsfreecz/vpsadminos/actions/runs/49509488191).
