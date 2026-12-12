# Terminal-effect review remediation

Author: implementer2, retained Sol/xhigh/workspace_write. Session/environment
identity rechecked before work and matched the trusted binding. This is the
bounded author receipt for the first three Important findings in
[the frozen review report](observer-revision-review-report.md), not independent
review or native acceptance.

## Exact source

- Original frozen runtime: `1acfb443b8024eb9129519ca919f5257fc18bdbd`.
- Image classifier: `f81ca9932ce5c6eec972c6f84178f4aa85b8e345`.
- Owner1's independent VM fix `7d91fd45` is preserved between author commits.
- Terminal cleanup/private projection:
  `d240ecac0ce62d9591b592efea095088d791088a`.
- Runtime worktree and index clean after commit; no active author check remains.
  Both commits used ordinary temporary message files and `runtime-git.lock`.
  No declared hook framework was present; ordinary Git hooks were not bypassed.

The image commit changes only observation.go and observation_test.go. The
cleanup commit changes nine owned paths: observation.go, native.go,
native_effects.go, owner.go, terminal_statusless.go, owner_test.go,
current_terminal_effects_test.go, terminal_statusless_test.go and
docs/workspace-updates.md. It adds 706 lines and removes 31; 532 added lines are
tests. The lead applied the final writing pass directly to the guide paragraph,
and its exact bytes were included.

## Finding disposition and proof boundary

Finding 1: actual reducer → NativeAdapter → Controller.Renew regression first
reproduced both search and sleep refusals with a still-active source turn and
materialized completed history. The correction follows the lead-accepted
[design amendment](design.md#ready-amendment-exact-terminal-searchsleep-membership).
The existing private snapshot adds only `TerminalStatuslessDigests`, at most 512
sorted unique lowercase SHA-256 strings. One shared helper hashes the canonical
JSON array of domain tag, exact thread, exact turn and full completed item. It
recursively decodes with encoding/json UseNumber before marshaling, retaining
unknown fields, numeric values/spellings, array order and missing/null differences.
Object key order and whitespace do not matter. Transient item encoding is bounded
to 256KiB. No raw query/results or durable proof is added.

Only a matched start/completion in the continuously covered current turn stores
a digest on its existing observed item. Snapshot loss, gap, poison, turn change,
generation change, watch loss and typed normal close export no usable membership.
Overflow poisons coverage rather than truncating. Both producer and consumer
validate the projection; the complete private response plus newline stays within
64KiB or becomes a bounded refusal without proof.

VerifyWait obtains fresh observation before the first descendant cleanup. The
validated immutable set is used by both parent-history passes and selected-turn
cleanup, only for the exact parent's captured current turn. An exact full-item
match is required; duplicate statusless history identities refuse. A final fresh
snapshot must have the same set, generation and pending MCP identity, continuous
coverage/readiness and nondecreasing sequence. The existing owner/native binding
continues to be checked by private control and host identity checks. Old turns,
children, command exits and background cleanup retain their independent rules.

VerifyFinished separately passes the exact containing turn's already-proved
completed lifecycle to terminalNativeEffect, preserving original tool item,
server/tool, arguments, result and turn validation. It borrows no live membership
and changes no final-flush, Stop, Unknown or continuation rule.

Finding 2: only imageGeneration accepts the pinned stock start status
`in_progress`. Other effects retain `inProgress`; empty, unknown and the
invented image `inProgress` spelling refuse. A pending image still excludes
readiness, and genuine completion allows later-turn coverage. Provenance is
official rust-v0.164.0 image-generation/src/tool.rs:163–178,
ext/items/src/image_generation.rs:38–40 and protocol/v2/item.rs:417, inspected
read-only before the classifier commit. No native experiment supplied this proof.

Finding 3: VerifyFinished's duplicate unconditional command exitCode branch is
removed. The owning status-aware terminalNativeEffect rule still requires exit
codes for completed/failed commands and accepts declined/no-process without an
invented exit. Integrated wait→finish tests include the declined positive and an
unresolved background command negative.

All production terminalNativeEffect consumers are accounted for: observer
start/late-completion/normal-completion use explicit event lifecycle for shape
validation; the new digest helper validates full search/sleep shape; current
cleanup uses exact membership; parent historical turns and child histories retain
their completed-containing-turn evidence; VerifyFinished now passes its already
proved exact completion. The existing native_test fake remains test-only.

No client pin, new RPC/action, persisted schema, fixture, native version, settings,
HUP, recovery target, scheduling or cold-load change is included. Missing projection
is empty evidence; an older strict private reader may refuse the additive field.
Both fail closed. This initial private contract needs affected independent review.

## Verification

All Go checks ran through the repository Nix environment with child
DEV_SESSION_* variables removed and TMPDIR=/tmp.

- First integrated reproduction: failed as expected with
  `other-tool-effects-unresolved` for both stock types. Preserved at
  `/tmp/workspace-maintenance-current-effects-repro.{log,status}`. An earlier
  test fixture cwd/config mismatch is separately retained in the `-before`
  log/status; it was corrected in the fixture before the actual reproduction.
- Direct completed-source/declined checks passed before projection: 0.226s,
  `/tmp/workspace-maintenance-finished-effects.{log,status}`.
- First integrated projection/reducer batch passed: 1.128s,
  `/tmp/workspace-maintenance-membership-first.{log,status}`.
- Final exact source batch:
  `/tmp/workspace-maintenance-membership-quick.{sh,log,status}`, exit 0.
  Script SHA-256:
  `a0d43f6fa2072a936fa2e437a1b084811d5406dd28d76db070ef578506253616`;
  log SHA-256:
  `698624294a8c17f7aa945a18cf2a70943f927a91e3ec14488ca020cb97f0c677`.

The final script runs:

```sh
go -C portal test -mod=readonly ./internal/maintenance -count=1
go -C portal test -mod=readonly -race ./internal/maintenance -count=1
go -C portal test -mod=readonly -race ./internal/web ./cmd/workspace-portal \
  -run '^(TestActivityRetainJoinsReadersAndPreservesSameTail|TestPortalOwnerTailFollowsRealHTTPAndAllWriterJoins|TestRetainedOwnerBindsOperationGenerationAndSurvivesWorkerReplacement)$' \
  -count=1
git diff --check
```

Go package results: maintenance unit 3.435s; maintenance race 9.689s; web tail
race 1.232s; command owner HTTP/lifetime/replacement race 1.305s. gofmt and
whitespace passed. No total elapsed duration is claimed.

Coverage includes both stock types through both parent passes and selected-turn
cleanup; positive lease plus unobserved/pending/missing-start/reused/mismatched
identity/payload/type/turn, invented status, duplicate history, second-pass
mismatch/gap, final parent mismatch, final changed/missing set, generation,
sequence, pending-item and owner loss negatives. Independent background and
loaded-descendant refusals remain. Tests also cover full-payload/numeric identity,
512 overflow, invalidation/ordinary successor turn, exact envelope/newline bound,
malformed projection, maximum private Unix roundtrip and consumer refusal.
Completed-source search/sleep and declined/completed/failed command paths retain
exact-turn/result and missing-exit/background negatives.

## Remaining work and authorization

The lead owns the affected general/risk/architecture review assignment for the
new private projection. Original frozen review conclusions and evidence remain.
Source/unit success does not establish actual stock-native event/materialization
compatibility or production VM acceptance; those runs remain unexecuted and held.
No unaffected full Go/host repeat, native/VM/product build, publication,
deployment, integration, machine claim or lifecycle action was performed.
Deployment approval is withdrawn, integration is unapproved, and the session
remains open. The lead should link this receipt from the current state summary.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/
