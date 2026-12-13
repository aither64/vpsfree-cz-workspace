---
lifecycle: archived
---

# NixOS 26.11 for vpsadminos.org

## Phase

- [x] Verify session identity and identify the affected repository and upstream refs.
- [x] Accept the configuration brief and release implementation.
- [x] Accept the live baseline and serial rollout design.
- [x] Commit and run quick checks on the feature branch.
- [x] Stage the exact candidate on the builder and verify its lock and machine keys.
- [x] Complete independent final review of the initial and final heads.
- [x] Build and verify all exact final closures on the builder.
- [x] Deploy and verify the builder.
- [x] Deploy the twelve other machines serially and verify services.
- [x] Fast-forward and prove remote master.
- [x] Rotate local and remote generations across the fleet, with GC on non-runners.
- [x] Verify post-maintenance health and release settled machine claims.

## Current work

| Package | Owner | Status |
| --- | --- | --- |
| Upgrade design and verification brief | architect0 | Configuration and serial rollout design recorded. |
| Builder access and fleet health baseline | implementer1 | Accepted. See [rollout baseline](rollout.md). |
| Builder checkout and recovery preparation | implementer1 | Accepted. Initial and final candidate staging, lock and 13 machine identities verified. |
| Upgrade configuration and quick checks | implementer0 | Accepted. Six commits at `a754571a`. All 13 final closures and isolated cache wrapper verified. [Evidence](configuration-review.md). |
| Proxy ACME upgrade and recovery | implementer3 | Completed. Legacy state archived locally, migration and nine public TLS names verified. [Procedure](proxy-acme.md). |
| Post-reboot health probes | implementer2 | Accepted. See [health probes](health-probes.md). |
| Post-merge generation rotation and GC preparation | implementer1, implementer3 | Accepted. [Rotation](rotation.md) covers two disjoint batches, with explicit `--no-gc` on the six runners. |
| Integration of the deployed pin | implementer0, implementer1, reviewer0 | Exact-tree successor `6a001901` passed quick checks, independent history review and the [paired derivation comparison](integration-equivalence.md). Verified on remote `master`, with the deployed SHA preserved on the `-deployed` ref. |
| Configuration worktree and tracking | Lead | Initial tracking committed and worktree registered |

## Repository and upstream snapshot

- Configuration repository: `vpsfreecz/vpsadminos-org-configuration`.
- Default branch: `master`. At kickoff: `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9`.
- At kickoff, confctl master: `a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17`.
- At kickoff, vpsAdminOS staging: `9f346619aa60a4fb2f5c10ceae2c8acae5a4d5d2`.
- The user's initial request authorizes merging the configuration to its default
  branch after the whole fleet has been deployed and verified.

## Builder baseline

Fresh direct root SSH succeeded with agent forwarding disabled. The builder is
on NixOS 26.05. Its active configuration differs from its last booted generation.
The next init and exact previous active closure are recorded in the rollout
baseline. The control-plane client returned HTTP 401. Asked about another
console route in chat, the user replied “none, you just tell me should that
happen”. Proceed over verified guest SSH. If the builder fails to return,
stop downstream rollout and notify the user.

## Final review

See the [review packet](review-packet.md). All intended repository changes
are committed and all 13 toplevel evaluations pass. The independent reviewer
is reviewer0 with the retained Sol xhigh settings.

## Input metadata discrepancy

Confctl's per-machine input metadata displays a nested nixpkgs revision. The
base reproduces the same behavior. Verified source paths and all 13 evaluated
closures use site nixpkgs `ff8c1669` and vpsAdminOS `9f346619`. During rollout,
use exact closure paths, NixOS revision and clean configuration source identity
for proof. Independent review confirmed the deploy path uses the real closures.

## Result

All 13 hosts passed the serial NixOS 26.11 rollout on deployed revision
`a754571a238879eeb4346bcc61b95e05e595c88d`. The builder returned, configured
services passed, and martyet's SSH key was absent on every host. The optional
`systemd-hostnamed` D-Bus service cannot start under the builder container's
firmware permissions. Kernel and configured hostname checks passed.
[Rollout evidence](rollout.md)

The user selected the verified vpsAdminOS staging pin `9f346619` after master
advanced to `6b0fd211`. Reviewer0 independently verified the six-commit
history, absence of migrations, identical source tree and lock graph, and the
comparison of all 13 system derivations against the deployed ones. Only
confctl's embedded Git revision and its dependent store paths changed.
Remote `master` was fast-forwarded and verified at
`6a00190129599fcaa1099a7ea54e89cbef15ac1a`. The dated feature ref is at that
head, with the original deployed commit preserved on the `-deployed` ref.
[Integration evidence](integration-equivalence.md) · [Remote proof](merge-equivalent.log)

Generation rotation pruned 62 remote generations and kept the 26 builder-local
generations. Garbage collection passed on all seven non-runners and was
explicitly disabled on all six runners. All active and recorded recovery
profiles remain available. Fleet and role checks passed after maintenance.
All 13 machine claims and the repository claim are released, with zero held
claims verified. The session remains available.
[Rotation results](rotation.md#execution-and-verification) · [Fleet health](post-maintenance-health.log) · [Release receipts](machine-release.log)

## Final review result and rollout decisions

Reviewer0 (retained Sol xhigh) independently reviewed exact
`99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9..da9f12e1c9d7c5c4782544520437a027de993735`
in the general, architecture, scope, and risk lanes. No Blocking findings or
source changes required. The reviewer confirmed five linear commits, six
files, no obsolete history or repeated update streams, and no repository
migrations. The amended lock-only iteration is outside the final range.
The documentation placement was accepted with rollout corrections.

| Important finding | Disposition |
| --- | --- |
| Proxy ACME lego migration and certificate curve | Preserve and separately verify existing state and pre-upgrade recovery immediately before proxy activation. implementer3 owns the procedure and evidence. This is a proxy activation requirement. |
| Confctl displays a nested nixpkgs revision | Use exact realized closure paths, full site NixOS revision and clean configuration commit for acceptance. The misleading input file is diagnostic only. The design and health probes use that proof. |
| Old generations restore martyet's key | Prior role-capable paths are emergency references. Do not select an unmodified old closure automatically or routinely. Stop and notify before considering an original generation and prove effective access containment for any such recovery. |
| Runner admission race | Require fresh marker, worker, listener and GC checks directly before each disruption and defer busy runners. Where the provider admission API is unavailable, the lead will proceed for a confirmed-idle runner after the final check immediately adjacent to stopping its listener. This accepts the brief check-to-stop dispatch race for the authorized reboot. Reconcile the invocation journal and defer or restore the listener if there is any evidence of admission or a failed stop. |

The five-commit feature branch was published over SSH. Fresh remote proof
shows `refs/heads/2026-12-13-nixos-26-11-upgrade` at `da9f12e1c9d7c5c4782544520437a027de993735`
and `master` still at `99dac1e1ba13075e8cf7c8e17ac3fd2668cd6ac9`.

## Builder realization

The isolated builder checkout has the exact candidate and lock digest.
The first monitored dry-run launcher exited before producing a plan. The
read-only checkout and machine-key spot checks passed. The replacement
operation invokes a session-owned Bash file and logs the candidate and
machine count before asking Nix for the full plan. It began with all 13
keys and reached the vpsAdminOS source fetch on the builder.

The second dry run passed for the exact thirteen toplevels and their rollback
helpers. Nix planned 703 builds and 836 substitutions (951.2 MiB download,
4.3 GiB unpacked). The kernel is a substitution, with ISO module packaging
expected. A GitHub archive timeout recovered through the configured cache
and the exact source is present on the builder. The builder had 60 GiB free.
Operation `ab5834ea-d891-4023-86f0-c069fbe7efe9` runs the builder-side confctl
build with the locked candidate. No production boot profiles have changed.

Before integration, the comparison was captured at the exact reviewed range.
The detached merge checkout and required hook environment are prepared at the reviewed base. The daily dependency workflow does not trigger on the feature push, and GitHub reports no runs for this branch. The merge
itself remains conditional on all thirteen healthy boots.

The builder build exited successfully for all 13 hosts under generation
`2026-12-13--16-56-27`. Verifying the confctl generation receipts, realized
outputs and roots before activation. A fresh builder probe still found its
original boot and active configuration, with profile 45.

Activation began on the builder under the verified machine claim. Confctl
reported the exact generation, set it for boot and issued the reboot. Its
SSH session closed while it was waiting, which is an expected self-reboot
outcome. The separate workspace watcher is still looking for the new boot.

The builder has clean 26.11 configuration `da9f12e1` with expected booted,
current and profile paths. Guest boot is confirmed by PID 1 and boot ID. A
postboot `hostnamectl --static` request failed because the on-demand
`systemd-hostnamed.service` cannot access the container's masked ACPI path.
Ordinary SSH, Nix, multi-user and exporter units are active. implementer0
owns the bounded diagnosis. All twelve downstream machines are untouched.

The builder watcher expired without independently authenticating or confirming
a boot in its execution context. Separate direct workspace SSH proved the
builder's new PID 1, new boot ID, exact paths, clean configuration revision,
working tools and downstream access. The watcher outcome is retained as a
failed observation, with no outstanding process and no deployment failure.

Cache boot and common checks passed. Its HTTP request timed out while
`nix-serve` was marked active. implementer2 is checking the exact local and
public service paths before any further reboot.

Progress response cache-http-after-boot: retain the cache claim and hold the
serial rollout. The listener accepts TCP quickly and requests remain queued.
Both loopback and the proxy path receive no bytes. The cache journal has
worker exits. The next decision is tied to the worker error, followed by
local and public signed-hit checks.

Cache worker failure is reproducible. Starman listens on 0.0.0.0:5000, but
workers exit 2 with `Can't locate Nix/Config.pm`, leaving connections queued.
The previous package used nix-perl with Nix 2.34.9. The 26.11 Nix 2.35.6
selection drops those bindings. The read-only pin evaluation showed the same
nix-serve package with bindings when its private Nix dependency is overridden
to nix_2_34. No source fix or runtime restore has been applied yet.
The architect is preparing the narrow cache fix. The diagnosis owner is
preparing a service-only repair while the final configuration is built.

The cache now serves successfully with one service-only runtime override,
using the known working prior program under the current 26.11 unit. It
preserves the boot profile and removed key. Loopback and public cache-info,
signed known narinfo and a bounded NAR fetch all passed. See the [serial
activation and recovery receipt](rollout.md#serial-activation). The permanent
cache-only fix is in implementation, and other host reboots remain paused
until the reviewed successor is ready.

The permanent cache repair is committed at
`a754571a238879eeb4346bcc61b95e05e595c88d` above the already deployed
predecessor. Only the cache server's private Nix dependency changed to the
supported 2.34 package. The system daemon stays on 2.35.6. Final hooks and
the exact cache toplevel evaluation passed. The retained reviewer is
reviewing the six-commit range while implementer1 stages the exact
successor on the builder.

Independent successor review passed the source, scope, architecture and
history checks at `a754571a`. One Important verification finding is accepted
for remediation before cache acceptance: re-fetch the public anchor from
only the site endpoint with its configured key, refresh narinfo state, and
verify the bounded NAR's actual bytes and signature. Repeat after proxy.
No source fixes or repository migrations. Six linear commits preserve
the deployed predecessor as an ancestor. Published and verified the exact
successor feature head over SSH. The builder is realizing it under
operation `215edaf1-4d7f-4eb6-84f3-fd037aef4f69`. Both existing claims remain held.

Successor build passed for all 13 in confctl generation
`2026-12-13--17-32-09`. The corrective rebuild reused nearly all original
outputs. The exact candidate wrapper test and generation-root receipts
are in progress before builder activation. A stronger recheck of the
temporarily restored public cache passed with refreshed narinfo state,
configured signing key only, no fallback substituters, and actual NAR
content verification. No additional guest has been booted.

The final successor is verified live on builder and cache (2/13). The
cache incident is resolved in the persistent configuration, with the
fresh signed NAR content check passing and no runtime drop-in. The
registry is the next serial activation.

Final revision verified on builder, cache and registry (3/13). The
remaining immutable closures are transferring serially in copy-only mode
via monitor operation `7872a851-bd07-4d24-8563-b455116751f5`. Each boot
continues to require the preceding live acceptance and its own held claim.

Final revision verified on builder, cache, registry and images (4/13).
Registry ACL and backend continuity passed. The ISO slot is staging.

Six final boots verified through WWW, including the ISO publisher and
actual ISO checksum. Runner 2 and 3 remain busy in the planning sample.
Runner 1 entered its idle slot. The first drain probe stopped the idle
listener cleanly, then local `journalctl` rejected a generated timestamp
format. A fresh epoch-based journal read verified the stopped service,
no dispatched job or worker, and inactive GC before reboot. Remaining
slots use the accepted epoch syntax.

Seven final boots verified through runner 1. Its listener briefly needed
to finish starting after SSH returned, then connected and accepted a GitHub
job with its registration digest preserved. The ten remaining store
pre-copies finished successfully. The ordered reboot of runner 4 is active.

Eight final boots verified through runner 4. Runner 5 is activating next.
Runners 2 and 3 are excluded from the current idle slots because they
have active Runner.Worker processes, not just old marker files.

Nine final boots verified through runner 5. Runner 6 follows, with
its previously verified strict SSH key and known role-capable prior
profile.

Ten final boots are verified. Runner 6 is on its reviewed role and is
listening to GitHub. Proxy takes the next serial slot while runners 2 and 3
finish their active jobs.

Eleven final boots now pass. Proxy ACME migration, all nine TLS names,
redirects and the public backend checks passed. The private legacy-state
archive remains on the proxy. The remaining runner 2/3 reboots are
deferred until their real active jobs finish.

The read-only idle observer `d03f9cee-72ca-4161-b5ba-e58b4f027303`
is watching for the first available runner 2/3 slot. The merge gate
remains outstanding and the finished hosts retain their claims. The observer only reads runner eligibility.

Pinned rotation preflight found local generations below the retention floor
and predicted 62 remote removals across ten hosts. Runner 1–3 are included
in the projected GC set. Runner 4–6 have no eligible deletions, so confctl
should skip their GC under its normal rules. Refresh the actual plan after
the last boots. Direct confctl GC bypasses the runner's ordinary job lock.
Use exact disjoint machine selectors for busy runners if needed so
maintenance never runs their GC during an active job.

The rotation preflight encountered a side effect in Nix's root query. It
cleaned dangling automatic root links on runners 2–6. Pinned source and
rechecked numbered profile links confirm only stale links were affected.
No valid profile or store path was removed, and the intended rotation has
not started. Follow-up readiness checks use harmless profile readlink and
`nix path-info`.

A fresh upstream check at 17:30 UTC confirmed confctl master still at the
selected `a5f0d8aa` and vpsAdminOS staging advanced one commit to
`ce7d6e43` (its own Nixpkgs input refresh). Verified that selected
`9f346619` is its direct ancestor and was the staging tip when frozen.
Keep the reviewed and already deployed source graph for this rollout.
Configuration master still matches the reviewed base.

Runner 3 briefly became idle after the earlier kernel job. The lead's
final gate stopped before any mutation because a new worker was dispatched.
The claim stays held. A closer idle check is needed to take a slot.

Twelve final boots are verified including runner 3. Runner 2 is the only
remaining rollout target. The waiting lead driver checks it frequently
and revalidates idle before stopping its listener. Merge and maintenance
haven't started.

At 17:51 UTC the remaining runner 2 job had 38 parent test result files
for a selection of 146. The test VMs and worker remain active. No job was
canceled, and no completion estimate follows from the count. The waiting
driver keeps a short eligibility check and stops the listener only after
the fresh idle gate. It owns the final activation's exit and logs.

At 18:20 UTC the active runner 2 suite had 50 parent result files of 146
selected, with 10 test VMs. The user was offered the choice to keep
waiting or explicitly authorize interrupting only that job. In the
absence of direction, the safe idle gate continues and the workflow
remains untouched.

The active CI job continued during a later sampled check at 18:38 UTC:
59 of 146 test results recorded and seven test VMs still running. No
interruption authorization has arrived. Runner 2 remains online and
the lead-owned activation waits for a verified idle slot.

At 18:59 UTC the same CI job had reached 68 of 146 selected tests with
ten running test VMs. It is still making progress. Continue waiting
for completion unless the user specifically authorizes an interruption.

The 19:20 UTC sample shows the same job progressing to 77 of 146 selected
tests and five running test VMs. The remaining external dependency is its
completion and the guarded idle period. The last rollout slot is already
staged.

The 19:42 UTC check found 86 of 146 test results and ten active VMs.
Only this CI dependency delays deployment, merge and generation
maintenance. No authorization to interrupt has been given.

At approximately 20:13 UTC the same integration suite had recorded 101
of its 146 selected tests with nine VMs still active. The rollout remains
at its last idle-gated reboot.

At 20:57 UTC, the sole remaining integration suite had recorded 111 of
146 selected tests with nine active VMs. The eligibility watcher and
the lead-owned serial driver are still active. The user's interruption
question remains unanswered.

Runner 2 passed its final boot, SSH revocation and role checks. All 13
individual boot gates passed. The consolidated fleet and retention snapshot
is running before integration.

A fresh pre-integration role recheck passed for cache (including public
signature and full bounded NAR), registry access, images, WWW/man/ref,
proxy ACME and all six runner listeners. The serial rollout is complete
and healthy. Work is now waiting on the integration choice. No
generation maintenance has started.

Independent design confirmed the exact-tree path requires new linear
history on the advanced master, exact equality with deployed tree
`aac3556acfdfa56261c15a8be5c8bed3d47c93f9`, scoped history review, and
proof that the only per-host derivation difference is the baked Git
provenance. The currently running source SHA remains `a754571a`. The
newer pin changes both the site staging source and nested stable-container
input. It changes ISO product identity and requires the normal reviewed
exact deployment. No mutation while the user's decision is pending.

The user then explicitly excluded GC on all six runners. The final two
disjoint batches use `-lr --no-gc` on runners and `-lr --gc` elsewhere.
The pinned CLI defaults GC to true, so the negative switch is required.
