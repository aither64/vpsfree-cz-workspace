FINAL GP-LINUX PRIVATE SOURCE/HISTORY REVIEW — reviewer0 — High risk

NO FINDINGS. Blocking: 0; Important: 0; Advisory: 0 in the assigned committed source and history. All four mandatory lanes were assessed independently. This concludes the bounded static review; native, provider, public, package and whole-product acceptance remain separate.

Exact reviewed binding
Session 2026-10-09-evaluate-confctl-rewrite-language; workspace /home/aither/workspace/ai/vpsfree.cz.
Worktree /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl; branch 2026-10-09-evaluate-confctl-rewrite-language.
HEAD 28d7f05ce220ef29ee96b25eabb499dccefbbdb9.
Tree 16f24ec1515b30e7e7dfb5e46ad134823f517ed8.
New-unit sole parent 603e19d70d159da85bb3cfa479cd536c0bee5ff9.
Complete assigned base bbde13f86ff6dae3f63c3b4de7ad5446a2907851.
Three new regular0644 files, 1439 additions; 705 current paths, all 702 parent entries unchanged.

Applied /home/aither/.codex/skills/mandatory-change-review/SKILL.md and all four full general/architecture/scope/risk references, applicable workspace/local AGENTS and routed procedures. Read the complete lead packet, accepted source/composition designs, policy/buffer/cleanup dispositions, assignment/activation, new source/tests/NOTICE, original source and released evidence. Related inherited review context was reused only after exact unchanged binding. No delegation, setting override, studied execution or source/evidence/tracking mutation occurred.

1. General lane — NO FINDINGS
All following new-source references are at 28d7f05, relative to the worktree.

internal/core/gendata_prompt_linux.go:30,38:
The native and injected constructors are inert and return the actual ui.GenDataPrompt. Ask retains label/Write/Flush, editing/admission, acquired outer Restore and successful LF ownership. One original borrowed input and one retained reader are captured. Construction does not silently acquire input, termios or notifier resources.

gendata_prompt_linux.go:48:
Line acquires one fresh wait, consumes through LF/EOF and joins/releases before returning. Raw line bytes, including CR and invalid bytes, are left to the actual prompt owner. Non-EOF operation failure remains primary; teardown overrides normal/EOF completion. There is no trailing context check that converts already completed input into cancellation.

gendata_prompt_linux.go:95,111,123:
Each reached TCSETS observes context first and retries only EINTR; attempted records the actual callback, including error/partial effects. A successful outer snapshot acquires Restore even if cancellation prevents the first set; attempted=false makes that Restore inert. Attempted mutations restore the full saved state with an uncanceled context and stable-identity check. Noecho clears only the four selected echo flags. Snapshot ENOTTY, reached set/restore ENOTTY, identity errors and infrastructure errors have the specified distinct treatment. Actual Ask's single acquired-Restore path is exercised by the new tests.

gendata_prompt_linux.go:168,182,218,234,255:
Character performs identity/snapshot/acquisition/raw/read/join/restore/close per call, including when input is buffered. The explicit io-console alternative mask plus intr:true preserves unrelated fields; it is not presented as the installed cfmakeraw branch. Partial acquisition still attempts owned cleanup without raw mutation or fallback. Restore errors override the source operation at the specified boundary. FromRead and the restore-origin flag prevent Poll, identity, acquisition or cleanup ENOTTY from being mistaken for source getch ENOTTY. Clean source ENOTTY permits exactly one fresh same-buffer fallback; cleanup failure prevents a second consumption. Wake, cancellation write-close, read-close and remaining write-close retain their selected order. Consumed-first/restore-ENOTTY/consumed-second is intentional and covered, rather than hidden by a rollback claim.

gendata_prompt_linux.go:269:
Peek is bounded by Buffered and cannot force another fill. Initially invalid prefixes consume one byte; NEEDMORE consumes the initial prefix and subsequent waited bytes, including an offending refill byte or truncated EOF. Valid U+FFFD consumes its actual three bytes. Standard-library prefix classification is reused without replacement, resynchronization, ReadRune substitution or importing Basic's different decoder policy. Ask remains responsible for ordinary append admission and two ESC discards.

gendata_prompt_linux_test.go:183,219,267,376,453,560,671,719,773,849:
The ten groups cover reached construction/output failures, line/EOF, partial outer acquisition, masks/full snapshots, failed sets and EINTR, identity replacement, source/infrastructure ENOTTY, cleanup precedence and cancellation wake-close/join, fixed fill windows/suffix retention, actual editing/ESC/encoding behavior and cancellation boundaries. The composition group uses actual testConnectionConfirm, ui.NewBasicPager/WrapBasic, linuxBasicKey, Ask, NewVPSAdminWithBindings, runGenData and G1 with scripted low-level/HTTP/clock inputs and disposable roots. It checks success ordering, refusal at username/password/challenge, safe authentication versus prompt failures, Restore/context interaction and retained earlier file effects on a later All failure. It does not substitute another prompt/auth/provider/generator.

Owning comments and gendata_prompt_linux.NOTICE explain the selected private contract and accepted differences. I checked the nominated original Ruby/gen-data, HighLine/io-console and Ruby IO/UTF8 source context. The full BSDL, applicable UTF8 license and LEGAL blocks match the nominated sources, each once. Existing notices are unchanged. Static source/archive inspection is not installed native-branch evidence.

2. Architecture and repetition lane — NO FINDINGS
The ownership split is coherent: ui.GenDataPrompt owns prompt behavior; this new core file owns Linux prompt mode/fallback/candidate policy; input_wait_linux.go owns readiness, read-origin and cancellation endpoints; nativeBasicLinuxOps owns actual low-level bindings. No parallel reader, wait/notifier, native syscall owner, prompt engine, provider/auth implementation, formatter or generator was added.

The prompt-local termios helper and raw mask are justified by the accepted context-before-attempt, restore and intr:true policies. Replacing them with Basic's helper would silently change those policies. Conversely, readiness and cancellation remain shared, so fixes to endpoint ownership have one owner. Actual provider and G1 composition uses existing bindings and preserves their lazy/auth/partial-effect contracts.

Consumer search across internal/ and cmd/ found only the new owning tests for the constructors and no production caller of this prompt or runGenData. Borrowed resource lifetime and sequential reader access remain explicit caller obligations. No missing production wiring is disguised as available functionality.

3. Scope and proportionality lane — NO FINDINGS
The three-file owner/test/NOTICE commit is one coherent private adapter capability. Tests and notices directly support its input-consumption, terminal-state and resource contract. The finite UTF8/fill behavior and source-origin ENOTTY fallback have concrete accepted compatibility reasons; they are not speculative general-purpose terminal or decoding frameworks.

All 702 predecessors are unchanged. This unit adds no warning-c6 import, native harness, CLI/registry/Engine/public routing, package wiring, dependency/pin/compiler/default change or unrelated test rewrite. Private invariant comments are sufficient at this stage; public availability/prose and installed-notice packaging belong to the later actual consumer. No current source expansion is required merely to make deferred native guarantees.

4. Risk and compatibility lane — NO FINDINGS within the accepted private boundary
High risk is appropriate because protected input, credentials, borrowed descriptors, cancellation and terminal restoration can affect authentication and operator state. Identity guarding prevents intentional restore onto a detected replacement, but stable descriptor lifetime, sequential reads and returning callbacks are preconditions; this is not a guarantee against descriptor races, arbitrary blocked callbacks, SIGKILL or failed restoration.

The code joins owned notifier work before restoring/closing, never closes borrowed stdin to force progress, separates infrastructure failures from source fallback, and avoids fallback after cleanup failure. It adds no secret logging or auth redaction changes. Actual provider prompt/context error mapping remains unchanged. Tests assert the selected cancellation/error precedence rather than treating cancellation as universal rollback.

No public protocol, persisted format, schema, installed dispatcher or fleet transition is introduced here. Original Ruby remains operational. Reverting software cannot undo consumed input, printed bytes, authentication requests, earlier G1 file replacements or terminal effects. Real pipe/TTY/restoration, mixed-version/provider and package behavior remain unverified gates below.

Complete assigned history, repeated streams and migrations
I inspected/matched all 24 chronological raw commit objects, parents, trees, messages and path deltas and the actual final/forward/inverse diffs. The inherited 23-commit diff is exactly the previously reviewed 1196133-byte SHA256 30d7ae36b71944ba90992d03b55921a194acfaf7e29cee8644b4e202b17033ef; all 702 inherited tree entries are unchanged. Reuse of the accepted D1–D7 review therefore covers exact prior bytes and contracts, not an assumed same-name branch.

Chronological capabilities:
01 9f7e5ee42ed72af1c7781f85d955caf8b778c7a3 — local R1
02 d2b276da171382d515d1032332986c44321d4c2c — remote/unified R2
03 4ce362f690bd73eb15f8523e57e141c44cd0f95c — corrected SSH
04 707c56352d6ca5207d91bc4e200f5987a5b2a7e9 — reader/listing
05 ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 — ordered mirror log
06 319315ed0cbaecaaaef7712d842f86c980d2bff8 — raw resolver/cache
07 916def5d6b8685212739dbf69123a670699b10a7 — private pager
08 53c0845a7365997326ceac6fc6f78295b1e711e2 — ordered JSON
09 1dd4e02ae1fef034af1741bf520b6973a7d811e9 — private comparison
10 19f531f583b093764397c03f0c01a714779f56c7 — shared child ownership
11 0eb4fe5fe05d4af5ccc7d90e40d0e939815efd17 — Linux Basic
12 c3348a554a633d73fcb4fe7d50d1b3b637550213 — live view/console
13 e763a1e846f9aa946fe358b774e60d0f70a3df9b — family progress
14 14b180fb3d6fc16cec3fdccc06f4921911383c6e — pinned width
15 2f61e833a160725e60e592a0651c907b537fea0d — live terminal/resize
16 1d0458dfd64d7ba150f6805c07fa90741b2edda0 — shared input wait
17 1dd8026b1167e45fd449b46889f30e6074135b79 — D1 typed projection/files
18 0f2ea598e92ea5ad2f919ac370f9dc8d927fafd8 — D2 final shared formatter
19 87ac47f4d9099bb7d7050c703f465822962fe0b0 — D3 consumer verification
20 b3878212369baf81a2913b106aafcf50bc1cb2f7 — D4 lazy provider
21 875e1ac546854a0054d73e707fadae537b9bee76 — D5 invocation bindings
22 c8d20e80ed8d18c7fc1a9ba2d505fa00cbe73579 — D6 core composition
23 603e19d70d159da85bb3cfa479cd536c0bee5ff9 — D7 prompt
24 28d7f05ce220ef29ee96b25eabb499dccefbbdb9 — GP-LINUX

No obsolete approach, fixup or transitional source requiring consolidation was identified in the assigned full 24-capability range. GP-LINUX introduces its final contract directly; precommit fixture/assertion changes are not a committed obsolete stream. D1 remains usable through D4's lazy provider. Basic remains an actual consumer of GP-WAIT, now also used by this prompt; the extraction did not leave a parallel obsolete wait owner.

G2C-H1 remains satisfied ONLY for the selected MAIN formatter assembly: D2 introduces final corrected formatter semantics directly, without the obsolete b14-then-ec071 follow-up stream. This conclusion neither alters nor certifies frozen older branches. Pre-bbde and eventual whole-rewrite assembly remain separate history gates.

No repeated dependency/channel/input/pin/lock/generated update stream was found in the full range. The pager resource snapshot is one fixed import, and SSH getent packaging is a functional capability rather than pin churn. The distinct capability split is justified; supporting tests/comments/notices remain with their owners.

NO MIGRATIONS in the new unit or complete assigned 24-commit range. There is no schema/state-conversion lineage or transitional migration to preserve, and no merged/released/deployed/externally consumed migration boundary was inferred. This does not certify whole-product rollout or recovery.

Independent binding and recorded verification
Lead packet: work/2026-10-09-evaluate-confctl-rewrite-language/go-gendata-linux-prompt-source-review-packet.md, 18174B, SHA256 be66d68c631690d6038fad8241b18ec60cd5da1d31fe67bcafc9a561783efdc0.
Owner root: /tmp/2026-10-09-evaluate-confctl-rewrite-language-gendata-linux-prompt-implementer3-v1.
Completion: 12037B, SHA256 27b3b7d429aa465398c3961d64763324e64fc73bf314667f797599ed235cc795.
Artifact manifest: 2429464B, SHA256 476635df1f2fb80921a934aec455257592ca100be659a69922b3172a5f818825.
SHA256SUMS: 1102277B, SHA256 25958bb67137cfc9727588ddb65386d0433f5180331ac3a08150d62be7889c21.
Release: 2525B, SHA256 bd14d3411034cf54b2dc9d4ec3b6bd2bf214b91f6fb36d4142977ccd28ff9bb1.

Across this continuing review I independently matched all 8412 artifact rows/62964383 bytes and closed payload census, all 705 current disk/type/mode/byte/hash/computed-blob/tree/stage rows, all 702 protected entries, 14 guidance/44 input/40 control descriptors, checked/staged/committed/final source bytes, current raw index versus separate stage projection and all 56 actual raw object/path/diff streams. Source modes and snapshot-copy modes were checked against their separate owners. Nominated original source/archive/member hashes and exact notice blocks were also matched. These binding observations are evidence, not the substantive source verdict.

Unit diff: 56470B, SHA256 dfe71898515930f0427d3cca438068b108b3ab6542105f16448c6902c10a0d6f.
Full bbde..head diff: 1252603B, SHA256 3807970db42f6e54a61dace11d324807bc77da6b6c2d27f6e6ee4cc6dc84c8e6.
Composition diff: 329816B, SHA256 8293df0d609395b96ebc903a968840f01142ec48663b59e47e134bd7dee48729.
Raw index: 80360B, SHA256 193aba5b617b639b6eb2f05d0224310ecfb4dc1b4e7a61b79117e8108b743052.
All corresponding inverse diffs matched. No uncaptured historical UID/inode/mtime/ref/global-state equality is claimed.

Read actual literal argv, selected environment, native source CWD, DEVNULL stdin, separate full stdout/stderr and statuses. Final pass3 has 30 exact selected top-level groups with no failures/skips: new10 native0/package .044s; UI11 native0/.024s; core9 native0/.245s. Recorded outer durations are 1.2221285086125135s, .7197628561407328s and 1.473067270591855s. Vet core/ui native0/1.3738642912358046s, exact two-file gofmt-l empty0/.03429859131574631s, and no-unstaged/staged/unit/composition/inherited/full whitespace receipts pass.

Ordinary bundle exec git commit -F native0/3.887201763689518s; Nixfmt/message checks pass. Bundler constant warnings and TextWidth line10 advisory remain, with maximum body width within 80. Hooks are not Go semantic or original-parity evidence. Go1.26.5/GOTOOLCHAIN local/offline module route/current-lock gcc15.2.0/default CGO and retained own cache are the recorded environment; this is not hermetic-network or actual provider/native proof. I ran none of these checks.

Failures and capture limits retained
- Pass1 new tests native1: fixture POST /device conflicted with unchanged coreGDDescription PUT. Nine other new groups passed; UI/core were not run after that failure. The exact failed source/streams remain. Only the new fixture changed for pass2; pass3 adds finite assertions. No production/old-test/Expected/normalizer alteration or invented pre-fix runtime failure.
- Delivery-command native1/FileExistsError occurred before launching the colliding full-whitespace capture slot. Resume used distinct capture names and already completed evidence; no semantic replay.
- Incidental wrong-CWD read, local ec7_scope_read placeholder and first setup-launcher output-only/session-ID gap remain. Child receipts do not reconstruct missing outer completion/separate streams, historical stdin or namespace metadata.
- Lead binding attempt1 native1 compared copied snapshot mode0644 with source executable mode; continuation-v2 corrects the reader's comparison, not source. Old copied-environment superseded-generation refusal is coordination evidence, not an application check or repaired environment.
- My own static readers had a notice-slice assertion error (12efb2), an absent pass1 UI-receipt assumption (e04a31), and an extra nonexistent core.go search operand (930dd7). Narrow corrected reads resolved the inspection questions. Truncated broad read output was recovered in bounded reads. None is an application test result; no missing execution or stream was reconstructed.

Residual gates
1. Actual pipes/ppoll/ioctl/TTY/PTY, HUP/EINTR/SIGINT/foreground behavior, noecho and partial restoration, real notifier termination/descriptor identity and stable-lifetime enforcement; hostile descriptor/SIGKILL/arbitrary callback termination remain outside the guarantee.
2. Installed cfmakeraw/libc/io-console/ABI/platform behavior, actual Ruby encoding/readconv/buffer fills and original/mixed input equivalence. The selected explicit mask and UTF8/no-readconv/fill policy remain accepted source differences.
3. Native Basic→Ask/provider/G1 integration, provider authentication/network/deadline/clock behavior, warning-c6 synchronous sink, log/Process policy, race/full-module/long/package checks and installed notice binding.
4. Public CLI/Engine/registry/prose/availability and eventual whole-rewrite history/full29 acceptance. No GP-LINUX native/public/package readiness follows from source scripts.

I2 remains BLOCKED; full47 remains unaccepted; full29 readiness is unchanged. Held I2/I3/79393, Expected/normalizers, historical captures and other-owner WIP were excluded. Original Ruby remains operational. Lead owns disposition, records, remediation if later needed and subsequent verification selection. No merge/push/deploy/default/lifecycle authorization is supplied. Session remains open.

Delivery identity
Immediately before delivery I rechecked dev-session current, environment identity, live retained roster and native context, plus exact head/tree/sole parent/branch/clean source/index binding. Session slug matches; DEV_SESSION_SLUG and DEV_SESSION_WORKSPACE are both absent, so the trusted thread binding applies. Roster revision67: reviewer0/index0/ready/purpose review, gpt-6-astra/xhigh/read_only. Native thread 01a12199-a802-7142-b4ea-972500f82470, turn 01a13bc0-662b-7cd3-99a5-9a9c821879af, gpt-6-astra/xhigh/read-only, approval never. No override/fallback/delegation.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/