FINAL GP-WAIT committed-unit review — NO FINDINGS.
Blocking: 0. Important: 0. Advisory: 0. Overall risk: High.
This is the independent private source/history review. It does not establish native, prompt, public, package or whole-product acceptance.

Exact reviewed binding
Session 2026-10-09-evaluate-confctl-rewrite-language; workspace /home/aither/workspace/ai/vpsfree.cz; source /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl; branch 2026-10-09-evaluate-confctl-rewrite-language.
HEAD 1d0458dfd64d7ba150f6805c07fa90741b2edda0; tree 361e995cd5fbaa4a2ed13554dde0afb13e957659; sole parent/assigned unit base 2f61e833a160725e60e592a0651c907b537fea0d. Clean source/index, 682 tree entries. Exactly four regular0644 paths, two new and two modified, 824 additions/45 deletions; all 678 other parent entries remain exact.

I applied mandatory-change-review and all FOUR complete references, applicable workspace/local/routed guidance and documentation/handoff rules. I read the complete GP-WAIT packet, accepted 51656B prompt design and acceptance, policy/buffer/cleanup/origin clarifications, assignment and activation, prerequisite Basic/LT reviews/dispositions, source/tests and supplied evidence. The activation overrides the prepared INACTIVE/review-pending text. Previously inspected unchanged Basic/original/native/UI/terminal context was reused only after exact binding; GP-LINUX, warning, live-log and native harness WIP were not inputs. The late acquired-Ask-Restore and prompt-local actual-TCSETS obligations remain future prompt requirements.

General — no finding
At 1d0458df, internal/core/input_wait_linux.go:53 validates the copied required operations before Pipe, then preserves every unique non-borrowed acquired endpoint even on Pipe error. The original Pipe error survives; malformed successful nil/alias/borrowed bindings refuse without starting or reading. Cleanup retains the partial owner and never closes the original stdin pointer. Equal endpoint pointers produce only one owned close attempt. The checks are finite pointer checks; they do not certify kernel descriptor aliasing.

At input_wait_linux.go:93, cancellation performs one Wake callback and then one write-close attempt even when Wake fails. The attempted flag is set before Close; the notifier publishes separate causes before closing done. Normal stop has no Wake/early close. At :143 and :157, StopJoin quiesces that notifier before restoration/read close, and CloseOwned attempts read then any remaining write exactly once, retaining independent errors. Repeated stop/close calls reuse recorded results. Channel synchronization makes notifier results available after join; the supported sequential-caller contract avoids concurrent method mutation.

At :113, Byte preserves reached context checks, buffered bypass, Poll EINTR retry and post-readiness context check. It calls the same reader's Byte once and sets FromRead only when that callback was reached. Poll/context/binding errors remain distinguishable from actual read errors without changing their identity. It adds no Peek/refill, decoder, Byte-error retry or final context override.

Actual Basic integration at internal/core/pager_basic_linux.go:191–290 retains identity/snapshot/acquire/raw-attempt/Start order. Partial acquisition closes acquired endpoints without a raw attempt. StopJoin precedes guarded uncanceled restoration, followed by remaining closes. The final joined order remains restore, joined context/operation, Wake, read close, write close; cancellation WriteClose occupies that existing final slot despite its earlier effect. Any error blanks the key. The strict decoder, no-ENOTTY-fallback, raw mask/set helper, constructor/size/scalars and native helpers are unchanged, independently compared against the parent. Existing ui.Page cancellation presentation remains a separate outer policy.

I read all seven new waiter test groups and the entire Basic delta, with unchanged Basic/UI context. The failed-Wake test waits for modeled HUP from write Close, rather than having failed Wake artificially release Poll. It also holds Close unfinished to test joining. Tests cover independent cleanup errors, read origin including ENOTTY, partial endpoints, required bindings, cancellation boundaries, retained suffix, no tail override, repeated cleanup and selected stop/cancel interleavings. The two new Basic groups and corrected inherited cancellation fixture exercise the real consumer and its final error slots. These are finite scripted assertions, not native proof.

Architecture/repetition — no finding
The actual current consumer is linuxBasicKey; source search finds no production consumer of the new wait owner beyond that private Basic adapter. newLinuxBasicPager itself remains uninstalled/unwired. GP-LINUX is a separately selected future consumer, whose concrete source-versus-infrastructure error needs justify the small FromRead result field.

One shared owner now holds readiness, byte access and owned wake-resource lifetime. Basic keeps decoder, termios, final context joining and presentation; the future prompt can retain its different candidate/fallback/restore policy. Existing native Pipe/Poll/Byte/Wake/Close implementations are selected through copied callbacks, not duplicated. This avoids a second cancellation loop without introducing a terminal framework, generic supervisor, registry, signal policy, reader replacement or global state. The unchanged live-terminal scalar/native-helper consumers remain exact. Comments at input_wait_linux.go:14,34,50,89,110,140,154 document the actual boundary and caller obligations.

Scope/proportionality — no finding
The four paths implement one bounded shared resource contract and its actual Basic adoption. Partial-acquisition handling, fixed reached diagnostics, endpoint refusal and cancellation write-close are explicitly selected changes, all disclosed in the handoff. No prompt decoder/mask/ENOTTY policy, new syscall implementation, provider, dependency, portable backend, clock/deadline, child, public dispatch or native harness was added.

Keeping owner tests and Basic consumer tests in this capability is justified: they establish both the reusable lifetime contract and its existing consumer's unchanged presentation. Private comments/tests are sufficient current project documentation; public encoding/cancellation/recovery and package prose must accompany later public composition. Existing notices/GPL remain unchanged; this is extraction of the existing Go ownership mechanism rather than a new copied Ruby implementation.

Risk/compatibility — no finding within the supported contract
Original stdin and retained reader stay borrowed and are never closed, duplicated, reset or made nonblocking by the shared owner. No notifier reads credentials/input, and no delayed notifier effect remains after StopJoin returns. Basic still restores only the observed original identity and uses an uncanceled restore context. Cancellation write-close permits ordinary pipe HUP after failed Wake, but it cannot promise progress if Close leaves the endpoint open, callbacks do not return, or another actor violates stable descriptor ownership. No forced interruption or hostile-fd transaction is implied.

The API correctly keeps source read errors separate from readiness/pipe/context/cleanup errors for the future prompt's ENOTTY decision. This review does not certify that unimplemented consumer: prompt source/restore priority, one fallback, teardown gating, acquired Restore even with no TCSETS, no scope across Ask Flush, candidate grouping and safe provider error handling must still be implemented and reviewed.

GP-WAIT changes no persisted state, installed protocol/public API/default, package pin/compiler/CGO choice or fleet requirement. Consumed keys, emitted bytes and prior terminal effects cannot be undone by reverting software. Existing Basic accepted raw-mask/encoding/sizing and cancellation differences remain explicit; no Ruby/io-console or native equality is inferred.

Complete assigned history, repeated streams and migrations
I inspected current raw chronological headers/messages/path deltas and current final context, independently matched all 64 recorded object/path/stat/patch streams to actual Git, and matched all four unit/full forward/inverse diffs. The exact inherited bbde..2f61 final diff remains 897511B/SHA256 24e93f494ec4215f2175e8ac278841bc03ac40386aa6d29e3ad4ebabd9fd2934, supporting reuse of the preceding full inspection. The current complete final diff has 90 paths, 21695 additions/160 deletions.

The sixteen retained capabilities are:
9f7e5ee42ed72af1c7781f85d955caf8b778c7a3 local R1;
d2b276da171382d515d1032332986c44321d4c2c R2;
4ce362f690bd73eb15f8523e57e141c44cd0f95c corrected SSH;
707c56352d6ca5207d91bc4e200f5987a5b2a7e9 listing;
ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 mirror log;
319315ed0cbaecaaaef7712d842f86c980d2bff8 raw resolver;
916def5d6b8685212739dbf69123a670699b10a7 pager;
53c0845a7365997326ceac6fc6f78295b1e711e2 JSON export;
1dd4e02ae1fef034af1741bf520b6973a7d811e9 corrected comparison;
19f531f583b093764397c03f0c01a714779f56c7 shared process;
0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17 Basic;
c3348a554a633d73fcb4fe7d50d1b3b637550213 view;
e763a1e846f9aa946fe358b774e60d0f70a3df9b family;
14b180fb3d6fc16cec3fdccc06f4921911383c6e measurement;
2f61e833a160725e60e592a0651c907b537fea0d live terminal;
1d0458dfd64d7ba150f6805c07fa90741b2edda0 shared input wait.

Independent conclusion: no obsolete approach, redundant fixup-only sequence or transitional shim requiring consolidation inside this assigned range. I specifically assessed 0eb's inline Basic wait versus 1d0458df. The latter introduces a distinct reusable owner with separate read-origin/cleanup results and adopts it in Basic, while preserving Basic's terminal/decoder/presentation owner. Its cancellation and partial-acquisition changes are the new shared owner's selected lifetime contract. Keeping this capability separate makes that behavior delta and consumer adaptation reviewable; it is not justified merely by frozen acceptance, and it is not a claim that the earlier inline failed-Wake behavior equals the final behavior. No obsolete parallel implementation remains in the final tree.

No repeated dependency/channel/input/pin/lock/generated-update stream was identified. Pager resources are one fixed introduction, SSH getent one runtime binding, and exact view/family/measurement imports distinct capabilities. Earlier corrected pager/comparison/SSH versions are folded into their selected owning commits; retained superseded evidence objects are outside this chain.
NO MIGRATIONS in GP-WAIT or the complete assigned sixteen-capability range: no schema/state conversion or intermediate migration lineage with merge/release/deployment/external-consumption provenance. Pre-bbde, eventual whole-rewrite assembly and unrelated G2C-H1 remain separate gates.

Independent evidence bindings
Owner root /tmp/2026-10-09-evaluate-confctl-rewrite-language-gendata-input-wait-implementer3-v1.
All 3143 current artifact rows/51063181 bytes and all 7335 prior terminal rows/78913599 bytes match their manifests in kind/fullmode/bytes/hash. Completion4489B SHA256 40e22196eb167311d2029068441d0c13de6c4bf8211ee1d450add9d0a2ab483c; artifact-manifest872682B cb0321bdaede9f3c7f31fa5c7db4559a280dc5ab7ef3a4df7aef48070c153d95; SHA256SUMS376963B 69c8e3b2d31fec558bd952d26251b2a937f15c2883e3df845ba26f866780f28f.

All 682 current disk/type/fullmode/bytes/hash/computed-blob/tree/stage rows match; all 678 protected parent entries and all 30 nominated imports match exact source objects. Four source-check-01 files equal committed bytes; complete staged/committed/final source descriptors match. All 39 nominated controls, nine accepted-input descriptors and fourteen guidance descriptors match current observations. Raw current index78063B SHA256 8640a753578880872a8456811b41ce83438903242ca003afe0ca554cef7790f5 equals final-bound-index.raw; final-stage.bin separately equals the stage projection.

Exact current source SHA256:
input_wait_linux.go5279B 6ca4bd20359062729a1614c13947542b52b7770b53df56a66b7857bb6999561f;
input_wait_linux_test.go14292B 87d856942e38ef2175cda6c82d9fddd4a648e78b901c0bfe731317376bc0101b;
pager_basic_linux.go12125B 5771c176b0d9695e37aaabc05ada7740aa4a47561c8aa95c4049ef90fdc2b1c0;
pager_basic_linux_test.go28084B ed26a310fc01da8747daf7500ea92f37e2f2d77fda999f3568ea0569d64f70de.

Actual Git diff bindings:
unit30477B SHA256 352e348b48589f509810d32865732ed2ddd4d597887868c38f1b1502151c276e;
inverse30485B 73bc832c139883002ed98156d0048d101c5813f101b13806a5edc371df07911f;
full922787B e8229fec219419ffa9bd0c55aa2f456e0b0c8b12051091f62b6010d94a36c7f0;
fullinverse923167B 76cd4ac60cfd423190cac18d301a14edf91b03eb1022665bb695101c06621903.

Recorded verification, not reviewer execution
I inspected recorder/commit/release capture logic, all thirteen nominated receipts, exact argv/selected environment/native source CWD/DEVNULL/separate streams/status and source snapshots. Core selector ^(TestInputWaitLinux|TestBasicLinux) ran 21 actual top-level groups: seven new waiter, all twelve inherited Basic, two new Basic; native0/package0.084s/outer4.525643s. UI selector ^Test(Basic|Wrap|Pinned|FiniteANSI|ANSIInsertion|TableStructure) ran21/native0/package0.108s/outer0.768153s. Core/UI vet0/1.162460s; four-file gofmt-l empty0/0.037374s; staged/unit/full whitespace0. Normal bundle exec git commit -F native0/3.904008s; active Nixfmt/message hooks pass. TextWidth lines6/9 (>72, within80) and Bundler warnings remain preserved.

Go1.26.5, GOTOOLCHAIN local, GOPROXY/GOSUMDB off, retained cache, default CGO1/CCgcc are recorded. Selected inherited environment is not hermetic network/compiler/native proof. New waiter tests use opaque file identities and memory/channels; inherited Basic disposable regular-file models are expressly permitted. Hooks do not establish Go semantic/native parity. No check was replayed.

No application/test/vet/format/hook failure is recorded for this unit. The actual pre-recorder changed-guidance assertion and wrong-CWD tracking lookup remain incidental read/coordination failures with transport/separate-stream gaps; no missing raw streams are reconstructed. Current guidance matches the GP capture; older Basic/LT guidance observations remain historical. Prior Basic launcher-stdin and missing first native receipt, view open-output manifest mismatch, LT trust failure/test timeout and missing intermediate source snapshot retain their original limitations. Present DEVNULL/final-source evidence does not backdate them. Descriptor inventories do not establish uncaptured historical UID/inode/mtime or all-ref/all-state equality.

Residual gates
Actual native pipe/readiness/HUP/EINTR/cancellation, borrowed fd0 buffering/read-ahead, strict key decoding under real fills, termios application/restoration/identity, ABI/platform and installed io-console configuration remain unverified. Scripted HUP cannot prove native unblock behavior; join relies on callbacks returning. Race/full-module, disposable original comparisons, PTY/signals/foreground terminal, package/closure/runtimeShell/notice installation and mixed/public behavior remain separate selections.
GP-LINUX source and actual prompt/provider composition require their own review; the six-file native harness remains a later selected unit. Public Compare/GenData routing, shared invocation-reader ownership, safe errors/operator prose and full assembled history are not accepted here. I2 remains BLOCKED, full47 unaccepted, full29 not ready.

Identity reverified before access and delivery
dev-session current returned the exact bound slug; DEV_SESSION_SLUG and DEV_SESSION_WORKSPACE are both absent. CODEX_THREAD_ID/native session 01a12199-a802-7142-b4ea-972500f82470; native turn 01a13ad4-9b21-7f93-bbff-a47e0a1170a2, gpt-6-astra/xhigh/read-only, approval never, exact tracking CWD. Live roster revision67 explicitly selects reviewer0/index0/review-purpose/ready with that same saved thread/model/effort/read_only access. No override, fallback or delegation. Head/tree/parent/branch/clean status were rechecked immediately before delivery.

Read-only static inspection only; no studied test/Go/Ruby/Nix/provider/native/TTY/signal/child/network execution or source/index/ref/evidence/tracking/portal/lifecycle writes. Other-owner WIP, held I2/I3/79393 were excluded. Lead owns disposition, records and later verification selection. Session remains open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/