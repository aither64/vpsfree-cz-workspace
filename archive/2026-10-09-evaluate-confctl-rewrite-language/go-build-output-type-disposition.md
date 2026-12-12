# B1b: malformed autoRollback output admission

Recommended disposition: retain Ruby's nil-only output gate and reuse/access order, then admit only string rollback targets for a new record at B1b's private writer adapter. Complete pending metadata and existing constructor accesses before that admission fails. Keep reviewed B1a unchanged. This intentionally changes one unsupported new-record case: no generation-directory/toplevel-link residue is created for a non-nil, non-string rollback value. It also changes the precedence of Save-stage filesystem errors for that malformed case. Lead disposition is required for this material exception; valid-string/nil/reuse/progress implementation can continue independently.

This is a narrow addition to [the B1 writer/build brief](go-generation-writer-design.md), not a replacement for its effect ordering or the C-before-B1 public integration order. Only this new document is authored. No source, existing design, state, plan, fixture or historical Expected is changed.

## Source basis

Inspected immutable reviewed/resolved B1a e813d3d445cb47d00ca90757ce4991374b056216, using Git objects through the registered core worktree. The [B1a review disposition](go-generation-b1a-review.md) identifies that exact unchanged implementation after its overview correction. No active B1b worktree was entered; the premature refusal is attributed to imp5's report, while the target architecture comes from the accepted B1b section of the writer brief.

| Owner at e813d3d | Relevant source fact |
| --- | --- |
| lib/confctl/nix.rb104–181 | Build then batched outputs. Row missing/nil fails at132–140; toplevel and autoRollback are checked only with nil?. List load/find follows at143–144. Reuse sets current immediately. Pending records alone fetch inputsInfo at161–165, construct at166–173, Save at174, then set current. |
| lib/confctl/generation/build_list.rb134–137 | Reuse compares toplevel and inputs only. Incoming rollback is not an equality key or used to repair the existing record. |
| lib/confctl/generation/build.rb51–59,94–115,182–195 | create_flake assigns rollback without a type check and performs kernel-version lookup. Save creates the directory, then toplevel symlink, then calls File.symlink on rollback. A non-string target fails there, subject to earlier constructor/filesystem errors. |
| nix/flake/mk-confctl-outputs.nix418–436,474–500 | Fixed autoRollback output is the executable derivation produced from the helper source, using evaluated per-machine pkgs. The build output map pairs it with buildValue. Successful normal JSON output supplies a path string for autoRollback. This does not prove every custom toplevel value or externally supplied malformed output is valid. |
| internal/generation/build.go184–194; write.go19–35,88–101 | Build.AutoRollback and CreateFlake's rollback argument are *string. Construction accesses configuration identity and kernel links, without using rollback for those reads. Save mkdirs and creates the toplevel link before checking nil and making the rollback link. |
| internal/generation/reuse.go3–12 | FindReusable ignores rollback/metadata/date/kernel/current and returns the first matching toplevel/input map. |

Exact source identities: nix.rb17,067B SHA256 77463f01726f0cfc4606defce1c7924d277643eef7cc754bc2112b4310d870c0; Ruby build.rb5,036B c2abb8eae2c0155870237bc95f11738b5dbc560c52a76bfaad8487d4bca37c03; producer12,992B e9c99b8eb18785ac58bf3957db7d4ba5a7d691dd54d9bad93d1ec966d942e871; Go write.go7,944B f12f0b45dbef8eb5853cedc2638cf9147a05cb18b1b3c3cd3e1b5c01ed03bbac. These are static source observations, not new Ruby/Nix or filesystem behavior probes.

## Exact policy and access order

Apply this decision only to incoming autoRollback's non-string type with otherwise supported B1b inputs. It does not settle unrelated malformed toplevel, row, metadata or input-map cases or add blanket prevalidation.

1. Keep build/JSON/output evaluation and original ordered group/host access. At each first-pass host, extract its output row and both fields. Missing/null toplevel or autoRollback retains the original output error before that host's list load or reuse. Boolean false is non-nil; do not conflate it with missing/null.
2. Load the list and attempt reuse using toplevel plus input paths. Do not inspect rollback type for this decision before reuse. On a match, SetCurrent immediately and record the reused result. Never Save, load pending metadata, replace rollback or repair an old missing link for that match.
3. Append each miss to the existing ordered pending set, retaining the raw decoded rollback only in that private pending/output record. Finish the first host pass before any pending metadata/admission. Thus even a later host's successful reuse can precede an earlier pending host's malformed-target failure.
4. If pending is nonempty, fetch its batched inputsInfo once using the existing deduplicated keys. For each pending host in order, perform the original nil/false per-host fallback and existing metadata adaptation. A batch/per-host metadata error wins over rollback admission. No metadata evaluation for an all-reuse group.
5. Run the existing CreateFlake accesses with the shared build-time sample. For a string, pass its exact pointer/value. For a non-string, pass nil only as the existing constructor's unused optional argument; retain the actual raw value in the adapter, not in Build. Propagate any constructor error first. No second constructor, copied kernel reader or additional preflight is needed.
6. After successful construction, require that the incoming raw target was a string. For a non-string, return a contextual error such as 'HOST (KEY): autoRollback build output must be a string (got boolean)'. Identify the type, not the raw contents. Discard the temporary constructed object without returning it to the result/list and without calling Save or SetCurrent. Nil used for construction must never reach Save as an encoding of this malformed value.
7. For a string, call the unchanged Writer.Save and then SetCurrent and append the result at their existing points. First error stops subsequent pending hosts/groups; it does not undo any earlier reuse/current/save or completed build effects. Do not present partial results as full success.

The type assertion needed to prepare the constructor argument may occur inside this adapter after metadata; it must not itself return an error before construction. A compact implementation uses a local pointer and boolean around the existing typed Create callback, then returns the admission error before the existing Save callback. No new exported signature, target union, raw-invalid Build field, validation callback or process/persistence framework is required.

All strings retain their existing behavior: empty, relative, dangling, unusual-byte or NUL-containing strings are not converted, cleaned, statted or newly rejected by this type gate. Existing constructor/OS/encoding errors still occur at their owned access point. This document does not broaden the accepted string domain or promise those operations succeed.

## Explicit compatibility exception and rationale

For a new record with false, true, number, array or object rollback, Ruby may reach mkdir and the toplevel symlink before rollback's type error. Go now refuses after metadata and constructor success but before that host's Save. No new directory, links, JSON, roots, current or list insertion follows this refusal. This is not whole-invocation atomicity: previous hosts' writes and reuse changes, Nix build effects and completed reads remain.

An already existing generation directory, an unavailable parent or a same-second toplevel collision can make Ruby's earlier Save operation fail before the rollback type error. For this malformed-only branch, Go's admission error wins instead because Save is not entered. Record that difference explicitly; do not claim identical diagnostics or failure precedence. Normal string-target collision/partial-save behavior is unchanged.

The owning producer supplies a helper derivation/path, so rejecting unsupported new non-string output at this typed boundary preserves ordinary producer behavior without spreading malformed state through the reviewed persistence model. Custom fixtures/adapters or an altered producer can still expose the exception and must receive the visible failure. Nil retains its original earlier build-output gate even when reuse would otherwise match. Direct B1a nil-target tests still exercise B1a's later Save failure; they are a different entry contract and stay unchanged.

Exact malformed Save-point emulation is not selected. Passing a substituted nil or invented string to Save merely to create residue would erase the actual target meaning. Adding raw-invalid state to Build, or a new callback executed after its first two mutations, widens an otherwise reviewed writer solely to synthesize unsupported partial artifacts. Although such signatures can be short, they alter persistence ownership and require new B1a semantics/review. The selected private-adapter exception is smaller in contract and review scope. No coercion/stringification, retry, temporary-root repair, cleanup or migration follows.

Persisted six-field records, successful saves, old-reader/new-writer compatibility and R1/R2 consumers are unchanged. There is no new format or coordinated fleet upgrade. Recovery from the malformed-output error is correcting the owning output producer and explicitly rerunning if desired; existing state is inspected as left, not automatically repaired. Reverting the tool does not undo earlier hosts' effects. No rerun or recovery operation is authorized here.

## Owner boundary and finite checks

Imp5 owns the correction in private internal/build/run.go (or its existing private generation adapter) and its tests, within the already assigned plan/run/progress unit. Preserve e813d3d's generation files exactly. Do not edit core, CLI, Process, Nix producer, packages or other owners. No alternate JSON decoder/serializer is introduced. Add a short owning source comment describing the malformed-output exception and link it from the B1b handoff; do not imply the old full effect contract covers it.

Future focused Go checks use scripted existing Eval/Load/Create/Save/SetCurrent callbacks plus actual disposable generation trees where useful. Assert event sequences and effects independently of returned errors:

| Case | Required observation |
| --- | --- |
| Missing/null output row or either field, including otherwise reusable state | Error at the original output gate; no list access for that host, no pending metadata. Earlier hosts' effects survive. |
| Reusable record with false/true/number/array/object rollback | Successful ordinary reuse/current effect; no target-type error, Create, Save or metadata when all hosts reuse. Old rollback/link remains unchanged. |
| New record with each non-string type | List/reuse miss, pending metadata/fallback as needed, exactly one constructor, type error, zero Save/SetCurrent calls for that host. No new filesystem artifacts. |
| Metadata error plus malformed rollback | Metadata failure wins; constructor and Save absent. Test batched error and per-host nil/false fallback error separately. |
| Constructor error plus malformed rollback | Constructor error wins after metadata. No type error replacing it, no Save. Use the existing private constructor path/kernel-read fixture, not host resources. |
| Earlier pending malformed host and later reusable host | Later reuse/current occurs in first pass before pending admission failure. It remains after failure. |
| Pending valid A, malformed B, valid C | A saves/sets current; B completes metadata/constructor then refuses; C is untouched. Preserve group stop and result/error behavior. |
| All-reuse versus mixed group | Zero metadata call for all reuse; one pending batch and source per-host fallback order for mixed records. Do not fetch buildPlan metadata as a substitute. |
| Malformed target with preexisting/same-second directory/link | Leave existing bytes/links untouched; assert the newly documented admission-over-Save-error precedence. No attempted mkdir/toplevel symlink. |
| Valid string regressions | Exact valid save/current order and bytes; existing empty/relative/dangling/OS-failing strings retain their existing constructor/Save points, including same-second residue. No extra validation. |

Keep original observations/Expected/normalizers and B1a nil/partial-save tests unchanged. Add separately named changed-expectation cases for this exception. The quick implementation gate is focused internal/build tests/vet plus the unchanged internal/generation regressions in declared tools; do not claim those checks ran here. Committed B1b receives affected independent review covering order, malformed admission and retained partial effects. B1a needs no semantic rerun/re-review solely because its unchanged API is consumed; normal composition regression remains useful. Longer original-adapter/mixed-state/Nix/package verification remains a separate assigned gate through ordinary watcher policy.

Identity/guidance: exact tracking CWD/current/native0 matched the thread-bound session; DEV_SESSION variables were both absent; live root01a12199-96b2-7773-8d2a-4f54a78c7f6e/member01a12199-9e12-7fb2-9ffa-9bfff18c2b53 retained ready Astra/xhigh/design/workspace_write. Full previously read guidance matched unchanged bytes. All 28 preexisting guidance/held/current-design guards matched before authoring; state/plan remain parent-mutable and excluded. This file is the sole insertion; any later inverse is limited to removing this exact new file under explicit authority. No Ruby, Nix, compiler, tests, probes, source edits, handle79393, held-operation or lifecycle action ran.

Stable session portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
