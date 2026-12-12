# Held inter-session delivery investigation

Investigation complete on 2026-12-10 against deployed runtime
`e06f9fee3d02eb7ebdfdc8c441e7457ee1951c13`, profile359. No application change or
manual message, grant, hold or native execution mutation was made for this report.
The preceding provider-performance/display repair remains deployed and verified.

## Finding

This is a current-lead routing defect, not merely an unhelpful description of a
legitimate hold. The recipient portal reports active/unheld recovery, with an
idle current lead and completed last turn. The communication worker tests the
original lead's execution permission instead of the current bound lead.

- Sender: `2026-12-07-test-suite-performance`
- Recipient: `2026-12-05-kernel-build-toolchains`
- Active, unrevoked grant: `452dd0f05799a193b9981b4aa7181c7d`
- Held messages: `bb36aaee-0b48-4d03-8ad9-d0ad90b81bad` and
  `bb36aaee-0b48-4d03-8ad9-d0ad90b81bae`
- Stable recipient origin: `01a2435f-f20b-7140-8bca-3fc3ff0a5a18`
- Current lead: `01a24c73-0357-74d2-b06d-0c56f5e51728`

The recovery record matches the current native socket generation and retains the
stable origin. Its active_threads contains the current lead but excludes the
origin, correctly. Automatic recovery permission is enabled. Both current
transcript and activity name the current lead; it is idle, last turn completed,
with no user-input or approval wait. Ordinary details report recovery.state=active,
executionHeld=false and interactive=true.

`portal/internal/communication/native.go` stores the origin in Identity.Thread.
Native.Ready checks `recovery.Active(id.Thread, epoch)` and returns the generic
hold before reading activity. Native.Send also passes `m.To.Thread` directly.
Changing only the readiness check or wording therefore cannot complete delivery.
The code-level lead/caller resolver likewise compares native callers directly
with summary.Codex.ThreadID; current-child reply support needs assessment in the
same repair. That secondary issue was not reproduced with a live send.

The portal's normal recovery path already resolves current provider bindings.
The communication path does not. The recent shared provider performance change
did not edit communication routing and did not cause this mismatch. No exact
provider-switch timestamp is attributed by this investigation.

## Message integrity and recovery implications

Read-only public history and private metadata agree: both messages are held
with the reported detail. Neither has captured delivery options or a native
receipt. Their envelopes and original IDs remain stored; message content was
not copied into these records. The delivery path saves options before native
submission, so these records show no captured native submission. There is no
evidence of message loss. Both session manifests omit the sensitive marker;
raw source contents and message text were not retained.

A normal Resume of the already-active current lead does not make the obsolete
origin eligible and would not repair routing. Do not grant execution to the
origin, rewrite message/grant identities or resend with new IDs. The existing
worker retries held candidates; it will keep reaching the same wrong check
until the runtime is corrected.

## Required repair boundary

Keep stable grant/session identity separate from the current native delivery
route. Resolve and validate the current lead for readiness, actual sending and
native caller/reply authorization. Preserve captured delivery tuples and use the
existing provider-lineage receipt logic to avoid duplicate/retargeted uncertain
submissions. Merely rewriting Identity.Thread would invalidate the active grant
and cancel queued messages, so that is not an acceptable shortcut.

Replace collapsed hold messages with reasons that distinguish stopped runtime,
missing/invalid recovery permission, changed socket generation, a genuine current
lead hold, provider transition and user/approval wait. Include the supported
Resume, respond, wait or operator-recovery action as applicable, without implying
that every failure can be cleared by Resume. Retain all existing admission and
receipt safeguards and avoid repeated full-history work in readiness checks.

Acceptance should cover an active provider-forked lead receiving existing queued
messages, a reply from its current native identity, historical lead/member
refusal, genuine hold followed by authorized resumption, socket-generation
change, provider transition, and captured/uncertain receipt preservation.
Implementation, independent review, checks and deployment of this repair remain
outstanding; the investigation itself makes no claim that messages are delivered.
