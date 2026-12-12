# Known-captured idle proof: bounded author receipt

Owner: implementer2, retained Sol/xhigh/workspace_write. Session/current and both
environment values matched the trusted binding before work. This receipt covers
the lead-released source correction in design.md:917–1058. It is a partial safety
correction, not proof of native admission exclusion, independent review or native
acceptance.

## Exact source and scope

- Baseline: `f7372e3f3bea6f8172f9369c866df1e49a56b680`, tree
  `65d0de4b9fedca59cfd2d5021b7a8c9ba2aceb07`.
- Correction: `55fa6b47864a1078ba232923e7d0ad838cd805e0`, tree
  `249fc7a005d33be76b446fd56e506d27606bfce8`.
- Six exact owned paths: portal/internal/maintenance/native.go,
  native_effects.go and native_idle_test.go; portal/cmd/workspace-portal/
  maintenance_control.go and maintenance_idle_test.go; docs/workspace-updates.md.
  Total +569/-27, including 381 added regression-test lines.
- Ordinary temporary-message-file commit under runtime-git.lock; no test ran
  under that lock. No hook bypass. Tree/index clean and no author command active
  after commit. Original refs/source and diagnostic evidence remain intact.

VerifyIdle's signature, operation journals, client/pins, native version and
existing host recovery/HUP contracts are unchanged. The lead directly applied
the owning guide's final prose pass; those exact accepted bytes were committed.

## Demonstrated defect and correction

The preserved diagnostic log
`/tmp/workspace-maintenance-uncovered-idle-diagnostic-14dcae9ba219.log` has SHA-256
`128c873b7dc0357488f1592212421e1b31ac758bbe9a7785e83b68c5baa20c64`.
Its source and patch records remain unchanged. Native turn/start acknowledged
the exact captured task at 1.549234s. VerifyIdle accepted idle metadata and empty
history at 1.576922s, with a live context and before provider entry. Separate
passive reads then showed active metadata and that captured turn inProgress.
This establishes the known-captured pre-event false-idle window; it does not
establish provider-bound-active success or explain the prior suite's 90s leaves.

The adapter now keeps the captured participant immutable through three identity
callbacks and both parent observations. Only a separate cleanup copy has its
SourceTurn emptied, preserving the existing refusal of all pending effects in an
idle proof. Before and after complete existing effect/descendant cleanup, passive
metadata/latest-turn reads and complete loaded inventory must agree. The exact
captured turn must be positively terminal, including when a terminal successor
is latest; the bounded existing history enumeration supplies the older record.
Repeated samples must retain the same status/identity/completion evidence and
loaded set. Missing or malformed evidence, active/inProgress status, disagreement
and changes refuse. Context cancellation is checked at entry, after reads and
identity callbacks, and before success.

Completed and failed remain native terminal variants without a required
completedAt. Interrupted requires a positive recorded completedAt because stock
status normalization can synthesize interrupted for an unfinished turn without
adding that timestamp. Null, absent and zero timestamps cannot make interrupted
terminal. This is provenance, not an age threshold. Genuine terminal variants
still need all independent effect/background/child cleanup. NotLoaded roots
absent from loaded inventory keep passive no-captured/no-turn handling; loaded
empty history remains uncertain. No attachment, load, subscription, sleep, retry
or successful fallback was introduced.

## Host consumers

Inventory previously rebuilt participants without the original SourceTurn, and
ignored unknown loaded threads when their sampled latest status was terminal.
It now carries SourceTurn only across the exact retained workspace/slug/
incarnation/root/thread/member/cwd/socket tuple, blocks unknown loaded writers
and loaded empty/unknown latest state, and applies the strengthened adapter after
RequireThreadIdle in idle-bootstrap retained checks. Existing native decoder
errors remain refusals; no text-based classification or new uncertainty detector
was invented.

The existing awaitReady natural-completion and final pre-HUP drain calls already
pass the original captured participant. Their audit and regressions verify that
fact. The idle-bootstrap terminal-intent path also uses the strengthened adapter
after RequireThreadIdle. No captured tuple is reconstructed from later mutable
history. Terminal candidates gain no notice, lease or continuation merely by
appearing idle.

## Verification

All checks used the repository Nix environment, scrubbed child DEV_SESSION_*
variables and TMPDIR=/tmp. No actual native executable or guest was run.

- First focused adapter matrix/context tests: PASS 0.436s.
- First host-consumer check failed because the new test fixture used unsupported
  mode `maintenance`; corrected to the existing `cooperative` mode. Failure
  preserved at `/tmp/workspace-maintenance-captured-idle-host-first.{log,status}`.
- Corrected integrated focused batch: maintenance PASS 0.494s, command PASS
  0.421s, `/tmp/workspace-maintenance-captured-idle-focused.{log,status}`.
- The first broader affected batch passed. Additional host checks explicitly
  retained cold/no-turn positives in both cooperative and idle-bootstrap modes;
  final terminal predicate checks retained completed/failed without timestamps.
  One final affected batch covered those actual source/test changes.
- Final exact-source log/status:
  `/tmp/workspace-maintenance-captured-idle-final.{log,status}`, exit 0.
  Script: `/tmp/workspace-maintenance-captured-idle-quick.sh`.

Final commands after gofmt:

```sh
go -C portal test -mod=readonly ./internal/maintenance -count=1
go -C portal test -mod=readonly ./cmd/workspace-portal \
  -run 'TestMaintenance|TestInventoryWaitsOnly|TestRetainedOwner|TestPortalOwner' -count=1
go -C portal test -mod=readonly -race ./internal/maintenance -count=1
go -C portal test -mod=readonly -race ./cmd/workspace-portal \
  -run 'TestMaintenance|TestInventoryWaitsOnly|TestRetainedOwner|TestPortalOwner' -count=1
git diff --check
```

Package results: maintenance unit 4.149s, command unit 1.246s, maintenance race
10.643s, command race 3.990s. gofmt/whitespace passed. No total elapsed claim.
Script SHA-256:
`bb01eae5b3f2414a283297e18d5578d8a6b564e02b2486f0c134a4ba0a50e39f`.
Final log SHA-256:
`4a88139767242066b3d4b25f9170e7560ea868e95105f5311567f518b3d7144b`.

Adapter regressions cover missing captured turn followed by later inProgress
publication without an internal retry; positive completed/failed/interrupted;
cold/no-capture positives; terminal successor/pagination; missing/duplicate/
disagreeing records and cursor loop; loaded/metadata disagreement; mid-proof
active/successor/captured-status/timestamp/loaded changes; malformed status/
timestamp/flags; background and child cleanup; cancellation at entry, reads and
all identity stages. Real fake-native Unix/websocket host-consumer tests exercise
inventory → RequireThreadIdle → adapter in both modes. Actual final drain
refuses missing original capture, including under a terminal successor, without
CutoverIntent or HUPIntent and with SourceTurn unchanged. Test transport permits
only the existing passive request methods.

## Remaining capability and review

Matching passive samples are not atomic. A previously completed latest turn may
still coexist with an unseen newly admitted native task before its start event
is published. This correction does not detect or exclude that successor, close
native-internal admission, certify general loaded-idle bootstrap or waive HUP
safety. No stopped-service-only substitution or reduction of the accepted
automatic update contract was implemented.

The architect separately owns service-level admission capability disposition.
All HUP/native/VM acceptance stays held pending that decision and affected
independent review. Owner0's dependent provider-entry fixture barrier may use
the committed unchanged adapter signature after lead release; it is not itself
admission proof. The lead should link this receipt from the current state and
include the exact bounded delta in its review packet.

No native/VM/product build, feature publication, history rewrite, deployment,
integration, reservation or session lifecycle action occurred. Deployment
approval remains withdrawn, integration unapproved and the session open.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
