FINAL public prompt cancellation committed-unit review — High risk, all four lanes.

NO FINDINGS: no Blocking, Important or Advisory findings in the assigned unit.

Exact reviewed sole-parent range:
1aef3f54768f59637bfc2e79369906f762905ea2
-> a16b6bee30de4d6c3fce7274a3decc9168199e1b
tree 4ba814a559554fde911156a63408f88ab564ee21.
Clean isolated confctl-prompt-delivery, branch 2026-10-09-evaluate-confctl-rewrite-language-prompt-delivery, reverified immediately before delivery. Actual one-commit inventory is 21 paths, +745/-84: 20 core source/test paths and the compatibility paragraph.

General — NO FINDINGS.
Inspected the full production delta, new 541-line owning tests, all private-signature test changes, actual public callers and surrounding reader/error/cleanup owners. commandInput captures a raw *os.File before buffering; the Linux binding reuses linuxGenDataLine/inputWait without changing them. Compare binds the same retained reader to confirmation and Basic, status retains it across repeated confirmations, and deploy retains one callback through initial confirmations and later interactive rounds. Main passes actual os.Stdin to each affected public route. Generic io.Reader handling remains explicitly synchronous.

The ordinary, deployment and Engine parsers check context before prompts and after successful/EOF input, while reached non-EOF input errors and output errors remain primary. Cancellation does not accept a partial answer as permission. Explicit y/n, blank/invalid retry, empty EOF, valid final partial EOF, deployment choice alphabets, Engine bool/refusal/yes/always distinctions and buffered suffixes remain accounted for. Engine.Confirm now also propagates output failures. Tests cover empty/partial native input cancellation with the producer still open, borrowed endpoint reuse, acquired-end close counts, queued input, callback-context selection, error precedence, public family bindings and serialized reverse prompts. No installed or Ruby parity conclusion follows from those finite tests.

Architecture/repetition — NO FINDINGS.
The change adds a small private line callback and inert binding to the existing wait owner, rather than another read loop, detached reader, terminal owner or cancellation framework. Native notifier/join/owned-end cleanup remains centralized. Deployment now forwards the actual Confirm/ChooseActivation/ChooseHealth callback context. The extension's invocation-local gate covers prompt plus read, reuses one reader, cancels waiters, releases on every return and stays outside the machine/cache mutex. Hook refusal precedes gate/input use. Actual Peer dispatch supplies its invocation context; Invoke's cancellation/child completion/pipe closure/WaitHandlers sequence remains unchanged and consumes the now-cancellable handler. No new protocol, SDK signature or service catalogue duplication was introduced.

Scope/proportionality — NO FINDINGS.
The helper, affected caller migrations, extension gate, focused regressions and short Go/Linux behavior paragraph form one coherent correction to public confirmation/retry reads. Unrelated IPC reads and the separate hook-installer trust prompt are left outside the boundary. There is no arbitrary blocking io.Reader interruption promise, timeout/default answer, signal remapping, stdin close/dup, termios/deadline/nonblocking mutation, or new host-operation policy. The compatibility paragraph explains cancellation and persistence of earlier effects without claiming rollback or observed Ruby status equivalence.

Risk/compatibility — NO FINDINGS.
Inspected the operational consumers, not only helper tests: test-connection, SSH/cssh, comparison, build/status, health, generation removal/rotation/GC, deploy and extension ui.confirm. Prompt errors stop those selected flows; deployment callbacks return errors to its existing phase/retry state machine, which retains earlier effects and joins owned work. The existing CLI error/log-retention and signal-wrapper owners are unchanged. Source mapping remains SIGINT130/SIGTERM143; original Ruby/locked-GLI numerical equivalence is explicitly unproved and no remap belongs in this unit. No configuration, persisted generation/helper format, API, protocol, package/default or coordinated fleet transition is introduced. Reverting software cannot undo earlier host effects.

History/streams/migrations:
Read actual raw commit header/message, complete assigned one-commit delta and relevant final context. The commit is one complete private binding/public caller transition; no fixup, superseded implementation or obsolete approach exists within this assigned unit. No repeated pin/channel/input/dependency/lock/generated-update streams. NO MIGRATIONS or state-conversion lineage in the unit. The proposed placement after the consuming capabilities is consistent with the actual dependencies, but no reconstruction was performed or certified. Whole MAIN history consolidation/review remains a separate gate; this unit review does not certify inherited history.

Source/evidence binding:
Independently hashed every one of the 20 released core files from immutable Git; all match readiness.json. Nineteen match checked-final exactly; the sole difference is command_line_linux_test.go, whose final snapshot matches the commit. Inspected that difference: corrected the mismatch assertion so wrapping context.Canceled cannot let a wrong partial line pass, plus clarified the observation comment. Its separately selected native-owner-final receipt covers that change. The prose hash matches root-final.json. Actual base/head comparison confirms input_wait_linux.go, gendata_prompt_linux.go, pager_basic_linux.go, internal/ui/gendata_prompt.go, core/cli.go and cmd/confctl/main.go unchanged.

Regenerated full-index/binary diff SHA256:
90172ab0d358c8501c82c35ea65a2ab80a0071fa6ac1a528c33c0d2cd48f16f1.
It matches root-final-unit.diff, independently sized at 56113 bytes.

Read complete released packet, architect cancellation brief, readiness/handoff/root-final records, original failure streams, relevant source snapshots and actual final check/hook receipts. Selected focused regex contains 78 groups: native0, package0.424s/outer9.4223s. Final native owner: native0, package0.017s/outer9.2670s. Vet-release0/1.6047s, all20 gofmt output empty0, staged/root whitespace0. Read exact argv/CWD/selected environment/DEVNULL/separate full streams/status; Go1.26.5, GOTOOLCHAIN local and default CGO1 are recorded. These are inspected owner/root executions, not reviewer replays.

Original owning-v1 missing-context compile failure1 and owning-v2 SSH fixture/prompt-observer failures1 remain failures. Their final source corrections are visible. The root metadata-reader failure remains coordination evidence, not an application failure. Ordinary root sign0/0.3034s and commit0/1.9702s are supported by streams; hooks pass with retained TextWidth warnings on message lines9/12/13.

Residual checks:
Actual normal installed CLI SIGINT/SIGTERM with empty/partial open pipes, PTY foreground Ctrl-C/TERM and endpoint ownership; real deploy activation/health retry cancellation with earlier effects preserved and no later phase; actual extension child/reverse-handler/protocol completion; separate original Ruby/GLI raw exit/signal observations. Full module/race/package/VM acceptance also remains outside this review. No remote termination, rollback, whole-product/all29, default/merge/deploy/cutover readiness certificate is given.

Identity/access:
dev-session current reverified as 2026-10-09-evaluate-confctl-rewrite-language; both DEV_SESSION_* variables absent. Live reviewer0/index0/ready/review retains gpt-6-astra/xhigh/read_only. Thread 01a12199-a802-7142-b4ea-972500f82470; current native turn 01a13faa-bceb-7363-b327-925155e7f491 confirms the same model/effort, read-only sandbox, approval never and bound tracking CWD. No override/fallback/delegation. Full mandatory-review skill and four lane references, applicable workspace/routed/local guidance were applied. No studied runtime/check execution or source/index/ref/evidence/tracking/lifecycle writes. Lead owns disposition and recording; session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
