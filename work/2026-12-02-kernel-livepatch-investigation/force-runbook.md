# Forced `.1` transition runbook

This is a break-glass procedure for one node at a time. It is valid only for
the production generation built from vpsAdminOS
`7019f933390d65284f5a1b0fc4ce51a35de6f55f` and Linux
`1dfea587406b7dd79973831d1677fb2418e5e9aa`. A force bypasses the kernel's
livepatch stack-safety proof. The boot remains degraded and unsupported even if
the manager later reports an active stack. The supported recovery is reboot
without further livepatches. Loading `.2` through `.5` is a separately approved,
unsupported exception.

Run the procedure locally as root on exactly one of
`node5.brq.vpsfree.cz` or `node25.prg.vpsfree.cz`. Do not run it in a host loop
or on both nodes at once. Use an existing incident terminal recorder because the
current manager does not preserve force provenance. The record must retain the
boot ID, module, receipt, both blocker snapshots, force time, approver, and the
stated exception.

## Stop conditions

Stop without forcing if any of these conditions applies:

- The deployed manager or kernel source identity is not the exact identity
  above, `uname -r` is not `6.12.113`, or immediate failover/fencing and reboot
  are not ready.
- New NFS mount, teardown, container shutdown, or reboot work has not been
  quiesced for the operation window.
- `live-patches load 1` returns anything other than the specifically verified
  assistance-declined exit described below. Exit 1 alone is not proof: it also
  covers usage, identity, collection, and operation failures.
- Status or either blocker snapshot is partial, truncated, inconsistent, has
  errors, contains an unexpected task, or changes identity, start time, stack,
  boot ID, module, direction, or global state between snapshots.
- The blocker record does not exactly match the incident-approved long-lived
  process: TGID 1609635 on node5 or TGID 2055110 on node25, with every reported
  blocking thread still pending in the `kernfs_drain` and `nfs_free_server`
  stack. This runbook has no fresh start-time/TID authority, so the operator
  must compare those fields with the approved incident record.
- The transition converges naturally before the force write. Do not write
  `force`; skip to the manager finalization command.

Never use `--yes`, signal a blocker, edit or delete a receipt, create an applied
marker, force a reverse transition, or continue after a failed later ordinal.

## 1. Start `.1` and establish the expected refusal

The manager holds `/run/lock/vpsadminos-livepatch` through its ordinary 60
one-second polls and any consent prompt. Do not force while an interactive
manager is waiting at that prompt. For a deterministic noninteractive decline,
run:

```bash
set +e
live-patches load 1 </dev/null
load_1_rc=$?
set -e
printf 'load_1_rc=%s\n' "$load_1_rc"
test "$load_1_rc" -eq 1
```

The expected result for this force path is exit 1 after the manager reports
that assistance was declined because stdin is not a TTY. An interactive
`live-patches load 1` instead waits without a timeout and keeps the lock; answer
`n` or EOF and wait for it to exit. Ctrl-C returns 130 and is not the expected
path. Any exit other than the specifically explained 1 is a stop. Exit 0 means
`.1` converged normally and must not be forced.

## 2. Lock, validate, and take two snapshots

The following block deliberately requires `jq` and `flock`; their absence is a
stop, not permission to parse names with a prefix or glob. It derives the actual
module only from a complete manager status row and permits only the exact
canonical or accepted `.1` variant.

```bash
set -Eeuo pipefail
test "$(id -u)" -eq 0
test "$(uname -r)" = 6.12.113
command -v live-patches >/dev/null
command -v jq >/dev/null
command -v flock >/dev/null

case "$(hostname -f)" in
  node5.brq.vpsfree.cz) expected_tgid=1609635 ;;
  node25.prg.vpsfree.cz) expected_tgid=2055110 ;;
  *) echo 'STOP: wrong node' >&2; exit 1 ;;
esac

canonical=lp_612113_1_c7a5b8bcc826
accepted=lp_612113_1_4e10860a4326
boot_id=$(cat /proc/sys/kernel/random/boot_id)
locked=0
unlock() {
  if test "$locked" -eq 1; then
    flock -u 9 || true
    exec 9>&-
    locked=0
  fi
}
trap unlock EXIT

exec 9>/run/lock/vpsadminos-livepatch
flock -w 5 -x 9 || { echo 'STOP: manager lock is still owned' >&2; exit 1; }
locked=1

status_json=$(live-patches status --json)
printf '%s\n' "$status_json"
module=$(printf '%s\n' "$status_json" | jq -er \
  --arg canonical "$canonical" --arg accepted "$accepted" '
  select(.schemaVersion == 1 and .kind == "status" and
         .complete == true and (.errors | length) == 0) |
  [.modules[] | select(.ordinal == 1 and .configured == true)] as $r |
  select(($r | length) == 1) | $r[0] |
  select(.present == true and .enabled == 1 and .transition == 1 and
         .replace == 0 and .state == "transitioning" and
         .canonicalModule == $canonical and
         ((.acceptedVariant == "canonical" and .module == $canonical) or
          (.acceptedVariant == "accepted" and .module == $accepted))) |
  .module')
case "$module" in
  "$canonical"|"$accepted") ;;
  *) echo 'STOP: unexpected module identity' >&2; exit 1 ;;
esac

receipt=/run/vpsadminos/livepatches/$module.operation.json
marker=/run/vpsadminos/livepatches/$module.applied-at
test -f "$receipt" && test ! -L "$receipt" && test ! -e "$marker"
receipt_json=$(cat "$receipt")
printf '%s\n' "$receipt_json"
printf '%s\n' "$receipt_json" | jq -e \
  --arg boot "$boot_id" --arg module "$module" --arg canonical "$canonical" '
  .schemaVersion == 1 and .bootId == $boot and .module == $module and
  .canonicalModule == $canonical and .ordinal == 1 and
  .publishedRelease == "6.12.113.1" and
  .predecessorRelease == "6.12.113" and
  .originalMarker == null and .direction == "load" and .goal == "active" and
  .origin == "load" and .phase == "pending"' >/dev/null

snapshot() {
  local data rc
  set +e
  data=$(live-patches blockers 1 --json)
  rc=$?
  set -e
  test "$rc" -eq 0 || return 1
  printf '%s\n' "$data" | jq -e \
    --arg boot "$boot_id" --arg module "$module" \
    --argjson tgid "$expected_tgid" '
    .schemaVersion == 1 and .kind == "blockers" and .ordinal == 1 and
    .module == $module and .bootId == $boot and .direction == "forward" and
    .pendingPatchState == 0 and .transitioning == true and
    .complete == true and .truncated == false and (.errors | length) == 0 and
    .before == {enabled:1, transition:1, replace:0, release:"6.12.113"} and
    .after == .before and
    (.processes | length) == 1 and .processes[0].tgid == $tgid and
    (.processes[0].threads | length) > 0 and
    all(.processes[0].threads[];
      .patchState == 0 and
      (.stack | any(test(
        "^\\[<[0-9A-Fa-f]+>\\][ \\t]+kernfs_drain\\+0x[0-9A-Fa-f]+/0x[0-9A-Fa-f]+([ \\t]+\\[[^]\\r\\n]+\\])?$"))) and
      (.stack | any(test(
        "^\\[<[0-9A-Fa-f]+>\\][ \\t]+nfs_free_server\\+0x[0-9A-Fa-f]+/0x[0-9A-Fa-f]+([ \\t]+\\[[^]\\r\\n]+\\])?$"))))' >/dev/null
  printf '%s\n' "$data"
}

blockers_1=$(snapshot) || { echo 'STOP: first blocker snapshot invalid' >&2; exit 1; }
printf 'blockers_1=%s\n' "$blockers_1"
sleep 15
blockers_2=$(snapshot) || { echo 'STOP: second blocker snapshot invalid' >&2; exit 1; }
printf 'blockers_2=%s\n' "$blockers_2"
test "$(printf '%s\n' "$blockers_1" | jq -Sc .)" = \
     "$(printf '%s\n' "$blockers_2" | jq -Sc .)" || {
  echo 'STOP: blocker snapshots changed' >&2
  exit 1
}
```

At this point, compare the snapshot TIDs, start times, and full stacks with the
approved incident record. Do not continue based only on the TGID and common
stack frames checked by the script.

## 3. Revalidate and force

Still under file descriptor 9's manager lock, repeat the status and receipt
checks above. Require the same `$boot_id` and `$module`. Then minimize the delay
from the second snapshot to this write:

```bash
test "$(cat /proc/sys/kernel/random/boot_id)" = "$boot_id"
status_recheck=$(live-patches status --json)
test "$status_recheck" = "$status_json"
receipt_recheck=$(cat "$receipt")
test "$receipt_recheck" = "$receipt_json"
test "$(cat /sys/kernel/livepatch/$module/enabled)" = 1
test "$(cat /sys/kernel/livepatch/$module/transition)" = 1
test "$(cat /sys/kernel/livepatch/$module/replace)" = 0
test -f "$receipt" && test ! -e "$marker"
date --utc --iso-8601=ns
printf '1\n' >"/sys/kernel/livepatch/$module/force"
date --utc --iso-8601=ns

converged=0
for attempt in $(seq 1 60); do
  if test "$(cat /sys/kernel/livepatch/$module/enabled)" = 1 &&
     test "$(cat /sys/kernel/livepatch/$module/transition)" = 0 &&
     test "$(cat /sys/kernel/livepatch/$module/replace)" = 0 &&
     test "$(uname -r)" = 6.12.113.1; then
    converged=1
    break
  fi
  sleep 1
done
test "$converged" -eq 1 || {
  echo 'STOP: forced transition did not reach the exact target' >&2
  exit 1
}

flock -u 9
exec 9>&-
locked=0
trap - EXIT
```

If `transition` changes to 0 before the force write, do not write `force`.
Release descriptor 9 and continue with the finalization command below. If any
post-force check fails, release the lock, preserve all evidence and stop. Do not
try another transition.

## 4. Resume the manager and finalize its receipt

Do not invoke the manager while descriptor 9 is locked because it needs the
same exclusive lock. After releasing it, the exact resume/finalization command
is:

```bash
set +e
live-patches load 1 </dev/null
finalize_1_rc=$?
set -e
printf 'finalize_1_rc=%s\n' "$finalize_1_rc"
test "$finalize_1_rc" -eq 0
```

Do not add `--yes`. The manager resumes the retained `direction=load`,
`goal=active`, `phase=pending` receipt, verifies the exact module, coverage,
owned link, `(enabled, transition, replace) = (1, 0, 0)`, and uname
`6.12.113.1`. It then creates the regular `.applied-at` marker and removes the
operation receipt. A nonzero exit is a stop; do not edit either file manually.

Verify finalization:

```bash
status_json=$(live-patches status --json)
printf '%s\n' "$status_json"
printf '%s\n' "$status_json" | jq -e --arg module "$module" '
  .schemaVersion == 1 and .kind == "status" and .complete == true and
  (.errors | length) == 0 and .currentRelease == "6.12.113.1" and
  .expectedRelease == "6.12.113.1" and
  ([.modules[] | select(.ordinal == 1 and .module == $module and
    .present == true and .enabled == 1 and .transition == 0 and
    .replace == 0 and .state == "active")] | length) == 1' >/dev/null
test "$(uname -r)" = 6.12.113.1
test -f "$marker" && test ! -L "$marker"
test ! -e "$receipt"
```

## 5. Separately authorized `.2` through `.5`

These are explicit one-at-a-time commands, not a bare aggregate `load`. Each
must return 0 and reach the exact active release before the next command. Never
use `--yes`. On any nonzero result, preserve the receipt, run read-only
`live-patches status --json` and `live-patches blockers N --json`, and stop.

```bash
live-patches load 2 </dev/null
test "$?" -eq 0
test "$(uname -r)" = 6.12.113.2
live-patches status --json

live-patches load 3 </dev/null
test "$?" -eq 0
test "$(uname -r)" = 6.12.113.3
live-patches status --json

live-patches load 4 </dev/null
test "$?" -eq 0
test "$(uname -r)" = 6.12.113.4
live-patches status --json

live-patches load 5 </dev/null
test "$?" -eq 0
test "$(uname -r)" = 6.12.113.5
live-patches status --json
```

For every status object, require schema 1, `complete=true`, no errors,
`currentRelease` and `expectedRelease` equal to the just-loaded release, and
every ordinal through that release present and active with `enabled=1`,
`transition=0`, and `replace=0`. Also require the just-loaded ordinal's regular
applied marker and no operation receipt before continuing. A printed JSON object
or status exit 0 alone does not establish those conditions.

## Source basis and limits

- vpsAdminOS `7019f933390d65284f5a1b0fc4ce51a35de6f55f`:
  `os/modules/services/livepatches/live_patches.py:298-365,1030-1229,
  1698-1930,1988-2085,2260-2406`,
  `os/modules/services/livepatches/default.nix:154-175,566-568`, and
  `os/modules/services/livepatches/live-patches.8.adoc`.
- Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`:
  `kernel/livepatch/core.c:423-449`,
  `kernel/livepatch/transition.c:177-207,443-523,648-692,719-751`, and
  `Documentation/livepatch/livepatch.rst:154-171,388-395`.

The manager's read-only status derives the exact canonical or accepted variant;
no module prefix is trusted. The manager lock prevents another manager mutation
but cannot freeze task creation or task state between the last snapshot and the
global force write. The two cited TGIDs and their start-time/TID authority were
not freshly observable from this investigation, so that comparison remains an
operator gate, not a conclusion of this runbook.
