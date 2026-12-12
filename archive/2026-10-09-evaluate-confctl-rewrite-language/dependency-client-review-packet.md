# Complete generated vpsAdmin client final review

Independent final review for retained reviewer0; use saved Astra/xhigh/read_only
settings, no overrides or nested reviewers. Verify session/current/env/live and
native actual read-only/never before source access; resolve any mismatch.
Read /home/aither/.codex/skills/mandatory-change-review/SKILL.md and ALL FOUR
full references. Overall risk HIGH: public generated/authentication/protocol
contract, intentional source compatibility changes and cross-project consumers.

## Requested outcome and immutable binding

User requested maintained-library simplification, explicitly required generator
ownership of generated changes, approved vpsAdmin v7.0 and Go1.26 for confctl/SDK.
User has now explicitly approved the exact proposed MIT license with "yes,
continue". Grant/proposal preserved in root evidence. No default merge/release,
production action or live authentication is authorized.

Workspace/session: /home/aither/workspace/ai/vpsfree.cz,
2026-10-09-evaluate-confctl-rewrite-language.
Tracking: work/<slug>/{plan,state,design}.md and
 dependency-simplification-design.md. Worktree:
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsadmin-go-client-dependencies
Branch: 2026-10-09-evaluate-confctl-rewrite-language-go-dependencies.
Complete base1d9240f3d27b5831baf3694baab5fe06294875d8 ->
head6c3b341d4dad728c65ca0bc3eaa87d1152e40f1c,
tree9ce4dfd7601449b500459443fa1e5d0260e9b434; exactly ONE sole-parent
commit: Regenerate client with cancellable raw v7 actions.
612 paths,44361+/18118-. Full binary diff2852720B/SHA256
5eb9f490d7a6879570a203b121c98c314b5e1a67b19900c19de6bd2e200930d1;
compressed evidence/dependency-implementation-root-v1/client-source.diff.gz.
Lead rechecked clean actual disk/index/head and every682 emitted file.

## Deliverable, history and compatibility

One generated capability: actual captured-v7 schema and corrected published
HaveAPI generator3883cd825b770722117e7ae9557856b2b215dbb7. All client/ files
were copied byte-exact from emitted output.50 emitted-absent files removed;
README explains context/raw usage, generator/schema identity, regeneration and
source-breaking upgrade limits; LICENSE is exact approved MIT proposal.
No hand-edited generated files. Existing go.mod Go1.16 kept; generator emitted
module-only go.mod. No external dependencies or module update stream here.

Complete generated Go census648->682:84added/50removed/476modified/122identical.
No intermediate generation or superseded implementation is committed. No repeated
pin/schema/generated-artifact stream: one final regeneration. NO MIGRATIONS,
state conversions, database/server changes, coordinated host updates or externally
consumed intermediate version. Old published client pins remain intact. Revert
is a software/module pin rollback and cannot undo server API actions.

Review the ENTIRE actual diff, including inherited generator changes already in
068 but absent from old client1d9240, not just new context/raw APIs. Inherited
localization and ValidationError language association (sync.Map/unsafe uintptr/
finalizer), helper changes and actual schema refresh are in scope. Bounded drift
investigation is preparation, not independent review; inspect its claims.
Reachable source removals include NewsLog input Message, Node.Update hardware
inputs, SecurityAdvisory.NodeStatus localized notes/node association.50 stale
v5/v6 files are disconnected from old wrappers yet exported constructors can
have direct external callers. Captured OAuth revoke origin changed, existing
explicit allow policy retained. README carries upgrade guidance. Preserve old
pins; do not require shims or a generic runtime interpreter.

Provider contract: CallContext(ctx) returns existing typed response;
CallRaw(ctx) -> *RawResponse{StatusCode int, Body json.RawMessage}; complete raw
bytes/status without envelope classification, one request/no retry; context
through body read. Legacy Call/low-level signatures remain. Generated code
retains Go1.16-era syntax. Generator3883 was independently reviewed as5ed:
only Important G-F1 (redirect policy double Close), exact narrow fix+16cases
folded/verified under step9, no confirmation-only rerun. That generator review
is separate and does not certify this complete generated client's inherited code.

## Consumers and non-goals

Actual proposed confctl adapter is frozen/uncommitted in confctl-dependencies,
internal/gendata/{auth,vpsadmin}.go plus associated14 paths. Imp3 static report
finds all8 consumed CallRaw actions and9 auth setters; no actual public pin or
adapter compilation yet. Its known auth/reset/expiry/prompt/cancellation/no replay,
raw exact-number/null/association/order/partial-file tests remain later.
Existing canonical terraform-provider-vpsadmin29b47dd96c292dfa35412c8a5f21f8383cf90ddc
pins1d9240; vpsf-status5f6db13103bf652e69b7b879a69e98794075e64e pins45a517.
Inspect representative source/contracts at actual pins as needed. Those consumers
are not upgraded here. No TUI redesign, runtime arbitrary OPTIONS interpreter,
hand restored generated shim, auth redesign or OAuth policy bypass.
Accepted confctl b8/config375 remain clean unchanged. Source-only client adoption
order: reviewed generator -> reviewed/licensed public client -> actual public
module resolution -> confctl adapter -> later single configuration follow-up.

## Evidence and acceptance

All relative paths below are under tracking. Root evidence directory:
evidence/dependency-implementation-root-v1/
- regeneration-adoption.json, regenerated-files.json.gz: actual output schema
  digest0eff1941670f0a7b344e6c9c8fb67c936c2bcf8f3ce19e1cfcfd1ce880d93fb8.
- client-quicks.json and actual stdout/stderr: declared Go1.26.8/GCC15.3 shell,
  GOTOOLCHAINlocal/CGO1, offline: go test -modreadonly ./... -count1 native0/
  32.727s (no test files), vet0/7.838s, gofmt0/.439s, whitespace0/.139s.
  All682 tested generated hashes equal committed source; only final prose/license
  changed afterward. Declared staged whitespace0/.127s; no hook framework or actual
  hook executables declared/present, ordinary git commit without bypass.
- client-license-grant.json/client-LICENSE.proposed; client-commit stdout/stderr,
  client-commit-binding.json (corrects evidence JSON key collision: process status
  was overwritten by clean worktree string; actual exit0/stdout remain).
- generator-gf1-amend.json, generator-integration.json:10examples/0failures,
  native0/38.425s; original RSpec captures child Go streams internally.
- generator-ci-final-summary.json and individual final receipts: exact3883
  hosted Ruby3.2/3.3/3.4 RSpec/i18n/RuboCop all success.
- regeneration-module-guard-v1-failure.json: wrapper failed1 before copy on
  overstrict go.mod byte match; preserved Go1.16, reused same successful output.
- exact original environment restoration and first SSH missing-path failure
  retained; no version fallback/CGO override/replace/private cache.

evidence/dependency-client-drift-architect0-v1/{README.md,inventory.json}:
complete source census/schema-vs-generator dispositions; no runtime claim.
evidence/dependency-api-implementer3-v1/actual-generated-static-v1.{md,json}:
finite actual interface fit only. Client README is owning public contract and
upgrade guidance; no rollout record is mixed into it.

Not proven: Go1.16 native compiler, live API/auth, exhaustive external consumer
compatibility, actual confctl adapter or final package/installed acceptance.
Review read-only, no builds/tests/network/registration/source/tracking writes.
Return distinct four-lane findings with severities and exact refs, explicit
whole-branch history/repeated-stream/NO-MIGRATIONS conclusion, exact final binding
and residual gates. Lead owns recording, disposition and publication.
