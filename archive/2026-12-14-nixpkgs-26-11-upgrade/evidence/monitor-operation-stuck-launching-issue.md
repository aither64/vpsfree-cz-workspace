# Native monitor operation remains `launching` with source `not_launched`

## Summary

After the monitor recovery runtime was deployed, a valid local operation was
accepted and durably registered, but it never handed off to the native utility.
The operation remained in `phase: launching` with
`sourceState: not_launched` for more than ten minutes and across repeated
authoritative status reads. No source process, state directory, VM, listener or
port reservation appeared.

Suggested title:

> Native monitor accepts local operation but remains stuck in `launching` / `not_launched`

Severity: high for exactly-once verification operations. The durable record
prevents a safe replacement while the requested command never starts.

## Environment

- Workspace: `/home/aither/workspace/ai/vpsfree.cz`
- Session: `2026-12-14-nixpkgs-26-11-upgrade`
- Root thread: `01a27502-945a-7b03-9f43-f487ac5eda01`
- Exact native lead: `01a27a11-8c24-7672-9245-118e9e172b04`
- Owner incarnation:
  `3853102a0d091c5b6016687c3956e00a04f3f1d56ad6dbabdb8f499ba0e6415e`
- Runtime schema: `4`
- Socket epoch:
  `8f3d3e6c-c527-42bd-aad9-bd1ef3fd7c3d:64769:18744488:1797253978:466741905`
- Selected monitor package:
  `/nix/store/4lbq3vvddj2v4mk3v47c0gzfivw38qss-dev-workspace-0.2.0`
- Tool: `mcp__team_reporting_current__monitor_operation`
- First registration: `2026-12-16T10:25:48.680715932Z`
- Latest confirmed unchanged: `2026-12-16T10:35:56Z`

## Operation

- ID and invocation ID: `91ae98d1-3853-488c-b6cb-9307f0d94958`
- Request digest:
  `0ab7c11c333d3c39e49accce8320e03ab5b8183f380fa2b70c94e5f580b51f75`
- Native utility project: `01a27e63-10fe-7a20-8117-93933effe3f1`
- Native utility thread: `01a27e63-1144-7ac1-9dad-57f14f30b8a6`
- Utility message ID: `957977cf563239ea080e5ed2a2874a40`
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

- Launcher SHA-256:
  `acca27e4de702bf32e2c1125328e050fa37e45d4cddda2f93dfbd0cbd14a95a0`

The source is a frozen single-attempt KVM verification. The operation used a
fresh UUID, identical operation and invocation IDs, absolute argv/CWD, immutable
input identity and the exact tested revision.

## Precondition and previous-operation reconciliation

Before registration, deployed monitor inventory did not contain the old
indeterminate operation `d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8`. Exact
cancellation of that ID returned authoritative:

```json
{
  "id": "d04fe1a2-31b7-4a44-93ac-8515a0ad4bb8",
  "phase": "not_found",
  "operations": null
}
```

The new operation was then submitted exactly once. The initial malformed start
attempt omitted `source.invocationId` and was rejected before submission as
`Invalid monitor start`; it created no operation. The corrected request above
was accepted once and returned `executionOwner: native`.

## Reproduction

1. As the exact lead, submit the operation above with `action: start`, matching
   `id` and `source.invocationId`.
2. Observe the successful durable acknowledgement. Its relevant fields are:

   ```json
   {
     "id": "91ae98d1-3853-488c-b6cb-9307f0d94958",
     "executionOwner": "native",
     "phase": "launching",
     "sourceState": "not_launched",
     "launch": {
       "state": "submitting",
       "createAttempted": true,
       "bootstrapAttempted": true
     },
     "events": []
   }
   ```

3. Use the supported caller-scoped `{"action":"status"}` request.
4. Repeat only bounded status reads over more than ten minutes. Every response
   retains:

   ```json
   {
     "phase": "launching",
     "sourceState": "not_launched"
   }
   ```

5. Confirm that the source command never appears locally. Do not invoke it
   directly and do not register a replacement operation.

## Expected behavior

After a successful durable `start` acknowledgement with
`executionOwner: native`, one of these must occur within a bounded handoff:

1. the utility invokes the frozen launcher exactly once and the operation moves
   to `launched`/running, then terminal; or
2. utility creation or message delivery fails authoritatively and the operation
   becomes terminal incomplete/cancelled, with source launch still false; or
3. an operator can durably cancel the registered-but-unlaunched operation and
   recover its watcher capacity.

The record must not remain indefinitely in `launching` while its source stays
`not_launched`.

## Actual behavior

- Durable registration succeeded.
- The selected native utility project, thread and message IDs were returned.
- `launch.state` stayed `submitting`.
- Operation phase stayed `launching`.
- Source state stayed `not_launched`.
- The events list stayed empty.
- No terminal or escalation report arrived.
- No source process or local test effects appeared.

## Local effect reconciliation

At `2026-12-16T10:35:56Z`:

- `/tmp/os-test-kb-kvm-corrected-37d43a5-i0` was absent.
- No process other than the inspection shell matched the launcher or state path;
  a PID-filtered follow-up reported `NO_MATCHING_PROCESS`.
- TCP ports `10022`, `10443` and `10122` had no listener.
- UDP port `10000` had no listener.
- The prepared locator and fixture roots remained intact.
- No direct invocation, retry, replacement watcher or cleanup was performed.

This proves that the source had not launched at the observation boundary. It
does not make a replacement safe while the durable operation remains capable of
a delayed handoff.

## Impact

This blocks the final corrected-provider KVM qualification. The command owns
VMs, fixed ports, a state directory and retained evidence for 30–45 minutes.
Starting it outside the durable record or with a replacement ID risks a delayed
duplicate launch and violates the one-attempt contract.

The session goal was marked blocked only after the same authoritative
`launching` / `not_launched` condition repeated for three consecutive goal
turns.

## Requested investigation and fix

1. Inspect native utility thread
   `01a27e63-1144-7ac1-9dad-57f14f30b8a6` and message
   `957977cf563239ea080e5ed2a2874a40` for creation, bootstrap and delivery
   outcome.
2. Determine why `launch.state: submitting` does not transition after both
   `createAttempted` and `bootstrapAttempted` are true.
3. Ensure a successfully registered utility either receives and executes the
   envelope once, or durably reports terminal incomplete without launching.
4. Add a bounded handoff timeout or recovery transition for a registered native
   utility that never starts its source.
5. Preserve exactly-once fencing: recovery must not allow a delayed original
   utility and a replacement to launch the same command.
6. Permit the owning lead to cancel a registered-but-unlaunched operation and
   receive authoritative `cancelled_before_launch` after the continuation is
   durably suppressed.
7. Release watcher capacity after that terminal cancellation or incomplete
   transition.
8. Add an acceptance case covering successful registration followed by lost or
   stalled utility-message handoff, including status, cancellation, reopen and
   proof that the source runs zero or one time, never twice.

## Acceptance criteria

- The exact operation above reaches either `launched` or an authoritative
  terminal unlaunched state.
- Status does not remain indefinitely at `launching` / `not_launched`.
- Cancellation of a stalled registered operation durably prevents later source
  execution and frees capacity.
- A same-ID recovery/reopen returns the retained authoritative state.
- A fresh operation can be admitted only after the original is terminal and
  cannot later launch.
- Automated coverage proves zero-or-one source execution across delayed
  bootstrap/message delivery and cancellation races.

