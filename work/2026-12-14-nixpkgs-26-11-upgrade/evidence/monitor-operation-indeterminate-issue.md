# Native monitor start becomes permanently indeterminate

## Summary

A valid `local` operation submitted through
`mcp__team_reporting_current__monitor_operation` did not return a confirmed
registration. Every supported recovery path remains indeterminate: caller-scoped
`status`, an unchanged idempotent `start` retry, and `cancel` using the original
ID. The source command has never appeared locally, but the client cannot prove
that the registration was rejected and therefore cannot safely launch a
replacement without risking a delayed duplicate.

Suggested title:

> Native monitor start enters an unrecoverable indeterminate state; status and cancel cannot resolve the operation ID

Severity: high for exactly-once VM/build/test operations. This blocks work while
correctly preventing a duplicate launch.

## Environment

- Workspace: `/home/aither/workspace/ai/vpsfree.cz`
- Session: `2026-12-14-nixpkgs-26-11-upgrade`
- Exact native lead: `01a27a11-8c24-7672-9245-118e9e172b04`
- `dev-session current` consistently returns the exact session slug.
- Tool: `mcp__team_reporting_current__monitor_operation`
- First observed: 2026-12-15 around 23:50 UTC
- Reproduced after user Resume: 2026-12-16 07:24 UTC

## Operation

- ID/invocation ID: `d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8`
- Kind: `local`
- Revision: `e02a1879fc339124be27aecb5b87c5f15e1fe05d`
- CWD:
  `/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-nixpkgs-26-11-upgrade/evidence/K-corrected-provider-networking`
- Argv:

  ```json
  [
    "bash",
    "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-14-nixpkgs-26-11-upgrade/evidence/K-corrected-provider-networking/run-corrected-networking.sh"
  ]
  ```

The request used a fresh UUID, identical `id` and `source.invocationId`, absolute
argv/CWD, a bounded brief, cancellation scope, immutable input identity, and the
tested revision, matching the documented monitor request shape.

## Reproduction

1. From the exact current session lead, call `monitor_operation` with
   `action: "start"`, the operation above, and a valid `local` source.
2. Observe the response:

   ```json
   {
     "isError": true,
     "content": [{
       "type": "text",
       "text": "Monitor action was not confirmed. Inspect status and retry the unchanged start or report; do not launch another watcher or rerun the command."
     }]
   }
   ```

3. Call the documented lead status request with the original ID:

   ```json
   {"action":"status","id":"d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8"}
   ```

   It returns the same `isError:true` indeterminate response instead of an
   operation state. Selector-free `{"action":"status"}` also returns the same
   response, but that form is intended for the registered utility rather than
   the lead.
4. Retry `start` unchanged with the same ID. It returns the same response. This
   was repeated; no call produced a registration or launch receipt.
5. Attempt cancellation with the original ID. `{"action":"cancel","id":"…"}`
   also returns the same indeterminate response. Supplying the schema's
   `operationId` field instead returns `Invalid monitor operation request`.
6. Repeat lead status with the ID after more than seven hours and an explicit
   user Resume. The response remains unchanged.

The shell CLI cannot independently disambiguate the record:

```text
$ printf '%s\n' '{"action":"status","id":"d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8"}' |
    dev-session monitor status 2026-12-14-nixpkgs-26-11-upgrade \
      --as-is --request-stdin
error: monitor action requires an exact native caller and session binding
```

## Additional recovery diagnosis

A separate read-only recovery investigation found that this requested ID has
only a retained lock, while an older cancelled-unsent native operation still
consumes the single watcher slot. The admission/capacity path is therefore able
to prevent the start, but the same condition also prevents lead `status` and
`cancel` from returning the durable operation record needed for recovery. This
explains why the source command never appeared while the MCP action remained
indeterminate.

The monitor MCP implementation also confirms the intended request split:
lead status uses `action: "status"` plus `id`; selector-free status belongs to
the registered utility. Both paths currently fail in this affected state.

## Local effect reconciliation

Repeated read-only checks before and after Resume establish:

- `/tmp/os-test-kb-kvm-corrected-37d43a5-i0` is absent.
- No process matches the launcher or state path (apart from the transient
  `pgrep` command itself).
- No new attempt logs or exit-status receipt appeared.
- The prepared roots and input files remain unchanged.
- No VM, port reservation, or source command was launched by the client.

This strongly indicates that the command did not start, but it does not prove
that a durable registration or delayed native continuation cannot still exist.
The documented exactly-once policy therefore correctly forbids a replacement
watcher or direct launch.

## Expected behavior

One of these outcomes must be authoritative and durable:

1. `start` succeeds and returns the operation ID, `executionOwner: "native"`,
   selected utility identity, and launch receipt/state; or
2. `start` fails before submission and returns a definitive `not_registered`
   result that permits a new operation; or
3. `status` resolves the original ID/caller to registered, launching, running,
   terminal, cancelled, or definitively not found; or
4. `cancel` durably suppresses any unsent continuation and reports whether a
   command had already launched.

An acknowledgement timeout may remain an error, but subsequent status/cancel
must resolve whether the request crossed the submission boundary.

## Actual behavior

- `start`, `status`, and `cancel` all remain indeterminate.
- No durable receipt or explicit not-found result is available.
- The client cannot safely retry with a new operation ID.
- The local command appears unlaunched, yet exactly-once safety requires the
  work to remain blocked.

## Impact

This blocks the final corrected-provider KVM verification. The command is a
30–45 minute, resource-owning VM test with fixed ports and a single-attempt
contract. A duplicate delayed launch could contend for `/dev/kvm`, UDP 10000,
TCP 10022/10443/10122, state directories, and retained test resources.

## Requested fix

- Persist a submission ledger entry before or atomically with native dispatch.
- Do not apply new-watcher capacity admission to lead `status` or `cancel` for
  an existing operation; recovery reads must remain available when the slot is
  exhausted.
- Release the watcher-capacity slot when an operation is cancelled before its
  continuation is sent, or represent that retained state separately from an
  active watcher.
- Allow exact-lead status lookup by explicit operation ID in addition to
  caller-scoped status.
- Return a durable submission phase such as `not_submitted`, `registered`,
  `launching`, `launched`, `terminal`, or `cancelled`.
- Make same-ID `start` retries idempotently return the existing receipt or a
  definitive pre-submission failure.
- Make cancel of an unknown ID return an authoritative `not_found`; make cancel
  of a registered-but-unlaunched operation return `cancelled_before_launch`.
- Preserve whether native command launch occurred independently from result
  delivery to the lead.
- Document which of `id` or `operationId` is valid for cancel, or accept both
  consistently with the exposed schema.

## Review findings on the first recovery candidate

The first published recovery candidate was reviewed as the exact
`a6d1257d..4a404a35` range. Its configuration and workspace pins are
`9646d33e` and `08e8d32d6`. Independent high-risk review found two readiness
defects; do not roll out this candidate unchanged.

### Blocking: missing-ID cancellation is not owner-scoped

`portal/internal/monitoroperation/recovery.go:73-87` validates the caller as the
lead of its own session, but the missing-record path at lines 107-136 writes an
ID-only workspace-wide `.canceled` sidecar. Reservation readers in
`store.go:386-389` and `observer_service.go:143-146` honor that sidecar without
matching the prospective owner. A lead authorized for one session can therefore
cancel a known or mistargeted ID before another session reserves it, durably
fencing that other lead's delayed start.

Bind a missing-ID cancellation to the validated stable session incarnation and
exact lead scope. Under the existing ID lock, reservation may honor only a
revocation whose owner matches the prospective operation. Keep storage or
validation failures distinct from absence.

Focused regression: create two leads in one workspace. A foreign missing-ID
cancellation must not fence the intended lead's delayed native start; a
same-owner cancellation must still fence it after reopening durable state.
Exercise both native and direct-CI reservation readers.

### Important: lost pre-journal Revive Retry response is not adopted

The retry endpoint accepts the failed receipt and journal ID before a journal
exists (`portal/internal/web/server.go:3983-3991,4004-4033,4072-4076`). The
browser submits both identities in `portal/internal/web/static/app.js:5434-5441`,
but its transport-failure path at lines 5442-5450 skips receipt adoption unless
the previous failure already set `journalExpected`. The server can finish the
retry while the still-archived page reports failure and never reloads.

On transport failure, use the submitted receipt and journal identities to adopt
the retry independently of the previous `journalExpected` flag. Preserve the
existing unchanged-failure and changed-target handling.

Focused regression: start from a failed pre-journal receipt, drop the accepted
Retry response, and return the same journal as running then complete (or already
complete). Assert one current-page reload, no extra retry, and no adoption of a
different receipt or journal.

The four candidate commits are otherwise logically reviewable, with no obsolete
history, repeated dependency stream or migration. The retained focused Go,
archive and browser logs passed, but exact revised-head checks, package checks,
isolated native acceptance, composed-pin verification and safe rollback remain
required after remediation.

### Status of the first remediation

The owner folded the missing-ID owner-scope correction into monitor commit
`c9a0051d`, followed by repeat-archive `4eb7ea13` and revive-navigation
`9dc522b1`. Configuration pin `a1883465` and workspace pin `5c90e89d3` select
that exact runtime head. Focused cancellation, host and native checks passed.
This resolves the Blocking finding for its tested scope, but it does not resolve
the Important browser finding.

At exact `9dc522b1`, `retryRevive` still gates
`adoptLifecycleAfterRequestFailure` on the previous receipt's
`journalExpected`. A read-only reproduction with the exact shipped browser code,
fixture and packaged Node crossed omitted/false `journalExpected` with both a
running-then-complete status and an already-complete status after an accepted
Retry response became unreadable. All four cases made zero status reads, showed
`Revive failed`, scheduled no poll and never reloaded. Matching true controls
reloaded once. The existing browser test drops the initial Revive response, not
the accepted Retry response in this state.

The branch, dependent pins and rollout must remain held until the owner applies
the browser-only correction, the focused regression passes, corrected pins are
produced and the affected review lanes accept the result. No backend change is
needed: recovery must use the exact nonempty receipt and journal IDs submitted by
Retry, while retaining the existing kind/receipt/journal identity checks and
`target_changed` behavior.

The prepared owner patch is
`evidence/monitor-recovery-revive-fix/revive-retry.patch`, SHA-256
`dd028d31d19855d8a456c051ea389425acfd86ff5c4d9780a6db27addf42b422`.
It applies cleanly to exact `9dc522b1` and changes only `static/app.js` and
`read_cycle_browser_test.cjs`. The exact base failed all four omitted/false
pre-journal cases while preserving the true controls. The patch passed syntax,
all 64 read-cycle tests and the unit browser contract. It remains a private,
uncommitted handoff: the recovery owner must incorporate it, create corrected
history and pins, and obtain affected-lane review before rollout.

The owner incorporated the correction as runtime `27fb1af1`, configuration pin
`eb415222` and tracking-rebased workspace pin `dc1d43f4`. Mandatory follow-up by
the same reviewer found both original findings resolved and no new finding; the
final history remains four logical commits with no migration or repeated update
stream. Exact-head Check run `49751856448/1` passed. The final composed graph
built the aitherdev host and selected package
`4lbq3vvddj2v4mk3v47c0gzfivw38qss-dev-workspace-0.2.0`; all 14 native monitor
acceptance cases passed. These checks do not deploy the runtime. Integration,
activation and live recovery remain required before using the repaired path on
the original operation ID.

## Acceptance test

1. Inject a lost/timeout response after each submission phase.
2. Retry `start` with the same ID.
3. Query status from the same exact lead, both caller-scoped and by ID.
4. Cancel before launch and after launch.
5. Prove that exactly one source command can start and that the caller always
   obtains an authoritative state or definitive not-found result.
6. Restart/reconnect the portal and repeat status lookup to prove durability.
