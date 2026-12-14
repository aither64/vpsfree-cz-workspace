# Unified nodectld watchdog final review

The independent reviewer returned this review through the session reporting
channel on 2026-12-14. The lead recorded the findings and conclusions here.

## Important finding

**Risk and compatibility, general.** An SQL read against the startup database
can authorize a restart after a configuration reload changes the database.
At `ba5a8cb87`, `libnodectld/lib/nodectld/daemon.rb:62` builds the probe once.
`watchdog_db_probe.rb:12` keeps a copy of the initial configuration.
`config.rb:363,386` can replace the settings used for later business
connections. The policy key in `watchdog_policy.rb:99` still identifies the
same child and stalls after such a change.

If database A remains readable after a switch to an unavailable database B,
a successful check of A can cause a restart while B is down. In the opposite
case, the system might keep deferring a useful restart. A check started
against A just before the reload could also finish after the switch and look
fresh for 30 seconds. The lead confirmed that the design cannot assume a
service restart after changes to database fields.

The reviewer requested a synchronized snapshot of current settings, private
invalidation of cached and in-flight results when they change, and a single
worker that keeps its slot until cleanup. A callback after the load completes
would leave a gap if the new settings were already visible. Keep credentials
and derived identifiers out of messages. Exercise a cached successful A
result followed by failing B, a late A result, and a fresh B success that
can authorize the still-overdue reasons without overlapping attempts.

No Blocking, further Important or Advisory findings. The lead accepted the
finding and sent it to implementer1 under the [reload clarification](design.md#unified-watchdog-restart-decision).
The following conclusions describe the reviewed revision before that fix.

## Identity and scope

Reviewer0, thread `01a2230a-e71e-79c1-946c-7ee181f77c7c`, verified session
`2026-11-28-node21-network-investigation`, roster revision 38, review role,
read-only access, gpt-6.1-sol and xhigh. No settings overrides, subagents,
writes, tests or deployments. The reviewer applied mandatory-change-review and
all four references directly. Node supervision and potentially interrupted
work make this a high-risk change.

Repository `git@github.com:vpsfreecz/vpsadmin.git`, branch
`2026-11-28-node21-network-investigation` in the registered initiative worktree.
The reviewer checked the complete 30-path diff from
`28a89129db914db7b459a419187938f62bc11f81` through
`ba5a8cb873656e760b4d773f97111ed43cd62fb6` and the 12-path change from the
preserved `b9559e06f`. Full diff SHA256
`d2956c288f4134d0e5f4ec2eecf65bc171b47e48e2e3abf9861c64dda1c03fd3`.
The index and worktree were clean. Local origin/master matched the base.

1. `085cd6c1202193ad0a4407afd1113dddd1c00112` upgrades Bunny to 3.6.0 and
   OpenSSL to 4.0.2 with the necessary optional publication compatibility.
2. `ba5a8cb873656e760b4d773f97111ed43cd62fb6` introduces the shared restart
   policy, wrapper integration, operations guidance, specs, fixture and CI
   selection.

## Review conclusions

- **Scope and proportionality.** The policy aggregates reasons and reuses the
  SQL worker and wrapper. Coverage of the two service roles accounts for much
  of the change. There is no rules engine, new supervisor, broker probe, extra
  backoff or revived WebUI tracing. The reload correction needs no general
  configuration framework.
- **General.** Both reasons require a current successful SQL read while local
  status is usable. Deferral retains stall ages. Startup and control loss have
  a separate deadline. Active shutdown cancels outstanding authorization.
  Keys include only due reasons. Attempt, freshness and identity checks,
  ordinary-tick priority, a single read-only follow-up and a fresh status
  after diagnostic I/O cover changed and stale evidence. The wrapper checks
  child ownership and shutdown before the existing TERM and 60-second KILL
  path. The outage fixture observes both real deadlines, repeated responsive
  replies and the same PIDs during rejection. It restores SQL in cleanup and
  requires one authorized replacement and completed mail or DNS work.
- **Architecture and repetition.** The wrapper owns scheduling, I/O and
  signals. The shared policy owns the decision and identities. The daemon
  supplies metadata, the AMQP observer tracks required operations, and the
  probe runs independent SQL. Metadata locks exclude broker and SQL I/O.
  libnodectld, nodectld and nodectl share the selected dependency set. API
  and console-router use their own sets. The private Bunny compatibility
  boundary has an actual-client regression.
- **Risk and compatibility.** Apart from the reload finding, the reviewer
  found the intended control and dependency boundaries intact. Required
  work cannot disappear on recovery callbacks alone. RPC correlation, retry,
  acknowledgment, optional publication and redelivery semantics remain intact.
  A successful read does not prove write, lock or broker health. Uncertain
  SQL can defer a restart indefinitely and persistent broker loss can still
  cause repeated restarts. Deploy or revert wrapper and daemon together.
  Reverting the package cannot undo external work.

## History, documentation and evidence

The two commits have distinct, coherent purposes. One consolidated Bunny and
OpenSSL update covers the three consumer lock/gemset pairs. Existing logger
and amq-protocol selections remain. No repeated updates, superseded bypass,
fake heartbeat, obsolete branch implementation, new flake pin or generated
client changes remain. **No migrations.** Empty migration lineage is sound.

The README and documentation index lead operators to
`docs/operations/nodectld.md`. The maintained explanation keeps timing,
supervision, manual recovery, paired rollback, effective-unit warnings and
the link to transaction failure semantics. The package-input section remains
separate. No supported recovery step or prerequisite was lost. Execution
history belongs to session records. No separate placement defect was found.

The reviewer inspected the 105-example batch, 61 affected examples and
one drain transition, lint, normal hooks, selector 61/823 and qualification
33/195, inventory, Nix format, parsing, both rendered script orders and exact
native selection. All ten package controls match the actual baseline and the
filtered policy hash. The earlier failed path-flake comparison included an
ignored lock. The lead supplied the clean prepared dry graph. No package
realization or VM execution at this revision was claimed. Old runtime results
do not establish the changed outage behavior. Configuration pins and user
deployment are outside this review. No merge approval was given.

## Lead disposition after correction

The lead directly inspected `ba5a8cb87..0a42344744a5c647eed626e0abb4f69c3f8090c0`
under step 9 of mandatory-change-review. The six paths implement the requested
correction in the existing configuration, daemon and probe, add the two
affected spec files to the delta and clarify the operator guide. The same
configuration mutex now supports a nonblocking current settings read. Cached
and in-flight results become unusable when settings change or cannot be read.
The worker holds its slot through cleanup, and the next attempt uses a detached
copy of the replacement settings. The status exposes no settings or private
identity. The focused case for a failed replacement followed by success
retains both stall ages at 930 seconds.

The affected 100 examples, final 15 probe examples, touched lint, selector
checks and normal hooks passed. The change implements the precise remedy
reviewed above within the existing interface. No new public contract, control
policy or broader reload behavior was added. The Important finding is closed
by direct inspection and focused checks. No independent rerun is needed for
this correction. The first commit is unchanged. The updated second commit
contains the fix directly, with no migrations or dependency changes.

## Mechanical rebase on 2026-12-14

The configuration services channel advanced to the merged WebUI panel spacing
change. To keep it, the two feature commits were replayed on the new base.
The lead independently enumerated the old and new base trees, checked that
the old feature had the old base's CSS file, replaced just that blob in the
old feature's file map and matched all 3,378 paths, modes and objects of the
new tree. Both range-diff entries are equal. The full 32-path binary diff
is byte-identical across the rebase. No UI change belongs to this feature.
The existing review and its direct correction disposition remain applicable.

```json
{
  "schema": 1,
  "reviewer": "reviewer0",
  "thread": "01a2230a-e71e-79c1-946c-7ee181f77c7c",
  "repository": "vpsfreecz/vpsadmin",
  "target": "master",
  "reviewedBase": "28a89129db914db7b459a419187938f62bc11f81",
  "reviewedHead": "ba5a8cb873656e760b4d773f97111ed43cd62fb6",
  "acceptedHeadAfterDirectFix": "0a42344744a5c647eed626e0abb4f69c3f8090c0",
  "finalBase": "4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2",
  "finalHead": "7109c476a8605045d65dc07bf67ffe807d3287e5",
  "finalTree": "3addd7bac5d6911676d1accbcfe8cdab99c8d6e4",
  "upstreamOnlyBlob": "webui/public/template/css/theme.css@0c4a27acea5623b75e5460d489d5cfe27be82328",
  "diffSha256": "e8ac1f99ad8e4588c7979713b3674d3dbdcdae7a74f1b8f8858bacf052c61536",
  "decision": "Accepted after the focused reload fix and independent tree reconstruction",
  "migrations": [],
  "deployedIntermediateRevisions": []
}
```

## Final affected review of the dual-outage test

On 2026-12-14 reviewer0, the original independent reviewer
(`01a2230a-e71e-79c1-946c-7ee181f77c7c`, read-only, gpt-6.1-sol, xhigh),
accepted the committed correction without findings. The high-risk review
covered the changed test guarantee in all four lanes. The previous runtime
and reload dispositions stand. The final series on
`4e5027d1a0b7606bfa1e1e943f0e310d60fa3dd2` consists of
`9806221d19e9145db2bc3be5eb64129f93427eab` and
`a2c7a56fdefe35cee716f757d49258659380b62d`. Only the watchdog fixture
changed from the rebased head. The reviewer verified its SHA256
`997d99d54ad14ab33117c923da7a542272681bb96d21b5f14f9af5c31a7e4dd5`.

The [first integration run](unified-tests-evidence.md) exposed an error in
the way the test observed liveness. Ordinary `nodectl status` requires SQL.
The test deliberately rejects SQL. Removing that call leaves three increasing
capture times from the real watchdog status handler for the original child,
backed by the wrapper's fresh failed decision. The test still checks both
elapsed deadlines, the pending operation and unchanged processes throughout
the outage. It restores SQL even on failure. After restoration it requires
one healthy authorization, replacement, disappearance of the old processes
and completed mail or DNS work. No new client, protocol, artificial heartbeat
or timeout change was needed.

The reviewer inspected the failed evidence, rendered predicate, nine negative
checks and both script orders with 22 registrations. At review time the
corrected integration assertions still awaited execution. The original run
remains failed and the cancelled run supplies no pass.

The correction is folded into the owning second commit. The 32-path series
retains two coherent purposes, one Bunny and OpenSSL dependency update and
no superseded approach or migrations. The guide, deployment contract and
package sources are unchanged. The explanation belongs beside the fixture.
The separate generated configuration pins are outside this source review.
The review grants no deployment or integration approval.

## Configuration history supplement

The same reviewer independently inspected the complete configuration
range `5d10674376173165caa9294222ee87679b72b04e..6217c7d8f546a73c98fde03b5287ff85f533bedb`.
The General history review found one generated pin commit in a clean tree.
Only the locked revisions, timestamps and hashes of `vpsadminServices` and
`vpsadminStaging` changed. Both pin the reviewed `a2c7a56fd` source. All
other 70 nodes and remaining fields match the base. The mechanical content
exemption applies. Each channel has one consolidated update, with neither
`f07306e27` nor `aa84e50fb` in the final series. No obsolete history,
intermediate consumer boundary or migrations remain. The generated changelog
is intact. No additional product documentation is needed for routine pins.
The reviewer reported no findings. This check supplied no deployment evidence.

### Configuration rebase

The four new upstream commits concern Meet DNS and monitoring. They add
two check exports and leave all channel declarations and the lock intact.
The lead independently enumerated the new base tree, substituted the reviewed
lock blob, and verified every mode and object in the resulting 458-path tree
against the new head. The full-index binary patch is identical. The generated
message and effective input checks are preserved. The General history
conclusion remains applicable to the one generated commit.

```json
{
  "schema": 1,
  "reviewer": "reviewer0",
  "thread": "01a2230a-e71e-79c1-946c-7ee181f77c7c",
  "repository": "vpsfreecz/vpsfree-cz-configuration",
  "target": "master",
  "reviewedBase": "5d10674376173165caa9294222ee87679b72b04e",
  "reviewedHead": "6217c7d8f546a73c98fde03b5287ff85f533bedb",
  "finalBase": "8937bfbb17fcf10b6d05395ad4b21af83323eb40",
  "finalHead": "a811a0882403dac781f1e3118feac3380f01e2ba",
  "finalTree": "6c50163f0365cd24b6e5e1da280a2a72f90606df",
  "diffSha256": "1b6714396c3f94bc8e4729e807dc4eca5f1746390b5e8b4c61fb0eba1de20b61",
  "decision": "Accepted mechanical update after independent tree reconstruction",
  "migrations": [],
  "deployedIntermediateRevisions": []
}
```

### Configuration refresh after the workspace update

The new base advanced Home Manager and the workspace inputs. Neither
requested channel changed upstream. The lead took the new base's entire
lock graph and substituted only the two reviewed locked objects from
`a811a0882`. The resulting bytes and Git blob matched the committed lock.
Substituting that blob into the new base matched all 458 paths and modes
of the final tree. The generated commit message is byte-identical.
The history supplement still applies. No intermediate pin was deployed.

```json
{
  "schema": 1,
  "reviewer": "reviewer0",
  "thread": "01a2230a-e71e-79c1-946c-7ee181f77c7c",
  "repository": "vpsfreecz/vpsfree-cz-configuration",
  "target": "master",
  "reviewedBase": "5d10674376173165caa9294222ee87679b72b04e",
  "reviewedHead": "6217c7d8f546a73c98fde03b5287ff85f533bedb",
  "finalBase": "efd4ba370002a88d24e87c327f1c9eff8c5b0776",
  "finalHead": "5241d35281dabe0314a8dd66c43a4d23f85e3094",
  "finalTree": "df916ec1ffe6f5712a7ec0523d8b5c0f503c0b23",
  "diffSha256": "bc21fcdf2f30f3911a0b3f67b5bf1822109bc8402d2bbecc2689326e3dfe0644",
  "decision": "Accepted after reconstructing the reviewed pin on the new base",
  "migrations": [],
  "deployedIntermediateRevisions": []
}
```
