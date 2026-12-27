# Provider feasibility checkpoint

The deterministic provider checkpoint passed on upstream snajpagent `master`
at `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` and on the earlier plan pin
`1cb45b3babaa068cf8aba507ddd1a8508807423e`. A disposable prototype based on
`a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` proved a scoped Daybreak request through
native `/fallback` against an entitled-account fixture. The lead separately
verified live catalog and a one-word streamed turn on the configured codex-lb
using the exact master fixture binary and its ordinary API-key `/v1` route.
That gateway requires no native transport extension. Direct subscription live
acceptance remains open. [Upstream comparison](https://github.com/snajpa/snajpagent/compare/1cb45b3babaa068cf8aba507ddd1a8508807423e...a7c2d628845d19399bb57a7c02f04aa3ab2ee38c)

## Observed behavior

| Check | Evidence |
| --- | --- |
| Native availability fallback | Two owners used the same saved Codex login. For each, the gateway completed a tool request, the next call returned HTTP 503, and exactly one direct Codex Responses request used the subscription profile. The next tool continuation used the original gateway. The subscription request contained the completed primary tool result, and the next primary request contained the tool result produced during the fallback. Each journal recorded two tool starts, one fallback event and one completed turn. The primary selection survived resume. `/fallback off` survived a second resume. An explicit `/model` switch and restart preserved the selected provider in the same journal. |
| Enrollment, refresh and credential isolation | Each two-owner run made one synthetic CLI device enrollment and one concurrent refresh after expiring the synthetic stored token. The managed file was owner-private and bound to the exact official endpoint. The fixture checked the bearer, account header and route on every call in the cross-provider sequence. The gateway received its own bearer and no subscription account header. A custom-origin OAuth configuration was refused before any request. Journal decoding confirmed the synthetic tokens were absent. `login status` reported expiry without traffic. |
| Ordinary gateway routing | The `/v1` mock accepted `GET /gateway/v1/models` and streamed `POST /gateway/v1/responses`. The Codex-style mock used `/backend-api/codex/models?client_version=0.159.2` for catalog. A hypothetical gateway serving generation only at `/backend-api/codex/responses` rejected the stock API-key `/backend-api/codex/v1/responses`; the disposable opt-in changed only the generation path and retained gateway bearer and generic request shape. This counterexample explains the route seam. The lead's live `/v1` result makes it unnecessary for the configured gateway. |
| Daybreak and entitlement | The prototype fetched the authenticated subscription catalog for the request's account snapshot, matched the selected upstream model and effort, and sent the advertised Daybreak program on the fallback request. The fixture accepted generation only when the expected field was present, and verified its absence on all gateway calls. Missing advertisement, a different model, unsupported effort and an unentitled account stopped before subscription generation. A gateway authorization error sent no subscription request. A simulated subscription rejection produced a terminal error and no retry without the requested option. |

## Native change to carry into implementation

Use the current upstream `master` source as the native base and record its full
revision. The four commits after the plan pin modify active-goal quota recovery,
compaction and the corresponding tests and docs. They leave the provider HTTP
routing, credential handling and catalog decoder used here unchanged. Both
unmodified builds passed the same availability test. The quota changes stay
outside this checkpoint's availability condition.
[Comparison](https://github.com/snajpa/snajpagent/compare/1cb45b3babaa068cf8aba507ddd1a8508807423e...a7c2d628845d19399bb57a7c02f04aa3ab2ee38c)

Keep one managed opt-in on the direct subscription fallback profile. Admission
should require an ordinary availability failure. The prototype used HTTP 502,
503 or 504 for that profile, excluded the existing policy classification and
exercised HTTP 503. Confirm the direct account's advertisement for the exact
model and effort. Add the option before the native request digest is measured
and limit it to the admitted fallback call. Use native turn and fallback state
for return to primary. Keep local readiness, advertised support, submitted
option, server acceptance and independently observed serving treatment distinct.
Catalog advertisement and HTTP success do not establish independently reported
serving treatment. Surface unsupported or rejected settings and preserve the
failure if the service declines the selected option.
[Fallback admission and journal](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/app.c#L5247-L5281)
[Model catalog normalization](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/provider.c#L1094-L1151)
[Codex request contract](https://github.com/openai/codex/blob/8703d32bd0ea5cf26768859a3dd476df906ba053/codex-rs/codex-api/src/common.rs#L297-L313)

The prototype fetched the catalog immediately with the same credential snapshot
to prove account provenance without relying on the existing endpoint-only model
cache. It added one catalog request per admitted Daybreak fallback. The portal
status and durable effective-state reporting are implementation work. The probe
exercised the fixture accepting or rejecting the submitted option and did not
establish a production response field for effective treatment. Preserve the
same account binding and visible failure contract if implementation uses an
existing explicitly refreshed capability snapshot. Keep the hypothetical
unversioned gateway opt-in out of the selected implementation.
[Current cache lookup](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/model_cache.c#L680-L689)

## Reproduction and limits

The source, local patch, harness, binaries and logs are in the private disposable
folder `/tmp/snajpagent-provider-feasibility.R4aKhjYT`. The patch is retained for
review of this checkpoint. No source was installed, committed or published.
No live credentials or provider calls were used in this package. The harness
used empty inherited environment, synthetic OAuth exchanges, a synthetic
bearer file, loopback destinations and temporary state. It exercised an ordinary
availability failure and explicit authorization rejection. The registered
fixture `1639e832-74ac-4f06-8d46-b24073de061c` reached `retired`/`stopped` after
the tests. Temporary per-run owner stores were removed by the harness. No Nix
outputs require a retained GC root for this evidence because the executed local
commands and binaries have finished and the files serve only as receipts.

| Source or build | SHA-256 |
| --- | --- |
| `source.tar.gz` at `1cb45b3babaa068cf8aba507ddd1a8508807423e` | `763652dd5291da4b97f2edac1af3accf3ad7d44e216919b6946e32c98a911884` |
| `master.tar.gz` at `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c` | `b01f5af1683403efc0a8c7bc42a0b5cbe610086eb67f4f21b3352f61e20d8369` |
| `snajpagent-baseline` | `c1acb3a2eaf71da5157752eeec113b2cbb028ebdb7afbfbcaef8ed72b172aefe` |
| `snajpagent-master` | `a414ff61e3aaa2cd103b71c29ed7e0132fd3dbca47fb45a4de0bda8eb719d1a0` |
| `snajpagent-master-prototype` | `dc3c264e5a1702477667c36a7bded75daa24613cf9ca7d27848f63c9eda394ae` |
| `provider-prototype.patch` | `ab9b5169719ed7125feaf75c4fafda5392120f48662a8e3d4f638a5df6f285c7` |

The baseline command was `bash ../build-baseline-vm.sh` in `src/`. The command
`bash ./build-master-batch.sh` from the disposable directory built the unmodified
and prototype master binaries. Both builds exited zero. The scripts use the
locked nixpkgs input `dd3cfcafd3168dacca0c76edcb40f60247041ade` and the repository's
patched libvterm recipe. They build `tests/snajpagent-transport` with `WITH_VM=1`,
`WITH_AV=0`, `WITH_PDF=0`, `WITH_OFFICE_COMMANDS=0`, `-O0` and a fixture-only
`BUILD_VERSION`. `tests/test_store`, built with the same options on the older
pin, decoded journals on both pins. Initial build attempts exposed the archive's
missing Git-derived version and an upstream `WITH_VM=0` undefined reference
(`snag_view_conversation_read`). The VM-enabled build used the published source
without changes. Early harness attempts exposed a prompt-template requirement,
terminal repaint between text fragments and a missing journal reader. The final
harness fixed these and kept all product assertions.

From that disposable directory, the test command was
`env -i PATH=/run/current-system/sw/bin LC_ALL=C.UTF-8 PYTHONPATH="$PWD/src/tests" "$provider_python" probe-provider.py ./snajpagent-$target "$suite"`,
where `provider_python=$(command -v python3)`. Targets were `baseline`, `master`
and `master-prototype` with suites `baseline`, `baseline` and `prototype`
respectively. All three commands exited zero. The logs are
`probe-verified-baseline.log`, `probe-verified-master.log` and
`probe-verified-master-prototype.log`. The fixture served only `127.0.0.1` and
was launched by `dev-session service run`. These are focused transport checks.
The full upstream test suite, release builds, portal integration and rollout
remain outside this checkpoint.

## Live direct subscription acceptance

The account holder must enable device login as appropriate and approve one CLI
device enrollment in the intended managed workspace context. The workspace
operator needs to select the authorized account, model and effort and authorize
a harmless live capability probe. No secret values belong in this evidence.
Use the enrolled client's authenticated catalog to verify advertised access at
the exact selection, then require a harmless Responses request with the option
accepted and capture effective-treatment evidence if the service exposes it.
Keep the injected HTTP 503 and fallback choreography in the local fixture. If
the account, model or effort does not advertise suitable access or the live
request declines it, the Daybreak live checkpoint remains open.

## Installed synthetic provider acceptance, December 16

The one authorized isolated guest on private test head
`be79097f578182dbdb7b9e076adf80fb3603e707` (tree
`b27cf0aff715a0090e4d5a8ecb4c1a2d54d3546f`) used the qualified
`9d3ef4e6` app and 85447 observer, native `a78fe113`, shared `2fb88e14`,
and the retained kernel, modules and Gixy. The launch matched the reviewed
101,318-byte script, zero VLANs and 3,600-second limit. The actual work matched
all 30 approved fixture jobs, with zero fetches and zero unplanned jobs.
[Reviewed source and plan](/tmp/s5-provider-acceptance-review.6T1uGfl2/result.md)

Command `14604` ran from 02:40:06 to 02:42:35 UTC on December 16, 2026
and joined with exit 1. The workspace portal service and socket were ready.
The first failed assertion was nginx startup. The generated synthetic
`auth.openai.com` and `chatgpt.com` loopback hosts had TLS listeners but
omitted the certificate and key directives, so nginx rejected its configuration
before synthetic enrollment or any provider turns. Fallback, automatic return
and exact same-owner portal and CLI history remain untested by this run.
The separate live approval remains unspent.

The narrow candidate correction is to enable TLS at the fixture virtual-host
level with `onlySSL = true` so NixOS emits the existing synthetic certificate
and key for each explicit loopback listener. A fresh review should check both
rendered server blocks before any later run. This attempt ended without a retry
or a source change.

QEMU cleanup took 0.37 seconds and all six owned processes were absent on
readback. The derivation root remains registered at
`gcroots/provider-acceptance-be79097f.nAfRN7jp/guest.drv` for diagnosis.
The failed guest output is an empty unregistered directory. There is no
successful result or output link. The app, observer, native, kernel, Gixy,
prior evidence and rollback roots remain retained. This attempt retired zero
owned links and zero allocated regular-file bytes.
[Terminal readback](/tmp/s5-provider-acceptance-review.6T1uGfl2/installed-run.qND6zplI/terminal.verified)

### TLS fixture correction prepared for review

Private head `70efe4f7a5dd9fd3dccf1a992d828ed61604659f` adds
`onlySSL = true` to the two synthetic nginx hosts. The actual generated
config now carries the existing cert and key on both unchanged loopback
listeners. The full config passed Gixy. The old blocks failed and the new
blocks passed the pinned nginx check in an isolated network namespace.
Both synthetic names passed certificate validation. Scoped CLI and worker
CA wiring and unchanged declarations matched across all stages, and the
existing mock handler accepted the in-memory issuer and fallback exchanges.
The revised guest has a 20-job offline plan with zero fetches. Its derivation
and checked nginx config are rooted. The installed acceptance still needs
a guest. [Correction and proof](/tmp/s5-provider-acceptance-tls.Ds8eNwuL/result.md)

### Corrected guest prelaunch readback

After Aitherdev's scheduled pressure collection finished, command `43194`
joined the offline guard at 03:03:39 UTC on December 16. The exact reviewed
20 jobs were still in the plan. Eight additional ordinary fixture outputs
had disappeared. Their exact derivations were part of the original
`14604` build and remain in the corrected guest's dependency graph. They
cover the fixture declaration, browser and guest scripts, four generated
hosts files, and the fixture worker unit. All eight outputs were absent
on targeted validity checks. The expanded plan had zero fetches, protected
rebuilds or new job family. No guest or builder started.
[Verified plan difference](/tmp/s5-provider-acceptance-tls.Ds8eNwuL/installed-run.ofQBu6CD/expanded-plan.verified)
[Exact output identities](/tmp/s5-provider-acceptance-tls.Ds8eNwuL/installed-run.ofQBu6CD/evicted-fixture-outputs)

The lead accepted that exact 28-job set under `cf9634fa`, with the same
source, render and one-guest limit. Implementer0 holds the physical slot for
their focused checks until their direct terminal handoff.

### Corrected installed guest result

The one corrected guest on `70efe4f7a5dd9fd3dccf1a992d828ed61604659f`
ran under active-parent command `89833` from 03:09:20 to 03:14:06 UTC
on December 16 and joined with exit 1. Its actual work matched the approved
28-job plan with zero fetches or unplanned jobs. Nginx started and the
registered HTTPS smoke passed. The first failed check was clause 18 of the
drain guard before the initial-to-schema-3-read change. It identified a
UID 1000 process with `workspace-portal` in its scanned command-line fields.
The portal unit itself read masked and inactive. The recovery guard refused
the same PID. Its role and cgroup remain unverified.

The run reached neither read provisioning nor synthetic CLI enrollment,
fallback, automatic return or protected history. QEMU cleanup took
0.56 seconds. All six owned processes were absent and the physical slot was
released directly. The failed output path is an empty unregistered directory.
The corrected configuration and derivation roots and all earlier qualification,
failure and rollback evidence remain retained. No owned root links or
allocated regular-file bytes were retired. The separate live approval remains
unspent. [Terminal readback](/tmp/s5-provider-acceptance-tls.Ds8eNwuL/installed-expanded.7z4ERRMA/terminal.verified)

The Team fixture that passed its initial drain uses the same writer
scanner and verifies exact custody for the installed saved-scope reader.
The provider fixture lacks the reader entry. Its selected app ships the
unit and this run logged it starting and restarting. That difference makes
the saved-scope reader the likely source of the refusal, pending exact PID
attribution. [Drain comparison](/tmp/s5-provider-acceptance-tls.Ds8eNwuL/installed-expanded.7z4ERRMA/drain-comparison.md)

### Saved-scope custody correction prepared for review

Private head `44be114caf98b9c662a6966b00fe23e2ea80c217` reuses the
reviewed saved-scope handling from the installed Team and same-app Fork
cuts. When the selected app ships the reader, the fixture retains its
exact process, unit, socket and enablement across the existing cutover
guards. The original process list refused the modeled reader. The
reviewed list admitted it through the same scanner and still rejected
an unrelated writer and the identity, restart and socket negatives.

Both rendered declaration transitions pass. The original TLS, runtime
picks, generations, assertions and deadline are preserved. The revised
render has 102,585 bytes and the dry plan lists 28 fixture jobs with zero
fetches or new families. This round stopped at offline verification.
[Review packet](/tmp/s5-provider-acceptance-saved-scope.mUNQ5LB5/result.md)

### Saved-scope corrected installed guest result

The one guest on `44be114caf98b9c662a6966b00fe23e2ea80c217` ran under
command `58412` from 03:51:11 to 04:04:20 UTC on December 16 and joined
exit 1. Its actual work matched all 28 reviewed jobs with zero fetches or
additions. Registered HTTPS and both guarded cuts passed. The synthetic CLI
reported success after the three expected issuer exchanges. The next check
failed because `codex.chatgpt.json` was absent from the managed auth
directory. The native enrollment validator and all provider turns remained
unreached.

The selected native `a78fe113` reuses a method-specific auth filename when
it already exists. Its login writer otherwise resolves the legacy
`codex.json` basename, which the managed enrollment validator also accepts
through the same resolver. The fixture asserted the method-specific basename
after using a freshly empty auth directory. This source mismatch explains
the missing expected file. The actual written basename was not observed
directly. A separately reviewed fixture correction could check the
ordinary empty-directory login name while keeping the native validator,
ownership, mode, enrollment digest and provider assertions.

QEMU cleanup took 0.52 seconds and all owned processes were absent. The
physical slot went to implementer0 for their separate offline check. The
invalid guest output has no result registration or output link. Its two
partial provisioning receipts remain in place. The approved guest
derivation and required earlier inputs, roots and recovery refs were
retained. Zero owned root links and zero allocated regular-file bytes
were retired. This attempt made no further source change and left the live
approval unspent.
[Terminal readback](/tmp/s5-provider-acceptance-saved-scope.mUNQ5LB5/installed-run.BmiDoBbM/terminal.verified)

### Fresh CLI enrollment filename correction prepared for review

Private head `437b25b544df76f27d17c354d5cc1dfd524b9e5a` expects
`codex.json` after the one synthetic CLI login into the empty managed
directory. It retains the native validator and checks the same private
regular file and digest after each provider turn and CLI readback.
The modeled original check failed on the wrong basename. The exact
pinned native helper accepted the corrected synthetic layout and held
on the selected negative controls. The rendered worker path, TLS,
provider profiles and existing parity assertions match the previous
selection. The revised 103,015-byte script has a guarded offline
28-job plan with zero fetches or new job families. The installed
provider acceptance remains open. [Review packet](/tmp/s5-provider-acceptance-auth-path.AJyHKzfW/result.md)

### Exact receipt corrected installed guest result

The one guest on `55dad8d35fef98d168d18cde8b2a416856cc1994` ran under
command `24710` from 04:33:46 to 04:48:53 UTC on December 16 and joined
exit 1. Its actual work matched all 28 reviewed fixture jobs, with zero
fetches, additions or cached omissions. Registered HTTPS, both guarded
cutovers and the single synthetic CLI enrollment passed. The fresh
`codex.json` check and the managed native enrollment validator both
completed.

Protected New reached one ready owner with the initial input proved.
Its initial traffic recorded six mock refusals and zero successful
Responses, with three catalog reads and one usage read. The protected
History read served HTTP 503 and creation failed before any fallback or
return Send. The bounded failure snapshot did not retain the exact
refusal category. Its allowlist omits the provider-specific categories.
The fallback, automatic return, exact Send receipt retention and CLI
history assertions remained unreached.

QEMU cleanup took 0.64 seconds and all six owned processes were absent.
Implementers 0 and 3 received the physical terminal handoff. The failed
guest output remains unregistered, with two partial provisioning
receipts and no result link. The corrected guest derivation and all
earlier inputs, results and recovery roots remain retained. No owned
root links or allocated regular-file bytes were retired. The live
approval remains unspent.
[Terminal readback](/tmp/s5-provider-acceptance-receipts.110pwBb8/installed-run.7EcobVu5/terminal.verified)

### Provider mock refusal and fixed pilot applicability

The native direct-turn wire includes a host-generated timing row before
each operator prompt. The provider mock removed framed host snapshots
only, then compared its whole user-role array with the three prompts.
The exact handler refused the source-shaped first request before
model validation or the intended 503. With only the exact timing/prompt
pairs recognized, the in-memory issuer, gateway, 503, subscription
Daybreak and return sequence passed. Negative shapes and crossed
credentials still refused. The historical refusal category from
`24710` remains unavailable.

The fixed pilot uses the same native binary and source with a distinct site
portal binary. Its fixed declarations carry no selection menu or fallback,
and the ordinary fixed gateway receiver in `85447` tolerated the native
timing preface. The mock mismatch adds no fixed-pilot blocker. The installed
two-provider sequence and protected receipts remain open. No source or
site change was made. [Trace and readback](/tmp/s5-provider-acceptance-projection.71R0TjhV/result.md)

### Provider timing corrected installed guest result

The single guest on `f0cae08467b9978942ac2a939ef78a1b51f3679a` ran
under active-parent command `59098` from 05:18:32 to 05:36:59 UTC on
December 16 and joined exit 1. Its fresh 103,529-byte script, 3,600-second
guard, restricted network and 28-job offline plan matched review
`01a27d43`. All 28 jobs ran with zero fetches or unplanned jobs. QEMU
cleanup took 0.62 seconds and all owned processes were absent.

Registered HTTPS, both guarded cutovers and the single synthetic CLI
enrollment passed. The same protected owner completed the initial gateway
turn, the availability 503 and Daybreak low subscription fallback, and
the automatic gateway return. Ordered protected portal rows, both exact
Send receipts and the unchanged enrollment file passed up to CLI attach.
The failure snapshot recorded three successful Responses and zero mock
refusals.

The first failed boundary was the same-owner attach readiness check at
rendered line 1892. The STATUS witness authenticated the original terminal
peer and received a valid detached state during the polls. The successful
tmux launch did not establish an attached CLI. The readiness predicate
short-circuited pane capture and footer comparison, so the specific startup
reason was unavailable. Exact CLI history, ordinary detach and receipt
retention across attach and detach remain open. The prepared fixed portal
first hop has no mounted CLI or subscription step. This run adds no
blocker for that scope and contributes no mounted CLI readiness evidence.
The earlier provider mock failure remains recorded above. The live
approval remains unspent.

The failed output is unregistered, with two partial files totaling 8,192
allocated bytes and no result link. The exact guest derivation and all
trial, rollback and prior comparison inputs remain rooted. Four scratch
files were retained because the local FD scan could not verify every
consumer. Retired zero owned links and zero allocated bytes. No store
reclaim was measured. [Terminal receipt](/tmp/s5-provider-acceptance-timing.3rFpytW4/installed-run.SUAMs6AO/terminal.verified)
[Review packet](/tmp/s5-provider-acceptance-timing.3rFpytW4/result.md)

### CLI attach boundary after 59098

The closest passing managed CLI is A/B `1461` on app `1d1b3b2c`
and the same native `a78fe113`. Its user-systemd helper forked a 32×132
foreground PTY, forced `TERM=xterm-256color`, and executed the selected
app's `bin/dev-session --workspace fixture attach <slug> --as-is`.
It saw the banner and authenticated attached STATUS after 11.65 seconds,
then sent `/s d`, checked CLI exit 0 and saw detached STATUS after
1.27 seconds. The older `d9615ea5` guest additionally proved exact CLI
and Web rows through detach on an earlier native. [Passing managed attach](/tmp/sj-paired-final.GUGza9/settings-c.rr315KPu/observer-1d1b3b2c.SEvSRwyV/registered.xJnTZbyc/ab.build.log:12999)
[Older end-to-end pass](state.md:3818)

In `59098` the same public argument form instead ran under a detached
132×32 tmux pane as developer, with explicit `HOME` and `XDG_RUNTIME_DIR`
and no explicit terminal or locale override. Both guests selected their
matching profile and registered `fixture` to the same absolute root.
The selected app's terminal marker and original Ready owner passed the
outer checks. The Ruby attach and Go admission paths match the A/B cut.
The wrapper now adds a saved-Archive flag and extends the same registry
argument to other commands. The attach still resolves the explicit
registry selector and checks the live selected app, owned shared
transition FD, registration, schema-3 declaration and provisioned store,
Ready lead receipt and original host, worker and terminal peer. The
single-lead CLI needs neither a Web session grant nor Team/IRC opt-in.
A store-path command on a mismatched user profile or under a different
owner would refuse by design. Neither mismatch was demonstrated here.
[Failed launcher and probe](/tmp/s5-provider-acceptance-timing.3rFpytW4/runtime-test-script:1879)
[Source comparison](/tmp/s5-provider-cli-diagnosis.0wFHeGE0/source-comparison.log)

The authenticated witness proves detached at the sampled times. Its
failure short-circuited pane capture and footer comparison. The retained
record lacks the CLI child's exit or signal, whether it was still in
admission, its effective selector/profile/TTY/locale readback, and any
allowlisted wrapper, Go or native FD 3 milestone or startup error. The
20-second fixture wait ends before the Go admission ceiling of 30 seconds,
so elapsed time alone cannot select a cause. The existing diagnostic PTY
stub check classified Ruby exec, host readiness, native busy, a signaled
exit and an unclassified exit while suppressing the viewport canary. That
control verifies how to retain the missing witness. It does not explain
this guest's outcome. [Bounded offline control](/tmp/s5-provider-cli-diagnosis.0wFHeGE0/early-exit.log)

The prepared fixed portal first hop never invokes mounted CLI. A later
site CLI operation would still need the same owner and selected package,
accepted declaration and original receipt, and an eligible interactive
terminal. The guest evidence does not establish that the site operator
would hit the same failure or justify a product correction. If diagnostics
are allocated later, reuse the existing PTY exit and allowlist projection in
the private fixture and retain the startup witness independently of the
STATUS/History predicate. Preserve the deadlines, same-peer proof, exact
rows, receipts and detach. No guest, package build, service or live action
was taken. [Prepared fixed pilot](first-use-operator-preflight.md#fixed-lead-trial)

### Foreground PTY installed provider result

The single guest on `155a3cc8a9496583f7137416ea1498ee80ff852e`, reviewed
in `01a27d78`, launched under active-parent command `61623` at 06:18:58 UTC
and joined exit 1 at 06:37:19 UTC on December 16. The exact 101,942-byte
script, restricted network, zero VLANs and 3,600-second limit matched
review. All 28 planned jobs ran with zero fetches or unplanned jobs. An
earlier prelaunch guard stopped on ambient pressure GC before any guest
or realization. The one actual invocation followed the collector's
verified clean exit and fresh matching render and plan.

Registered HTTPS, both guarded cuts and one synthetic enrollment passed.
One original owner completed the gateway turn, deliberate 503, Daybreak
low subscription and automatic gateway return. Ordered protected portal
rows, both exact Send receipts and unchanged enrollment passed up to CLI
attach. The safe snapshot recorded three Responses and zero refusals.

The foreground launcher reached the installed Ruby and Go entries and
exact native FD 3. The helper authenticated attached STATUS from the
original UID/PID before requesting `/history 3`. The first failure came
after a history-shaped footer, when strict projection or digest equality
rejected the capture. The closed `history-mismatch` category does not
identify the failing count, frame, role, text or digest. The driver timed
out on its ready marker. No CLI parity, normal `/s d` exit or cross-detach
receipt proof was reached. The prepared fixed portal first hop excludes
this CLI path. The earlier tmux cause remains unclassified.

QEMU cleanup took 0.60 seconds. All six owned processes were absent and
the host profile matched launch. The output is unregistered, with two
partial files totaling 8,192 allocated bytes and no result link. The exact
derivation and prior trial, rollback and recovery inputs stay rooted.
Retired six byte-identical duplicate regular render files totaling 434,176
allocated bytes and zero root links. No store reclaim is attributed to
this cleanup. No guest retry or live approval was used.
[Terminal receipt](/tmp/s5-provider-acceptance-pty.oXnrWQ7W/installed-run.E6ju7Pqi/terminal.verified)
[Review packet](/tmp/s5-provider-acceptance-pty.oXnrWQ7W/result.md)

### 61623 CLI History diagnosis

The `155a3cc8` predicate matched all six masked role/text rows on the
exact `a78fe113` native PTY with a seeded journal. Each seeded turn had one
cycle and one final assistant item. The real client rendered the assistant
label and Markdown bullet in the accepted layout. The existing controls
rejected extra rows, changed text and unexpected terminal framing. A
disposable extension matched the same baseline but timed out before it
observed a local model-selection acknowledgement. The extension adds no
parity evidence for a live transition. [Pinned viewport controls](/tmp/s5-provider-acceptance-pty.oXnrWQ7W/viewport-controls.log)
[Disposable model-selection check](/tmp/s5-provider-61623-diagnosis.FUnsfBnT/live-model-control-corrected.log)

In the native source, CLI History reads `turn_started.text` and folds
assistant and refusal items, including `response_failed.partial_public`.
The protected portal page instead uses the protected item projection and
`input_received` identities. Automatic fallback is turn-local. Its
admission excludes streamed items and partial output from the initial
failure. CLI History skips the fallback and model-selection events. The
seeded journal leaves the actual fallback response fold and the installed
PTY framing unverified.

The retained run authenticated the original terminal peer and saw a
history-shaped footer. It grouped header/footer, row shape and digest
failures under `history-mismatch`. The missing witness is the observed
header/footer multiplicity and shown/completed/total counts, ordered row
roles, and the per-row masked equality result from the actual mounted
capture. Those values would separate framing, replay shape and text
without retaining row content or raw terminal bytes. The cause remains
unclassified. Full provider acceptance still lacks exact CLI parity and
normal detach with receipt continuity. The fixed portal pilot excludes
CLI and fallback, so this adds no blocker to that scope. No guest was
retried. [Print-safe installed result](/tmp/s5-provider-acceptance-pty.oXnrWQ7W/installed-run.E6ju7Pqi/print-safe-result.log)
[Fixed pilot](first-use-operator-preflight.md#fixed-lead-trial)

### Foreground PTY installed diagnostic result

The single `120262ba658b867f27818a8ec3aa835ed625d952` guest launched at
08:22:59 UTC and joined exit 1 at 08:41:56 UTC on December 16. The reviewed
102,502-byte script, restricted network, zero VLANs and 3,600-second limit
matched. A prelaunch check found an evicted derivation before any guest
or realization. Offline reevaluation reproduced the reviewed derivation,
driver and guest helper bytes. All 28 planned jobs ran with zero fetches
or unplanned jobs. [Review packet](/tmp/s5-provider-acceptance-history.WeOxT7p4/result.md)

The installed one-owner gateway, 503, Daybreak low and automatic gateway
return again reached CLI attach. The closed provider readback shows three
successful Responses and zero refusals. The helper verified the original
attached peer and reached Ruby, Go and the native FD 3 client. Explicit
`/history 3` yielded one recognized footer with 3 shown, 3 completed
and 3 total, and zero recognized headers. The check refused at
`frame-count`, before classifying roles or comparing any row text. The
retained output does not distinguish an absent header from a line that
failed the strict header grammar. It supplies no normal `/s d`, detach
or post-detach receipt proof. The earlier real native foreground control
still proves all six rows on its isolated path. No installed retry was
run. The fixed portal pilot excludes mounted CLI and fallback.
[Closed result](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/print-safe-result.log)
[Native control](/tmp/sj-fallback-pty.bkGplCt4/result.md)

QEMU cleanup took 0.82 seconds and all six owned identities were absent.
The host profile link changed while the guest was running, with an
08:33:04 UTC link timestamp. It selected a different app at terminal.
The current system still selected 377. The guest command did not switch
the host profile. The operator confirmed no change from the read-only
baseline lane. Hold the Thursday first hop for lead disposition of the
new app identity, custody, recovery and no-restart compatibility. Cause
and effective activation remain unconfirmed. The derivation remains
registered. The failed guest has no result link and left two unregistered
partial files totaling 8,192 allocated bytes. A local FD scan could not
verify all consumers of six duplicate scratch files. Retired zero owned
links and zero allocated bytes. Deployment, rollback and comparison
inputs remain held. [Terminal and profile receipt](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/terminal.verified)
[Scratch disposition](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/scratch-retirement)

### Installed History framing comparison

The actual `120262ba` launch read back its driver `env.testScript` and
the selected guest helper derivation's `env.text`. The 102,502-byte
driver and 47,275-byte helper match the reviewed inputs byte for byte.
The helper also matches the committed Git object. Both are UTF-8 with
LF line endings. Nix passes the helper through `writeText` from
`builtins.readFile`. Only its store path is interpolated into the
driver. The driver shell-quotes the command arguments and transfers
the expected digests separately by file. The retained invocation at
guest log line 13723 names that exact helper path and the
`provider-history` mode. The helper store output is now absent on the
host. The verified launch readbacks and invocation are the retained
identity evidence. [Launch guard](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/run-once.sh:74) · [Launched helper](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/guest-fixture.readback:513)

| Boundary | Installed and isolated evidence |
| --- | --- |
| Capture and parser | The guest reads up to 16,384 bytes into one accumulator. It clears that accumulator after the attached notice, first complete footer and authenticated STATUS, then writes `/history 3` followed by CR. The History capture is bounded at 65,536 bytes with no rolling trim. `91385` imports the exact parser and footer definitions from the digest-verified helper and reproduces the clear and one write with its own capture loop. It tests a one-byte read cutoff at the automatic footer newline and a second cutoff after the prompt redraw. The earlier real fallback control uses the previous `155a3cc8` predicate and its own read loop. [Installed capture](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/guest-fixture.readback:666) · [Current control](/tmp/sj-fd3-frame.OaxmqT5V/probe.py) · [Earlier fallback control](/tmp/sj-fallback-pty.bkGplCt4/result.md) |
| PTY and launcher | Installed `pty.fork()` sets 32×132 and `TERM=xterm-256color` before exec through the packaged wrappers and Ruby `dev-session`. Ruby passes its inherited transition lock to Go on FD 4. Go keeps the three PTY streams and passes the attested connected socket to the exact native client on FD 3. There is no launcher row parsing or transcoding. `91385` sets the same size and TERM before exec and connects the original same-UID native owner directly on FD 3 with a seeded journal. The real fallback control uses `openpty()` and a controlling-terminal stub. Native reads TIOCGWINSZ and disables terminal output postprocessing. Header and footer are 28 and 58 cells under the ordinary width calculation. Effective installed dimensions and termios were not recorded. [Go FD handoff](https://github.com/aither64/dev-workspace/blob/9d3ef4e6033957528e75aafb0489ce0b9eac9319/portal/internal/snajpruntime/leadattach/attach_linux.go#L210) · [Native terminal setup](https://github.com/vpsfreecz/snajpagent/blob/a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc/src/session_client.c#L537) |
| Encoding, style and timing | The installed helper inherits user-service locale. The isolated clients pin `C.UTF-8`. The installed client passed its native locale gate and returned a decodable UTF-8 footer. Python's `.decode()` uses UTF-8. Its SGR removal covers the native banner color and reset, leaving cursor/erase sequences significant. The service receipt records neither effective locale nor color. The installed helper start to assertion interval was 11.01 s for setup, attach and replay together. The log lacks separate command-write and header/footer times. [Banner producer](https://github.com/vpsfreecz/snajpagent/blob/a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc/src/render.c#L1100) · [Closed installed result](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/print-safe-result.log) |

The exact parser on synthetic PTY input returned the same closed
`frame-count` with zero headers and one `3/3/3` footer when the header
was omitted or the native prompt-erase sequence prefixed its line.
Putting that same sequence on its own line yielded all six exact row
matches. On the real retained `a78fe113` binary, command `91385` passed
both capture cuts in 1.509 s. The prompt erase and `/history 3` echo
were on earlier lines in both cases. One clean header, one `3/3/3`
footer and all six ordered matches survived normal detach on the same
owner with unchanged journal. [Real native control](/tmp/sj-fd3-frame.OaxmqT5V/result.log) · [Cleanup](/tmp/sj-fd3-frame.OaxmqT5V/cleanup.verified)

The installed observation still stops before row equality. The observed
differences do not establish an environment or product cause. The
existing parser remains the acceptance check. A later authorized run
could distinguish omission from a malformed captured header by recording
only literal-header multiplicity before full match, line-prefix/suffix
classes and the position relative to the command echo and footer. It
would still need a separate witness to locate a producer or capture loss
if the literal marker were absent. This discriminator fits the existing
failure projection. An unchanged repeat would collect the same ambiguous
counts after a guest that previously took 18m57s. This comparison used
retained source and artifacts alone.

### Provider CLI History capture review

Implementer5 directly handed off the clean private
`dev-workspace-provider-acceptance` checkout at
`120262ba658b867f27818a8ec3aa835ed625d952`. The new private,
detached head is `b050416092713dc715a6e0f13a1f08b6442a4190`,
tree `e9741c672a14c3e6c7d830007897140057fca34e`. The existing
`refs/recovery/2026-12-11-snajpagent-portal-integration/provider-acceptance-history`
still resolves to `120262ba`. The single commit changes only
`nix/tests/snajpagent-first-protected-new-guest.py`.
[Focused patch](/tmp/sj-provider-history-capture.n3gaKsQG/focused.patch) · [Full integration brief](design.md#full-integration-acceptance)

The helper keeps the bounded initial buffer in memory at the existing
clear, then starts the same empty replay buffer and writes `/history 3`
once. On a strict History mismatch it records literal and complete-line
header and footer counts on both sides. The first two matches per type
carry line positions, newline and last-read boundary facts, and closed
prefix or suffix classes. Known command literal locations and the generic
History marker help place a malformed line relative to the replay and
footer. The command literal can also appear in initial display text.
Per-buffer UTF-8 classification, tail length and styling counts, plus
PTY geometry and termios flags sampled at the replay request, give
context for truncation and framing. The projection emits counts, flags,
locations and fixed labels. Terminal text, row contents, digests and
environment values stay out of it.

The strict predicate is byte-for-byte identical. The driver readback
differs only by the helper store identity. Same-peer STATUS, the six
ordered masked role and digest comparisons, complete frames, the
original receipts, provider enrollment and traffic, normal detach and
all deadlines retain their existing assertions. The change is limited
to the private fixture. The review should cover the failure projection
at the terminal privacy boundary as well as scope, general correctness
and test logic. Maintained product documentation needs no change for
this disposable diagnostic.

| Quick check on the candidate | Joined result on Dec 16 UTC |
| --- | --- |
| Pinned offline render | 09:12:24–09:12:46, exit 0. Qualified `9d3ef4e6` app `psv66972`, observer `lbg4ik87`, shared `2fb88e14`, native `a78fe113`, Codex 0.177.3, Gixy and kernel/module roots reused. Restricted networking, zero VLANs and 3,600-second limit verified. [Selection](/tmp/sj-provider-history-capture.n3gaKsQG/selection-compact.json) · [Roots](/tmp/sj-provider-history-capture.n3gaKsQG/roots.verified) |
| Exact readback, syntax, Ruff, Ty and dry plan | 09:14:18–09:14:25, exit 0. Driver and guest helper were 102,502 and 50,266 bytes. The largest environment entries were 102,514 and 50,272 bytes under the 130,904-byte fence. The zero-job command listed 28 jobs, 20 exact prior inputs and eight changed fixture outputs. No fetch, protected build or new job family was listed. [Checks](/tmp/sj-provider-history-capture.n3gaKsQG/quick-reproduction.log) · [Size and identity](/tmp/sj-provider-history-capture.n3gaKsQG/identity-and-size.log) · [Dry plan](/tmp/sj-provider-history-capture.n3gaKsQG/guest.dry-plan.log) |
| Rendered helper using the real native FD 3 client | 09:16:10–09:16:13, exit 0 for the bounded batch. The real client reached authenticated same-owner attach, six exact masked rows and normal detach. A wrong digest still refused at row comparison. The isolated launcher hands FD 3 directly to the pinned client and uses a seeded journal. [Control](/tmp/sj-provider-history-capture.n3gaKsQG/capture-control.log) |
| Rendered helper using injected PTY output | Same batch. Both cases kept the installed refusal signature, zero strict headers and one strict footer. An omitted replay header gave zero literal headers. A prompt-clear prefix gave one literal header, its prefix class and its order after the command literal and before the footer. The initial viewport contained a strict header and footer in both cases. These two cases stubbed STATUS and retained the actual capture, clear, command write and acceptance code. Canary and digest checks passed. [Control](/tmp/sj-provider-history-capture.n3gaKsQG/capture-control.log) |

The full private series starts at
`5037914b319d6d37170852b234774012ae99848b`. Its eight commits cover the
provider fallback cohort, synthetic TLS, saved-scope custody, enrollment
and original receipts, timing-pair parsing, foreground PTY, and the two
successive closed History observations. The new commit augments the strict
comparison from `120262ba` with capture facts. Earlier checkout heads and
their execution results are retained for review and recovery. No history
was rewritten. No migrations, dependency updates, pin streams or product
publication arise from this private series.
[Complete series](/tmp/sj-provider-history-capture.n3gaKsQG/complete-series.txt) · [Combined diff](/tmp/sj-provider-history-capture.n3gaKsQG/complete-series.patch)

The control batch joined and removed its temporary journal and PTYs. Its
scratch setup needed a shorter Unix socket pathname, discovery of the
seeded journal variant and two harness assertion corrections. The
corrections were confined to the scratch harness and the affected
disposable owner was confirmed exited. Review evidence is retained in
`/tmp/sj-provider-history-capture.n3gaKsQG`. Prior provider, rollback,
comparison and trial roots stay held. The candidate dry-plan output is
absent. Any later authorized run needs exact input and plan freshness
checked at use, especially after collection.

The installed `120262ba` frame failure remains unexplained. A later
authorized success could close installed CLI parity and normal detach.
A repeat mismatch can distinguish a captured malformed frame from an
absent literal marker, and place the evidence on either side of the
buffer clear. An absent marker on replay still cannot distinguish producer
omission from loss before the helper read. Release for installed execution
remains with the lead after independent review and site sequencing.
[Installed result](/tmp/s5-provider-acceptance-history.WeOxT7p4/installed-run.b49xYfRN/print-safe-result.log) · [Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-11-snajpagent-portal-integration/)

### Installed provider CLI capture result

The one independently reviewed `b050416092713dc715a6e0f13a1f08b6442a4190`
guest launched at 10:10:17 UTC and joined exit 1 at 10:30:05 UTC on
December 16, after 19m48s. Lead package `45cff027` and implementer5's
joined release `01a27e33` covered this serial window. The offline render
recreated the reviewed `nr2q8ipydpclgbxsc2v5mzx70v35bsah` derivation
after collection. Point-of-use readback matched the exact
`9d3ef4e6` app `psv66972`, observer `lbg4ik87`, shared `2fb88e14`,
native `a78fe113`, 102,502-byte driver, 50,266-byte helper, prior
kernel and modules, restricted networking, zero VLANs and 3,600s
guard. Exactly the 28 reviewed jobs ran with zero fetches or unplanned
jobs. The installed catalog still selected Luna/low and the same utility
configuration that previously returned early. The active parent joined
the original command.
[Launch guard](/tmp/sj-provider-history-capture.n3gaKsQG/installed-run.Cjf4WzcM/run-once.sh) · [Terminal receipt](/tmp/sj-provider-history-capture.n3gaKsQG/installed-run.Cjf4WzcM/terminal.verified)

Synthetic enrollment and the gateway, clean 503, Daybreak low and primary
return sequence reached three accepted Responses and zero refusals. The
driver reached CLI History after its portal rows, original Send receipt
and state assertions. The helper authenticated the original terminal peer
through the installed wrapper, Ruby, Go and native FD 3. It refused at
`frame-count`, before comparing any CLI rows or requesting normal detach.
[Closed result](/tmp/sj-provider-history-capture.n3gaKsQG/installed-run.Cjf4WzcM/print-safe-result.log)

| Capture boundary | Closed result |
| --- | --- |
| Before clear | 435 bytes, valid UTF-8. One complete strict header and one complete strict footer. No replay command literal. |
| Explicit replay | 749 bytes, valid UTF-8. Command literal on zero-based line 3, one complete literal header on line 4, one strict `3/3/3` footer on line 11. The header had a control-containing prefix, an empty suffix and a newline. It straddled the last read boundary and failed the strict line match. |
| PTY at request | 32 rows by 132 columns, with output postprocessing, canonical input and echo disabled. |

The replay header reached the helper after the clear. Its prefix
classified as `control`, outside both the exact prompt-clear class and
the fixture's cursor-only class. This rules out a missing replay header
for this run and gives no basis to accept arbitrary control prefixes.
Native prompt output can emit control sequences, but the closed output
does not identify the sequence or its producer. The prior isolated
successes and prompt-clear control keep their original scope. The strict
predicate remains in place. Installed six-row equality, normal detach
and post-detach continuity remain open. No retry.

QEMU cleanup took 0.96s and all six owned identities were absent.
The host user-profile target stayed `4lbq3vvd`. The current-system link
changed from `7r46qwg4` to `k1pa7prd`, with a 10:25:21 UTC link
timestamp. The runner performed no host switch. The terminal guard
flagged the drift and the lead received an escalation attempt. This
observation does not identify who changed the link or establish an
effect on guest framing.

The exact guest derivation remains rooted for diagnosis. The failed
result is unregistered, with two partial files totaling 8,192
allocated bytes. Duplicate scratch candidates were verified against
retained copies, but FD visibility was incomplete. Retired zero owned
links and zero allocated bytes. Provider, comparison, trial and
rollback roots remain held.
[Derivation receipt](/tmp/sj-provider-history-capture.n3gaKsQG/installed-run.Cjf4WzcM/derivation-root.verified) · [Scratch disposition](/tmp/sj-provider-history-capture.n3gaKsQG/installed-run.Cjf4WzcM/scratch-retirement)

### Provider CLI replay header correction

Private `e29143347dd71e00f59bb3492be6b7316afa28a9` on
`b050416092713dc715a6e0f13a1f08b6442a4190`, tree
`b8af697fc4e41151fbe0998c38e72e22f4373f4c`. The separate clean
`dev-workspace-provider-cli-frame` checkout changes only the provider guest
fixture. The private ref
`refs/recovery/2026-12-11-snajpagent-portal-integration/provider-cli-frame`
preserves the correction. The installed failed fixture and its roots remain
available. [Identity](/tmp/sj-provider-cli-frame.p1XfLoLn/identity) ·
[Focused patch](/tmp/sj-provider-cli-frame.p1XfLoLn/focused.patch)

The installed result proves the explicit replay reached the helper with one
literal header, a control-containing prefix, an empty suffix and a newline.
The header crossed a read boundary. The retained projection did not identify
the exact control sequence. The pinned `a78fe113` renderer clears the prompt
before writing history output. Its erase sequence can include pending-wrap
repair and movement through the erased prompt rows, then resets the column
before the banner. The fixture accepts that complete erase sequence only
at the start of an otherwise exact header line. It still requires a single
header, a single complete footer with `3/3/3`, six exact ordered masked
role and text rows, the original authenticated peer and normal detach.
Receipt, provider effect and enrollment assertions are unchanged.
[Native prompt erase](https://github.com/vpsfreecz/snajpagent/blob/a78fe113c5748a2c9d5dceed53fc9709ce0e5bbc/src/term.c#L757) ·
[Installed frame projection](#installed-provider-cli-capture-result)

The existing disposable PTY control used the exact native binary from
`psv66972` and authenticated the original seeded peer. Natural local replay
produced a plain header. In the focused controls, a source-shaped erase or
wrap-repair sequence was inserted immediately before the single real replay
header in memory. The old check refused wrap repair at frame count. The
candidate accepted plain, erased and wrap-repaired headers, then completed
normal detach with all six row digests equal and the original journal
unchanged. Eight negative controls refused unknown mode control, printable
prefix, duplicate or omitted header, header suffix, body control, wrong
row digest and wrong footer counts before any success marker. Only fixed
outcomes left the control process. Pinned Python syntax, Ruff and Git
whitespace checks passed. [Red control](/tmp/sj-provider-cli-frame.p1XfLoLn/red.log) ·
[Green controls](/tmp/sj-provider-cli-frame.p1XfLoLn/green-final.log)

The correction covers the native erase forms exercised locally. The retained
installed prefix cannot be identified as one of those forms from its closed
projection. A separately reviewed and released installed verification still
needs to join the exact provider flow, compare all six rows, detach normally,
and confirm original peer, receipts and provider continuity. This package
ran local PTY controls and did not launch a guest or contact a provider.
