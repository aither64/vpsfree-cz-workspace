# Shared Nix literal correction: affected review and disposition

Reviewer1 retained Astra/xhigh/read_only, thread
01a131f4-0f03-7743-9f70-3bd83289294f, completed affected general,
risk/compatibility and materially affected architecture review. The unchanged
scope lane was not rerun. Exact ranges: abeb8cdb..2387ec00135fa73d68b1e561d1497589b4c6861c
and dfcec00..6c3a85b33e7cb744e828b033fc200d42771bd667, with provider final
tree d25fc95bd98674be1662a97c5f7d983737f070eb and tooling tree
f56bb0750382e9f385c5d25fe2fa0a846509c421. Full packet is
go-nix-literal-correction-review-packet.md. Identity/native/session/roster67
settings verified; static review only, no semantic execution.

Original T1A-F1/F2/F3 resolved at source level:

- One Nix encoder preserves representable UTF8/control bytes, escapes Nix
  quotes/backslash/interpolation/n/r/t and refuses NUL/invalid direct UTF8.
  Quoted keys share it and propagate errors; recursive failures yield empty
  text. Standard JSON decoding and trusted raw literalExpression remain explicit.
- Validated nonempty exact json.Number tokens avoid float64 conversion, gain
  .0 for exponent mantissas, and negative numeric list elements are grouped.
  Finite float64 retains FLOAT syntax including integral/negative zero;
  nonfinite values fail. Target numeric range/arithmetic is not promised.
- Nine reserved private keys quote their complete map, nested maps choose
  independently and sort; public keys remain all quoted. Bare or follows
  attr ID/OR_KW grammar; true/false/null are valid attribute names.

One new Important T1A-C1 verification finding at2387ec0
internal/core/site_conformance_test.go, accepted for correction by imp2:
fixture rows omit netboot.enable required by actual config0c557149 site.go28,
so ordinary/NUL names never reach Client.Nix; expected file omits site.go39's
fixed auto-generated header. Reviewer2 independently found the same issue and
one additional path within it: Refresh:true freshly evaluates settings before
inventory, but the helper only accepts machinesJson and exits90 at that request.
Consolidate as one finding. Enable intended ordinary/NUL/carried rows, preserve
disabled/exclusion coverage, return correct finite fixtures for both exact
settings and inventory requests, include the actual header and require the
formatter-specific NUL failure with no announcement/write. Production consumer
semantics are unchanged. Fix commit/lead binding remain pending; no actual-site
coverage is claimed. The negative assertion must reject unrelated failures.

No Blocking finding or duplicated downstream serializer. The shared public
extension contract and docgen link honestly document SDK/RPC byte/error changes.
Actual Client.Nix wire shape remains compatible with site's719363dbce6d SDK pin.
G1's render-after-open/close-once/sibling-alias residue and docgen's complete
render-before-open/no-partial-stdout/file preservation remain correct and
distinct. T1A-A1 Markdown layout remains accepted for T1b and explicitly noted.

Reviewer rechecked exact Nix2.34.8 lexer/parser source hashes/grammar for static
unescape/FLOAT/list/reserved-name support; no evaluator result follows. Provider
and consumed shared patch ID533c2c531706043a30b8bd76c8284cd28817426f match,
with four entire changed blobs equal and gendata_format_test differences exactly
the preexisting G1 integration context. All12 provider committed rows/all9
tooling rows/all12 tooling evidence/all3 unchanged synthetic fixtures matched.
Actual passing quick/hook receipts were read, not rerun. Tagged tests are
compile-only. Retained72-column warnings, missing-RuboCop/daemon/devshell/SSH
limits and parent/reviewer abbreviated-vs-full-index binding failures remain
failures/limitations, not altered runtime results. The exact nominated diff
options resolved those hash comparisons with no source discrepancy.

History: both complete four-commit owned series inspected, no migrations or
dependency/pin/channel/generated repeated update streams. Parallel shared
prerequisite/correction copies and pre-correction serializer spellings are
temporary review handoffs. Final assembly must introduce one corrected owning
provider and each consumer once, folding unapplied corrections, then undergo
complete inherited/assembled history review. No released/deployed/external
boundary requires intermediate invalid spellings. No branch-ready claim.

Completed: C1 corrected at1bf325466713bfcc8614ba900339c31fb711625a,
tree ab849f760f2246f903af2a31e36e41a4fac27d7c. Lead inspected the one-file
delta/helper argv/typed NUL assertion, bound test/hook/WIP restoration, then
ran selected finite real Nix value/type/key and actual external-site tests
from immutable exports. Both passed, package0.306s/0.132s. All three wrappers
preserve selected values/types/keys; actual config0c557149 site/exact719363 SDK
preserves output/header/order and refuses NUL before announcement/write.
Evidence: evidence/go-nix-literal-semantic-acceptance-v1.json. Initial archived
site build VCS stamping refusal1 remains; same source/tool with explicit
buildvcs=false passed, exact source/archive/binary bindings and local-work devel
metadata limit retained. No compiler/CGO/module/pin fallback. No automatic
reviewer rerun for this requested fixture correction. ModuleOptions/backend/
normal package/manual/devshell/mixed-version acceptance remain separate.
Ruby stays operational; no default/merge/deploy/lifecycle/handle79393 action.
