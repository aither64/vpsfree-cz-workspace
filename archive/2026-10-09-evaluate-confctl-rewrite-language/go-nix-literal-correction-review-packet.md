# T1a shared literal correction: affected final review

Retain reviewer1 for final committed correction of T1A-F1/F2/F3. Reassess
general, risk/compatibility and materially affected architecture/repetition;
the original scope lane is unchanged and does not rerun automatically. The
new shared scalar/list contract and explicit unsupported values affect SDK/RPC
as well as docgen/G1, so this requires affected review under step10, not a
rubber-stamp confirmation. All intended correction source and tests are now
committed and focused checks/normal hooks pass. No real Nix/site/backend or
long checks have started for this correction.

Session/workspace are 2026-10-09-evaluate-confctl-rewrite-language and
/home/aither/workspace/ai/vpsfree.cz. Adjacent plan/state and original completed
go-docgen-t1a-review.md retain the findings. Architect correction brief:
go-nix-literal-correction-design.md, 23656B SHA256
985a2ef9769625616fa57d22dd6adb55f5b18da27043481db0aaa1f3af29297e.

Shared provider/correction worktree confctl-gendata, branch <slug>-gendata:

- Correction base abeb8cdb897d317e27567f59ed55d8111a436c2b.
- Minimal shared commit ec07106fadddab33c96ba5830add134690cb9290,
  tree e6a5545b101bc33ae913f9a71dd50e03750174c3, sole parent abeb8cd.
- Follow-on actual consumer and opt-in regression commit
  2387ec00135fa73d68b1e561d1497589b4c6861c,
  tree d25fc95bd98674be1662a97c5f7d983737f070eb, sole parent ec07106f.

Docgen consumer worktree confctl-tooling, branch <slug>-tooling:

- Correction base dfcec00f8ecb2657abab2f53953b02a0ab0f0f49.
- Consumed minimal shared commit 322273ee06ca39f3578c920b44cf322c9e83cc27,
  tree 5626801e2ab377b93f362a190b2c372c7cee8c67, sole parent dfcec00.
- Consumer correction 6c3a85b33e7cb744e828b033fc200d42771bd667,
  tree f56bb0750382e9f385c5d25fe2fa0a846509c421, sole parent 322273ee.

Complete supplied correction ranges are abeb8cd..2387ec0 and
dfcec00..6c3a85b, including every changed file and supporting tests. Complete
owned histories from bbde13f contain, respectively, b14e461/abeb8cd/ec07106/
2387ec0 and 177899d/dfcec00/322273ee/6c3a85b. These are parallel worktree
dependency copies, not two providers for final integration. Minimal delivered
and consumed stable patch ID is 533c2c531706043a30b8bd76c8284cd28817426f.
Four whole changed blobs match; gendata_format_test.go correctly retains the
different baseline G1 integration tests/imports only on its G1 branch. Tooling
imports no G1 follow-on tests or second serializer. Shared fixes will be folded
into one provider in final assembly, owning consumer fixes once, before whole
rewrite history/readiness review. No current branch-readiness claim. No
migrations, dependency/pin/channel/generated update streams or new external
release/deploy/adoption boundary. Assess complete unit history independently.

Accepted correction policies: one Nix-semantic string encoder for all wrappers
and quoted keys; valid UTF8 and representable literal control bytes except Nix
n/r/t/quote/backslash/interpolation escapes; NUL and invalid direct Go UTF8
return errors and empty usable text, including quoted keys/nested values. The
JSON decoder retains its own behavior. Exact nonempty json.Number tokens are
validated by stdlib without float64 conversion; exponent-only mantissas gain
.0; negative numeric list elements are grouped. Finite float64 values retain
FLOAT syntax including integral values and negative zero; nonfinite values
error. No Nix numeric range/exact arithmetic promise. Nine real reserved names
quote the complete private map; or deliberately stays bare, as do true/false/
null under attribute grammar. Each nested map decides independently, every map
sorts lexically, and public default keys remain all quoted. Raw
literalExpression remains a trusted bypass, unexecuted by semantic fixtures.

All scalar/list corrections honestly affect SDK Client.Nix/format.nix.
extension/README.md is the authoritative public contract; docgen README links
it and received the direct lead writing pass. G1 opens/truncates .new before
formatting and retains actual sibling/alias effects with close once/no rename
on error. Docgen finishes rendering before open, leaves destination/sibling/
aliases untouched on formatter failure and emits no partial stdout even after
an earlier option rendered. Do not unify these distinct file contracts.

Provider tests cover source-derived controls/UTF8/interpolation/key/numeric
expectations and errors, all wrappers, actual SDK peer/service and G1 sibling
failure paths. Follow-on fixtures include an explicitly selected real external
site executable test using Client.Nix and a finite opt-in nixliteral Nix
value/type/key roundtrip; neither semantic test has executed yet. Actual site
Rediscover formats before announcing/replacing the ordered netbootable list.
Representative SDK/site consumers remain in scope for affected architecture.

Provider released completion and immutable diffs:
/tmp/2026-10-09-evaluate-confctl-rewrite-language-nix-literal-correction-implementer2-v1/completion.md.
Correction diff31677B SHA256
900bf067d83f885388cbe7f3c031ff2f10f42bffb8fe9873193d719d1a0d9190.
Normal shared/follow-on hook logs and focused checks are retained there and
parent hash-bound. Provider focused correction tests0.131s; gendata/extension
0.047/0.013s; vet/format pass. Follow-on actual G1 errors0.015s and close/error
seam0.009s; tagged compile-only0.010s, with no semantic test selected.

Consumer released completion is confctl-tooling/.cache/
t1a-correction-completion-v1.json. Focused docs/docgen/extension pass
0.042/0.018/0.013s; actual formatter/SDK service cases0.087s; vet/format/whitespace
pass. Mandatory consumer hooks pass without warnings. Shared follow-on keeps
its nonblocking72-column warning, <=80. Full correction diff SHA256
cdc91615041c191d8a7fcb48e632b9a7ef80845cfeb3069a292c04023a6c0be4;
consumer diff SHA256 b50446ce562d4b3045262fdcc1b78fd9106a5a38f0aecc0fd7d816ead8e8529c.
Parent bound all9 committed/disk source rows, all12 evidence rows and all3
unchanged synthetic testdata rows in evidence/
go-nix-literal-correction-parent-bindings-v1.json. Exact scoped WIP/index
snapshot, preimage-only worktree restoration, ordinary cherry-pick and exact
four-file restoration kept all data and made framework stash/reset ineligible.
No bypass/stash/reset/clean. The first parent static binding attempt failed1
because it compared an abbreviated-index receipt hash to a full-index diff;
exact ordinary-diff equality resolves that, with no source discrepancy. The
failed attempt and its raw-recording limitation remain in the binding record.
Prior missing-RuboCop/daemon/SSH setup limits remain
failures in original receipts; no package/devshell/publication pass inferred.

High risk classification remains shared public output and persisted Nix file
effects. Retained reviewer1: Astra/xhigh/read_only, purpose review, native
thread 01a131f4-0f03-7743-9f70-3bd83289294f; no override or nested reviewer.
Read the full skill and the three affected references plus applicable routed
guidance/repository AGENTS. Review only immutable committed correction ranges
and released evidence; G2P provider WIP is outside the review. No writable
tests/Nix/Ruby/network execution or source/tracking edits. Independently report
whether F1/F2/F3 resolve, any new affected findings, history/migration/evidence
limits. Advisory Markdown backend layout remains accepted for T1b and is now
explicitly documented. Ruby remains operational. Whole-product review,
publication/default integration/deployment/cutover and handle79393 access are
not authorized by this assignment. Lead owns reconciliation and later finite
semantic-check selection; session remains open.
