# Monitor handoff forward port

The separate registered `dev-workspace-monitor-forward` worktree contains one
commit on branch `2026-12-14-nixpkgs-26-11-upgrade-monitor-forward`.

| Input | Exact identity |
| --- | --- |
| Registered worktree | `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-14-nixpkgs-26-11-upgrade/dev-workspace-monitor-forward` |
| Deployed parent | `582bfde1c132aee9333466712bd6f3bca0143a0a` |
| Clean successor | `570ec81be95797eedb480834cf7c8cd70bf5d05a` |
| Successor tree | `6ab36576bea08ee887f764cc5d68e05736c8cde0` |
| Reviewed original range | `27fb1af10869f7a4fb6aa174530854ba8447b34e..0b64af4681febe88d39007cbdad6372ec4249bdc` |
| Successor SDK | `2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb` |

Fresh SSH inspection confirmed that the deployed parent is available at
`origin/2026-12-11-snajpagent-portal-integration-managed`. Profile 383's
package `/nix/store/7q3m509d9zygmzfa3yy1xmp27j38nysq-dev-workspace-0.2.0`
uses derivation `jmdshmhn59a97aqx1qll15xdw7b5r9ci-dev-workspace-0.2.0.drv`
and source `mhffvr3wn4iqxqzl0wysq3j1bf3bx5ya-source` with NAR
`sha256-A3gVp99I+Lbg/IECLs4ouhsF+GCq0Dens90wuSdGWFU=`. The source's lock,
Go module and retained source validator match that parent. Running system
and system profile 383 agreed with the selected baseline.

[Complete commit](commit-history.txt) · [File list](final-files.txt) ·
[Full patch](forward-port.patch) · [Range comparison](range-diff.txt) ·
[SHA-256 manifest](review-evidence.sha256)

## Overlap and retained contracts

The same 27 paths change in both ranges. The 22 paths where the deployed
range had no intervening edits match the reviewed final blobs. On the five
overlapping paths:

- `monitoroperation/source.go` changes the receiptless branch of
  `StartSource` to strict assigned-utility reconciliation. The Pi preflight
  entry point `ValidateRetainedSourceReceipt` and its shared decoder keep
  the deployed implementations. A durable exact acceptance retains the
  original one-shot authorization under the source lock, revocation and
  prior-attempt checks. The cold predecessor proof never starts source.
- `cmd/workspace-portal/main.go` registers the proof child and passes
  its callback to the portal. The current registration, Snajpagent cold
  admission and internal Snajpagent creation composition remain in place.
- `internal/web/server.go` carries the new typed proof callback next to
  the existing Codex callbacks. Its newer configuration and routes remain.
- The session guide and portal reference retain the newer sections and add
  the reviewed launch, capacity and original-receipt instructions. The
  portal reference paragraph was rewrapped without changing those rules.

The fix only considers exact schema-4 predecessor receipt and revoked
bootstrap proofs in the appropriate passive or disposal path. The pass
per unresolved item runs one cancelable, synchronous SDK proof child within
the item deadline, joins it, and continues. Settled work starts zero proof
children. The parent owns the transaction and the retained disposition.

There are no new migrations, backfills, persisted schema versions, pin
updates or repeated dependency streams. The deployed manifests, database
migrations and package contracts remain in the base. The private parent/child
proof protocol uses the same executable for both endpoints. One commit
contains implementation, tests and explanations for the same handoff.
There is no intermediate or obsolete branch history.

The README already links the original owning guides. `docs/dev-sessions.md`
gives session leads the same-ID retry, cancellation and pending-capacity
rules. `docs/workspace-portal.md` is the maintainer reference for exact
identity and receipt recovery. `skills/dev-session-monitor/SKILL.md` carries
the operational guidance for leads and watchers. The deployment and
original-ID release remain in the initiative design record.

## Verification

Run the following from the registered worktree. Both private test launchers
use the flake's Go 1.26.6 and wrapped GCC, a disposable provider setup, local
module cache, `-mod=readonly` and the lock's SDK. The fixture-tool launcher
adds the declared Node, Git, Ruby and jq packages.

| Selection | Result |
| --- | --- |
| `go-check.sh -overlay red-overlay.json -run '^TestForwardPort' -count=1 -v ./internal/monitoroperation` on deployed 582bfde1 | Exit 1. Receiptless historical provider dispatched the harmless fixture child, which joined. Hidden revoked utility released the only slot |
| Same focused overlay on the successor sources | Both pass, 0.070s |
| `go-check.sh -count=1 ./internal/monitoroperation` | Pass, 17.162s |
| `go-check-fixture-tools.sh -run 'Test(ConfiguredMonitorHandoff|Monitor|.*Monitor.*|PiTeamPreflightNativeMonitorReceipts)' -count=1 ./internal/workspacecodex ./internal/web ./cmd/workspace-portal` | Pass, 0.235s / 13.461s / 7.764s |
| `go-check-fixture-tools.sh -tags live_switch_integration -run '^$' -count=1 ./cmd/workspace-portal` | Tagged compile pass, 0.063s, zero runtime tests |
| `go-check.sh -race -count=1 ./internal/monitoroperation` | Pass, 50.106s |
| Focused race selector above, SDK package | Pass, 1.753s |
| Same focused selector, corrected fixture-tool launcher with `-race`, Web and CLI only | Session 75595 joined, Go and capture exit 0, Web 22.643s and CLI 19.149s, empty stderr |

The first standalone red overlay compile used an unavailable successor
field and was corrected before the baseline behavior run. The first
focused quick and race attempts omitted the fixture tool executables
Node, Git and Ruby. Their logs are retained. The corrected checks replace
the affected Web and CLI results. Formatting and staged and committed
diff checks passed. The repository declares no commit-hook framework,
the bare clone contains only sample hooks and there is no hooks-path
override. The ordinary commit succeeded without a bypass.

## Independent review and subsequent gates

High risk covers persisted recovery evidence, provider authorization and
one-shot command effects. General, architecture, scope and
risk/compatibility lanes apply. The session roster includes independent
`reviewer0` at saved `gpt-6.2-sol`/`xhigh`. The lead owns assignment.

After review, pin the exact clean successor source and evaluate
`checks.x86_64-linux.package` from its committed flake. Record drv, output,
offline plan and fresh attempt root before the monitored package check.
The managed-native suite follows a joined green package check. Reuse the
test-only overlay design with the successor revision, independently
attested candidate package/CLI, exact SDK, native binary and profile-383
catalog bytes. Keep private candidate selection, one mismatch control,
18 suite cases with four marked cases first, exact source and receipt
assertions, fresh scratch, and joined teardown. The new derivations and
installed bytes still need to be established in the separately released
verification package. The prior 0b64af46 package and native results
establish only the prior head's behavior.

Publication, pin updates, rollout, live operation access and KVM are
outside this handoff. No long successor check has started.

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
