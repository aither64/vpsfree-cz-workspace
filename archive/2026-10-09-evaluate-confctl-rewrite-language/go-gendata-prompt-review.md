FINAL independent private gen-data prompt review — High risk, all four mandatory lanes. Completed at4508c8bf8caad037d1d293517cb058ad4f4b12af.

Findings ordered by severity:
- Blocking: none.
- Important: no new prompt-source finding. Existing G2C-H1 remains applicable to the inherited formatter history and remains open for final assembly under the lead's explicit recorded disposition. It is not a request to modify these frozen ancestors.
- Advisory: none.
NO NEW FINDINGS in the three-file prompt capability. This conclusion covers the accepted private callback contract, not native terminal, warning, public authentication or whole-product readiness.

Exact reviewed unit:
Root /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-gendata-prompt; branch2026-10-09-evaluate-confctl-rewrite-language-gendata-prompt. Clean HEAD4508c8bf8caad037d1d293517cb058ad4f4b12af, tree4bb54b8f449529530b59586b423d352373bd775c, sole parent/genuine base65e964ae0fb55a2c12cffeba5b65ad201fd15686. Exactly three NEW regular0644 files/1045 additions, no existing-source edit;623 current entries and620 protected predecessors.

Source bindings:
- internal/ui/gendata_prompt.go5530B SHA2562a5eb85feefe95e7214ee9800d2505c0569404e87a7165eddd4f24b46c54641e.
- internal/ui/gendata_prompt_test.go26281B SHA256e423e16475dd84501f16e811d2eaaefbe5695d22eb7001d5b3e3f26bfacec738.
- internal/ui/gendata_prompt.NOTICE4583B SHA2569c7778acf3bdf18d5e2c2cec7ce4d2ed8a1563873bc5233729adc3b15e67e57b.

General lane — no new finding.
NewGenDataPrompt at gendata_prompt.go:40–43 copies bindings without access or validation. Ask:50–87 preserves one literal label write, reached Flush, then only the selected input branch. Missing callbacks fail lazily; unused bindings remain optional. write:90–101 preserves explicit writer-error identity, converts a mismatched nil-error count to io.ErrShortWrite and never retries a suffix.

line:104–126 distinguishes complete first-LF lines, final nonempty unterminated EOF, exhausted empty EOF, non-EOF primary errors and malformed callback shapes. It validates successful raw lines only after the representation/error boundary; invalid partial bytes accompanying another read error do not replace that primary. CRLF/bare CR and wrapped EOF are deliberately distinguished; echoed input adds no success newline.

protected:129–175 retains the source edit sequence: BS/DEL remove one codepoint, Ctrl-U clears, literal Ctrl-C returns the private sentinel, CR/LF or empty EOF end normally, and ESC consumes exactly two additional callback results. Discarded candidates receive shape checks but no UTF-8 decoding or edit/interrupt interpretation. Even first-discard EOF does not skip the second call. Ordinary appended candidates must be valid UTF-8 and exactly one codepoint. One Flush follows every successful nonbreaking iteration, including empty edits and ESC; no loop Flush follows termination or failure.

Ask:66–85 retains the Restore capability even when BeginProtected returns an error; acquired Restore is called once without context, and its error supersedes the earlier result/error. Missing Character after successful acquisition still restores. Failed entry/read/edit/iteration Flush/restore produces no success LF. Normal protected completion restores first, writes one LF, then Flushes; write failure skips Flush, and final Flush failure leaves the already printed LF. There are no eager/trailing ctx.Err checks, so successful callbacks on canceled context retain their specified effects.

All741 test lines were inspected. The eleven groups at gendata_prompt_test.go:146,177,200,240,282,336,356,404,503,559,689 exercise inert/copied construction, raw/token/control/invalid labels, line representations, Unicode/codepoint edits, escape discards and failures, protected EOF, reached encoding, write/Flush failures, partial acquisition/restoration priority, canceled-context behavior and retained shared read-ahead. Assertions avoid printing answer/candidate/arbitrary error contents. The single buffered-memory reader case proves the injected-owner contract for its valid fixture; it is not a production decoder or fd0 proof.

Architecture/repetition lane — no new finding.
The new owner is a finite synchronous prompt state machine. GenDataPromptIO/GenDataProtectedInput at source:11–33 express borrowed writer/input/Flush and acquired restoration explicitly. No reader, goroutine, fd, global signal handler, Process wrapper, terminal abstraction, auth parser, logger, credential store or transport was introduced. Line and Character are required to share retained read-ahead; sequential calls, nonnil context and stable borrowed resources are explicit preconditions.

The existing provider remains the owner of stripping and safe authentication errors: internal/gendata/auth.go:93–105 strips successful raw answers; on any prompt error it returns ctx.Err if observable or fixed “authentication prompt failed”, then Authenticate:107–142 wraps that boundary. Ask's restore/read/interrupt identities therefore do not become public native status or diagnostic identities. The ui package does not import or duplicate that owner. Actual consumer search finds no production prompt binding; CLI leaves at internal/cli/builtins.go:159–161 remain unavailable. G2C binding/core files are absent on this65e-derived branch; their later reviewed integration is not inferred.

I checked the actual original GenData user/password/challenge call sites, HighLine3.1.2 ask/question/terminal/import/statement/template paths, and relevant io-console0.9.4 getch/mode/restoration route. Source HighLine#get_line_raw_no_echo_mode and Terminal#raw_no_echo_mode_exec support the edit/Flush/outer-ensure order. IOConsole#get_character rescues ENOTTY around the whole getch(intr:true), not only initial terminal probing. Nothing in this private owner supplies or simplifies that future native operation.

Scope/proportionality lane — no new finding.
The three files form one capability: implementation, finite owning tests and required derived-source notice belong together. The unit follows the accepted three-new-file scope without a C-P import, native placeholder, general HighLine facilities, warning edits, public dispatch, package/default change or unrelated instrumentation. Tests use memory/scripted/channel-controlled callbacks rather than adding production test interfaces. Owning API/invariant comments, tests and NOTICE explain the selected private behavior; public prompt/warning/recovery documentation and installed-notice delivery remain due at the later composition boundary.

The only selected behavior differences are literal labels/no ERB, reached valid-UTF8 answer admission/codepoint edits, and acquired saved-state/partial-entry cleanup. Literal labels are intentionally not sanitized against terminal controls. No policy from Basic/view is silently imported.

Risk/compatibility lane — no new finding within this boundary.
Prompt output occurs before reached input and retains partial bytes on failure. No input is echoed by the protected loop, no answer is accepted on errors, and fixed binding/encoding/interrupt errors contain no answer or label content. Arbitrary callback errors remain private and unchanged until the existing provider's redaction/context boundary. There is no transcript or logging callback, environment credential route, shell execution, retry, repair or compensation.

Restoration is an attempt through the supplied capability, not a native state-restoration certificate. The prompt neither guarantees borrowed callbacks terminate nor repairs a failed restore. The contract does not support concurrent Ask, hostile callback panic/descriptor mutation, forensic erasure or termination after SIGKILL. These are not promises established by a synchronous test pass.

NOTICE: the full343B HighLine LICENSE and full2427B Ruby conditions from the nominated io-console COPYING each occur verbatim exactly once. The notice identifies HighLine3.1.2, Gray II/Greg Brown, source paths, Gray Productions2005/2006, the Ruby-license choice and translated/changed behavior. It does not assume MIT or GPL2-only licensing. Project LICENSE and all predecessor notices are unchanged. No io-console C implementation is copied; any later derived native owner and package installation retain their own actual licensing obligations.

Independent source/evidence binding:
I independently matched all1040 artifact rows/18995037B to artifact-manifest.json, all623 current disk/type/full-mode/UID/GID/inode/device/mtime/hash/Git-blob/index-stage rows, all620 protected predecessor rows, and the complete staged623 source projection. Actual before-format/check-attempt1/owned-source records bind the same three final files. The accepted53357B design SHA256524c3d93dbfae4b67c289391df6e7e96bd23d32173cc21b60c3a2d3157e0cb3f and all21 nominated unchanged source hashes match. Full completion/handoff/release and their recorded limitations were inspected, not treated as review conclusions.

Current own metadata/common config,24 hook records and15 nominated provider kind/bytes/full-mode bindings match. Source/current raw metadata claims are separate from staged raw-index claims:
- staged index72032B SHA256560fe56692e09b10f7ef3ee07c65dcf85b111fb3fff0795659f0d9b49cc233ed.
- final/current index72101B SHA2561984178b9589bb5fc4ace74b4787f43b32318321a136aa0f7aedef66a412cc80.
- Independently parsed Git v2 indexes each contain623 entries; entry-region SHA2566ccc492fedb072b8fea65406ab013d74d639962dd9d230206a96bba8cdb1506e matches. TREE payloads differ (3384 versus3453B), as do whole-file checksums. Raw index equality is FALSE, not reconstructed from stage0 equality.
- The symbolic HEAD bytes remain consistent; own-ref advances through the actual committed source. No equality claim for unchanged ref contents across the commit.

Provider ownership observations remain scoped. This reviewer's current sandbox observation matches the owner's recorded65534/65534 for the three store entrypoints; the lead separately observed0/0. Their kind/bytes/full mode match. Neither observation establishes historical chown/drift or cross-namespace UID equality.

Actual read-only Git full-index/binary diff bytes match:
- unit38225B SHA256f2b2e5a95b2a4d71e8a3c3482773bc96c52e438785214fc12d1c3f14ed960923.
- unit inverse38237B SHA2563147c3114d863b5f16cfa91b083a08bf617736da7f2f2a055ab927da276722bb.
- full assigned final223241B SHA256a7d653fb7d1dfbc8a63b57a4393c80bdf062d92887058b548f22f871498c7717.
- full inverse223370B SHA25664bcea89c5b4d736745381aa55ecfe195c4c1b807bd74983a3f204413c934376.

Completion6195B SHA256dfefa04513dff99a82c9227ca513d76620f42e9040b60b7886530a9cb17038e1; handoff85699B SHA256c183f87d732510c11a5286b66a74fc250c935789fb59e3d727f0711d82c6c5bb; artifact manifest390098B SHA25692fdb2bb804c950a8fd2628bfd9ba9c89135d3a4bb66252f563fdec7318a329a.

Checks and failure limits:
I read all73 command receipt argv/status records, their common selected environment/native CWD/DEVNULL contract, actual selected check/setup/commit separate raw streams, and the recorder/trust-query source without executing it. The exact UI selection is declared Go1.26.5 test ./internal/ui -run ^TestGenDataPrompt -count=1 -timeout=45s, eleven actual top-level groups, native0/package0.017s/tool10.831681s. UI vet native0/2.789339s; two-file gofmt/list output empty; staged/unit/full whitespace pass. Ordinary git commit-F native0/1.855885s passes unchanged Nixfmt and message hooks. TextWidth advisories on lines3/4/8/9/10 remain; actual maximum74 satisfies the80-column rule. Hooks do not establish Go semantics or original parity.

Setup bundle/list-hooks/read-only signature verification pass with retained Ruby/Bundler constant warnings. No sign/install/config/plugin/bypass is inferred. Recorded defaultCGO1 and CC=gcc are Go environment fields, not compiler-availability/execution proof. Local/offline cache settings and a selected inherited environment do not establish hermetic isolation. No review check was rerun.

The guessed creation-invocation lookup1, absent-ui rg2 and postcommit raw-index-equality assertion1 remain transport-only historical failures; no missing outer streams were reconstructed. Source census cat-file subprocesses in evidence.py lack individual saved stream receipts; current independent binding does not manufacture them. Lead's additional provider-UID assertion1 and preassignment socket-variable mistake1 are separate coordination failures, not source/semantic/hook failures. The corrected evidence interpretation does not erase those failures or require source replay.

Complete assigned history/streams/migrations:
The actual chain is SIX commits frombbde13f86ff6dae3f63c3b4de7ad5446a2907851:
1. b14e461b63d3953ba273c157dd46ed44ef85ea6a — shared ordinary-key formatter.
2. abeb8cdb897d317e27567f59ed55d8111a436c2b — G1 projection/fixed files.
3. ec07106fadddab33c96ba5830add134690cb9290 — shared scalar/list/key corrections.
4.1bf325466713bfcc8614ba900339c31fb711625a — formatter/G1 consumer verification.
5.65e964ae0fb55a2c12cffeba5b65ad201fd15686 — corrected G2P.
6.4508c8bf8caad037d1d293517cb058ad4f4b12af — private prompt.

I reverified actual raw headers/messages/path deltas and final bindings; reused the completed G2C assessment only for these exact unchanged inherited objects/bytes. This new unit has no obsolete/fixup/transitional implementation and its source/tests/NOTICE bundle is coherent. The entire assigned chain is NOT yet consolidated: G2C-H1 remains, including b14 extension.go:483–497 accepting reserved ordinary keys before ec's correction (final extension.go:501–507). Final assembly must introduce the corrected shared provider and its owning regressions directly; coherent separate consumer verification may remain where useful. The accepted deferral preserves frozen evidence now and does not establish a supported intermediate semantic boundary.

No repeated dependency/channel/input/pin/lock/generated-artifact update streams occur in this assigned range. The formatter follow-up is handwritten source evolution, separately subject to consolidation. NO MIGRATIONS in the prompt unit or complete six-commit range: no schema conversion/transitional migration lineage or nominated released/deployed/external migration boundary. No installed default, protocol/fleet transition or coordinated upgrade is introduced here. Pre-bbde and eventual assembled rewrite history remain separate gates.

Residual prerequisites:
Native configured termios route, per-character getch(intr:true), saved-state/partial-apply restoration, shared retained original fd0 buffer, descriptor identity, finite poll/wake/join cancellation and whole-getch ENOTTY fallback remain unimplemented/unverified by this unit. Later native tests must expose the possible consumed-character then restore-ENOTTY then second getc consumption; an upfront isTTY shortcut or Basic's no-fallback policy would not satisfy that source boundary. Actual pipe/file/PTY/input-disconnect/signal/status/error-order observations, original HighLine comparison, protected-input encoding differences, warning synchronous failure composition on exact reviewed G2C+prompt, safe exclusive Engine/CLI/log/registry binding, real provider/proxy/version behavior, package/notice installation and mixed-version/public checks remain separate. Ask's private sentinel identity does not establish native/public Interrupt equivalence. Software rollback cannot erase printed/consumed bytes or undo later API/file effects.

Identity before access and delivery:
dev-session current exactly2026-10-09-evaluate-confctl-rewrite-language; DEV_SESSION_SLUG and DEV_SESSION_WORKSPACE both absent, trusted workspace/thread binding applies. Native thread01a12199-a802-7142-b4ea-972500f82470; active turn01a13a4d-fbec-7fa0-85a6-78f88de442ea; current native and live own reviewer0/index0/ready/review retain gpt-6-astra/xhigh/read_only, approval never. No overrides/fallback/delegation or whole-roster-revision assertion. Guidance/mandatory skill/all four references and applicable documentation/handoff instructions were applied; unchanged exact related context was reused.

Read-only source/artifact/hash/Git inspection only. No studied Go/Ruby/provider/native/TTY/network/child/test/build execution, other-owner WIP/I2/I3/held79393 access, or source/index/ref/evidence/tracking/portal/lifecycle write. Lead owns disposition and recording. I2 remains BLOCKED, full47 unaccepted and full29 not ready. No public/default/product/branch/merge/deploy/operational readiness is granted. Session remains open.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/