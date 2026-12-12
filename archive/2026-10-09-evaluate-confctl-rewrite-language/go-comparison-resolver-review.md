FINAL C-R independent committed-unit review: NO FINDINGS. No Blocking, Important or Advisory findings in any of the four assigned lanes. Overall risk High. This concludes the bounded resolver source review and complete assigned six-capability history assessment; it does not establish public comparison, runtime or whole-product readiness.

Exact reviewed binding:
Session 2026-10-09-evaluate-confctl-rewrite-language; workspace /home/aither/workspace/ai/vpsfree.cz.
Worktree worktrees/<slug>/confctl, clean HEAD 319315ed0cbaecaaaef7712d842f86c980d2bff8, tree b7217e287958ed4380464e29c8ddefb534559c05, sole affected parent ac2afe17ebc9722e3d6a02540465b5eb367ed6a1.
Exactly internal/inputs/selection.go and selection_test.go changed: 259 additions/19 deletions.
Read the complete corrected lead packet, direct source assignment, accepted comparison brief, owner completion/delivery/check/hook/protection/history/failure records, actual source/tests and reached Go/Ruby consumers. Applied mandatory-change-review and all four full references with applicable workspace/repository and documentation/handoff guidance. Reviewed directly, without delegation or studied execution.

Distinct lane conclusions:

1. General — NO FINDINGS.
At 319315ed internal/inputs/selection.go:234–282, Resolve delegates to InputInfo and retains its existing metadata decode, unavailable-info/missing-role errors, nil/false checks and raw input values. InputInfo returns the metadata evaluator's actual byte slice/error, including partial bytes with an error, without decoding, reencoding or memoizing metadata. Exact host membership precedes matching string aliases; Unknown machine prevents metadata dispatch; the literal fmt.Sprintf installable is unchanged.
The local mapping at selection.go:264–268 is published only after the existing decode helper completes its suffix-EOF check (internal/inputs/lock.go:66–79). Failed evaluation/decode leaves the resolver cache unset, while a successful map survives later metadata evaluation or decoding failure. This correctly fixes the explicitly selected prefix-cache defect without another parser.
The six added test methods at selection_test.go:144–370 retain the two earlier resolver tests and cover rejected/trailing mappings followed by a different host, ordered/exact-number raw bytes, host/alias collision, unknown host, repeated metadata demands, malformed raw passthrough, metadata/key evaluation errors and context-error identity, retained keys after metadata decode failure, literal key formatting and existing role values/truthiness. Owning API/cache comments adequately document this private seam; the unchanged experimental README makes no new comparison availability claim.

2. Architecture/repetition — NO FINDINGS.
MachineResolver remains the sole machine-key lookup/cache owner; Resolve reuses its raw method. The existing number-preserving complete decoder remains shared rather than copied. Core's inputResolver/inputJSON at internal/core/inputs.go:24–36 still bind the same evaluator, Engine context, settings/flags, Root and Nix child owner. Existing actual mutation consumers at inputs.go:276–288 and :385–399 still resolve before Update/Set and return errors before either mutation call.
Repository-wide consumer discovery finds no additional production InputInfo caller at this head beyond Resolve; new direct callers are tests. Future comparison owns ordered metadata interpretation, per-host rescue/cancellation and its eventual adapter. Original lib/confctl/nix.rb:82–83, :328–329, :336–356 and :571–587, plus lib/confctl/cli/inputs/machines.rb, corroborate the owning lookup/evaluation and input-selection boundaries. There is no second evaluator, key map, metadata cache, normalization layer or process abstraction.

3. Scope/proportionality — NO FINDINGS.
The two-file commit is one coherent raw resolver capability with the expressly authorized publication correction and its supporting regressions. The cache correction belongs to the shared path exposed for repeated host demands; it is not an unrelated cleanup. The patch adds no generic retry, validation framework, concurrency policy, public comparison handler, pager, decoder export, package change or unrelated consumer edit. Malformed metadata is deliberately returned raw for the later consumer, not silently admitted as a decoded product contract.

4. Risk/compatibility — NO FINDINGS within the selected source boundary.
Existing Resolve callers preserve errors and values before persistent effects. Evaluation/metadata errors are not converted into success, unknown host cannot select an arbitrary metadata request, and rejected key JSON cannot supply a cached prefix to the next demand. Literal installable text remains an argv element through the existing Engine.nix owner (internal/core/engine.go:99–144), with no shell concatenation introduced here.
The new raw API preserves whitespace, order and number tokens and therefore avoids information loss before future ordered decoding. It intentionally does not certify metadata shape, synchronize concurrent callers or change the evaluator's own settings/cache/error policy. Existing unusual key formatting/nonobject diagnostics remain source boundaries; the publication correction and finite tests are not a claim of general malformed-byte Ruby equivalence. No persisted format, credential, transport, SDK, dependency/pin, Nix option, process/terminal owner or normal operational default changes.

Independent artifact/source bindings:
- All 87 SHA256SUMS rows matched actual regular artifact bytes; SHA256SUMS remains 47582f4ba5d57c7b5940092929e334eb585972da2431a154c8e6cca0ec1d9fb7.
- Both owner source rows, parent preimages, saved before/after files, current 0644 files and committed blobs matched.
- All 637 tracked current files matched HEAD bytes/types/executable modes. All 635 protected parent tree mode/path/blob entries remain identical.
- Current stage tuples equal index-after.bin and index-staged.bin; all 635 protected index tuples match the saved predecessor. These artifacts contain git ls-files --stage -z projections, NOT raw Git index/stat/extension bytes. No raw-index equality is certified.
- Actual full-index/binary unit diff is 11723B/SHA256 43a8792c7ae36f261ab753e3a9d7a6507c9820ccb77c123821ef494ebcd0768b.
- Actual complete assigned full-index/binary final diff is 296966B/SHA256 93cf16fb116141dbe63ebe18bcdb6521b29af34d9c9194b60c7c7ac83af84149.
- Both current predecessor hook hashes/modes match their receipts. Saved immediate pre/post ref snapshots differ only at the owned branch; this is a historical observation, not a whole-canonical-ref stability promise.
- The accepted C design hash remains 5d40c7c9f8cd5a007bc022bf549ebad5b140f3259883e950ab717d56c7a971c5. Aggregate check stream fields match the separate raw artifacts.

Complete assigned history / consolidation / repeated streams:
Assessed bbde13f86ff6dae3f63c3b4de7ad5446a2907851..319315ed0cbaecaaaef7712d842f86c980d2bff8, all six chronological raw headers/messages/path deltas and the final 43-path/7435-addition/150-deletion patch:
9f7e5ee42ed72af1c7781f85d955caf8b778c7a3 — corrected local R1;
d2b276da171382d515d1032332986c44321d4c2c — remote/unified R2;
4ce362f690bd73eb15f8523e57e141c44cd0f95c — corrected SSH import;
707c56352d6ca5207d91bc4e200f5987a5b2a7e9 — reader/listing integration;
ac2afe17ebc9722e3d6a02540465b5eb367ed6a1 — C-G ordered log seam;
319315ed0cbaecaaaef7712d842f86c980d2bff8 — C-R raw resolver.

The complete previously reviewed five-capability final patch is byte-identical to its accepted ordinary-diff hash 7cde3498da9d242cd3f37089be8a2f334f332f805c82e863eb9ea428e8507d41. All its 41 full-index file sections are unchanged in the present final patch; only the two C-R sections are added. Earlier conclusions are retained only for those exact unchanged bytes. All 30 introduced files retain their introduction blobs. The four multiply touched paths (experimental README, builtins, registry, core CLI) accumulate distinct SSH and reader consumers; they do not retain superseded implementations.
NO obsolete approach, redundant fixup sequence or transitional shim remains in this assigned range. The C-R correction concerns preexisting resolver behavior, not an obsolete intermediate implementation introduced by these six commits. NO repeated dependency/channel/input/pin/lock/generated-artifact update streams require consolidation. The SSH getent wrapper/fixture additions are a capability dependency, not a repeated pin stream. Pre-bbde history and future assembled rewrite history remain separate readiness gates.

Migration conclusion: NO MIGRATIONS. The new unit and complete assigned six-commit inventory contain no schema/state conversion, transitional migration or migration lineage needing merge/release/deployment/external-consumption retention. Generation readers preserve existing records; C-R changes no persistent state format or rollback contract.

Recorded verification and preserved failures:
- Selected Go1.26.5 test ./internal/inputs -run '^TestMachine' -count=1 -v is native0: eight top-level resolver tests, package0.016s, outer1.532012389972806s. Inputs vet0; format output empty/native0; whitespace0, including recorded postcommit unit/full-range checks.
- Exact argv/CWD and recorded environment fields were inspected. The runner inherits its environment and records selected fields; these are not a full hermetic environment or network-isolation proof. The module has no external module dependencies. Pure injected Eval coverage establishes no real evaluator/Ruby/provider/Nix/Git/SSH/TTY parity. Existing core adapter tests were inspected, not rerun or represented as fresh C-R evidence.
- Normal bundle exec git commit -F is native0, outer3.8357415944337845s; raw pre-commit Nixfmt and message hooks pass. Retained Bundler constant warnings are not hidden. These hooks are not Go lint evidence.
- Expected pre-fix poisoned-prefix regression remains native1, package0.013s/outer1.4307061061263084s, with actual raw failure and original regression source retained.
- Message-width wrapper failure occurred before Git/hooks. The initial text/factual failure record remain; only wrapping changed. The hooksPath query's native1/empty result means unset, not failed hooks.
- Separate coordination disclosure: the lead packet initially referenced absent failures.md. The corrected complete packet points to completion.md/delivery.json failure fields, message-preflight-failure.json and commit-message.initial.txt; its preimage is retained. This was a packet-reference error, not an application test failure or an owner/source/raw-artifact change.

Residual gates:
Future C-A composition and public comparison integration, ordered consumer normalization/error/cancellation behavior, actual evaluator/provider/backend/package checks, full inputs/core/module/race coverage, original/mixed/installed comparisons and native terminal behavior remain separately selected work. The raw seam and synthetic errors do not establish those outcomes. I2 real optional-commit/editor/job-control/cancellation remains BLOCKED; full47 is not parity. No public C/B1/full29/default/merge/deploy or whole-product acceptance follows.

Immediately before delivery, current again returned the exact bound slug. Both DEV_SESSION variables remain absent under the trusted workspace/thread binding; CODEX_THREAD_ID and native session_meta.id are 01a12199-a802-7142-b4ea-972500f82470. Latest own native turn 01a13996-f7c0-77b2-a37f-61ea29f34e2c records the exact tracking cwd, gpt-6-astra/xhigh, approval never and read-only sandbox. Live own row remains reviewer0/index0/ready/review/gpt-6-astra/xhigh/read_only. Final clean HEAD/tree/parent rechecked. No override, fallback, delegation, studied check replay, source/index/evidence/tracking/portal write, other-owner WIP/handle79393 or lifecycle action.

Lead owns disposition and recording. Session remains open.
Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/