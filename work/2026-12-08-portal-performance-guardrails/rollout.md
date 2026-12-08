# Portal performance guardrails rollout

Prepared, not yet deployed. Original user tracing and deployment authorization
continues; this batch has no integration approval.

Source lineage:
- runtime e75878269e58c8f006da393e5cac961cdec98bc9 (base afc4183f)
- workspace9627c7bf29386f7d66ecb5f0f034bdaa56c41ce2 (base a8c04378 plus
  tracking69e31e68c; one final runtime pin)
- configuration16c687aae154dd5d4559cc99aebf988cfc580f8c (base d1f0f6eb)
- extension39470c642bace7a09d25194aea30100575c5efe2 unchanged
- codex-web d69f424f00757c503f34ec54aab0aa118ec137e4 unchanged
- native /nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0

Current application /nix/store/5brs7nmpqvlhckvhfrgn72c4b9wl3zxq-dev-workspace-0.2.0,
profile350, portal2662024, native246026. System and system profile both
/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961.
Host configuration is unchanged; application-only ordinary profile switch.
Prior profile is retained for diagnosis; package selection recovery is forward-only.

Sequence: final review; CI application checks and session creation smoke; composed
workspace package build with owned GC root; fresh typed machine claim and verify;
ordinary switch from current selected package with exact session+claim environment;
health/root/session HTTP, native/naming model-list probes and native PID continuity;
multiple CPU windows plus20s perf. Keep machine claim held until deployed lineage
is integrated. No lifecycle action is authorized by delivery.

Baseline cpu-before-180s.json:144.28% (five-second range62.19–218.95%).
perf-before.txt:2293 samples; maintenance admission7.20%, strict decode6.93%,
GC15.83%, instruction reconciliation13.52%, receipt verification11.82%.
Input/workload not fixed; do not infer precise total saving from one before/after.

Pre-deployment read-only size check: current terminal schema2 operation is
189846 bytes, below1MiB retention bound. It has0 captured participants; other
retained fields account for its size. No live operation contents copied to
fixtures or output. The synthetic100-participant benchmark is cost evidence,
not an assertion that it reproduces the live record's exact topology.

Preflight probes: native11 models, naming1 model; portal health ok. Profile and
system paths above unchanged, native PID246026. Probe binary compiled from
copied read-only ListModels helper in the candidate's Nix shell (exit0).
Independent final review passed all lanes with no findings (review.md).
Fresh utility /root/guardrail_build_ci owns composed build and observation of
existing CI48135686240 attempt1; build-and-ci.log/ci-final.json are raw evidence.
The candidate root release condition is successful profile selection and verified
profile-root protection. Perf root release condition is completed after-profile
with compact report retained. No raw live record copied into session artifacts.

Build/CI passed. Candidate gx5aii4q0iwhadhgwkb4n9vyxz763d8v, deriver
gykmhadrvcvvhlxivznq6jfns69kj6cb, rooted at gcroots/candidate. Exact CI runtime
head e7587826 passed both active jobs in run48135686240 attempt1; extended jobs
skipped. Compose build used workspace9627c7bf. Claim request
c88f4e01-7aff-4a87-baae-d6c01a60d461 prepared. Workspace-host coordination acquire
is unsupported by selected CLI (exit2, no effect); installed guide's dev-session
coordination acquire is the correct path and its original request is in flight.

Switch command7403 waited on transition.lock. Read-only inspection identified
active auto-archive scan PID3804441 holding shared lock for>10min, traversing
session-observe/worktree-list reads. Existing pending reconcile3862930 also
waited for exclusive transition. Under standing administrative recovery,
stopped only workspace-auto-archive@vpsfree-cz.timer and scan service (stop exit0).
Timer was active+enabled. Restore after original switch completes; no lifecycle
journal or record changed, no session/native conversation stopped. Original
switch continues under original machine claim; no retry or alternate activation.

Original switch7403 exited0. Selected package gx5aii4q..., profile351, portal
PID3956430; native PID246026 preserved. Health/root/session HTTP200; native11
and naming1 model probes pass. Naming socket now naming-4246694229/app.sock.
Reset only stopped scan's systemd failed diagnostic; auto-archive timer active
and enabled again. No lifecycle state changed. Profile351 root protection
verified; extra candidate GC root now redundant and removed. Machine claim
remains held pending integration, no unresolved activation effects.
Two180-second process CPU windows follow; native sampling identity retained.

Post-deploy perf20s/99Hz captured3292 samples. Inclusive share:
maintenance admission3.65% (before7.20%), operation decoder3.04% (strict
before6.93%); remaining strict decode0.24%. GC12.76% (before15.83%),
instruction reconciliation17.04%, receipt verification12.88%. Workload is
variable; relative profile shares alone do not prove total process savings.
Raw symbol report perf-after.txt retained; owned perf recordings removed after
report export and tool completion, perf GC root released. CPU command64598
continues its two180s windows; read-only sampling, no native prompt mutations.

First post-deployment180s window:157.45% process CPU, five-second range
55.59–270.75%. Baseline144.28%; no reliable whole-service improvement established.
Targeted profile and fixture show reduced parsing work; workload variation and
other recurring reconciliation dominate total process figures. Second180s window
is still running in original session64598. System/profile unchanged from baseline.

Second post-deployment180s window: 136.51% CPU, range
57.99–208.56%. Both windows completed exit0 in command64598.
No reliable total CPU reduction: baseline144.28%, after157.45% and136.51%.
The measured maintenance path improved; further whole-service optimization
would need to address recurring instruction reconciliation and receipt checks.
Final health/native/naming probes still pass, native PID246026 unchanged, timer
active. All activation/sampling effects settled. Claim remains held pending
integration. Extra candidate/perf roots and large raw perf captures removed;
small build/check/measurement evidence retained for merge. Compiled read-only
probe removed after last use. No session archived, deleted or stopped.
