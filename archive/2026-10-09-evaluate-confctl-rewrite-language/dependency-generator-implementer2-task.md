Implementation release: HaveAPI generator context/raw unit ONLY.

User explicitly approved and requested implementation. Retained session identity,
Sol/xhigh/workspace_write and native context must match before action/delivery.
Read workspace AGENTS + applicable routed procedures and documentation skill;
read haveapi-dependencies/AGENTS.md, README/component README and current accepted
dependency-simplification-design.md/design.md. Architect0 is reconciling those
two docs now: wait for its accepted interface section if not present yet.

Own application edits ONLY in the NEW worktree
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/haveapi-dependencies
branch <slug>-go-dependencies, base06865bb847a564fe20e59ea6d72856c2f01a82e3.
Root created/registered it; initial post-checkout hook failed on unsigned config,
but files/branch are intact and clean. Inspect hook configuration/custom hook
sources. Prepare declared Nix/Ruby hook environment and normal trust/install
instructions; do not bypass hooks or share mutable gems with another session.
Root owns committing/signing refs and long/uncertain checks; report required env
setup/watch commands rather than launch uncertain builds/integration tests.

Implement through clients/go templates and existing generator specs:
1. Invocation CallContext(ctx) returns existing typed response; Call() delegates
with Background. Add matching methods on existing parameter-free action shortcuts.
2. CallRaw(ctx) returns *RawResponse{StatusCode int, Body json.RawMessage}; raw
body stays untouched without eager typed decoding. Caller owns HTTP/API status
classification. Validate/serialize the same inputs and make only one dispatch.
3. Share existing request building/execution, add context covering headers/body,
always close body, preserve errors.Is context identity, no retries. Preserve
source-compatible old low-level request helpers using Background/shared owner.
4. Typed calls preserve current HTTP/API status semantics and safely error on
missing/malformed envelopes/output container rather than panic. Return path/origin
errors before dispatch; keep existing security guards.
5. Go1.16-compatible emitted syntax and no external Go dependencies. Avoid broad
auth/description/validator framework and unrelated OAuth2/polling redesign.
6. Extend existing generated integration specs for legacy/context/raw, selected
GET/body input serialization/validation, cancellation before/during headers/body,
body close/no replay, raw null/exact-number/meta, malformed typed envelopes and
unsafe paths. Add concise generator/client usage docs for new APIs.

Do NOT edit vpsadmin-go-client/client manually, regenerate/publish yet, alter
version/release/channel/dependencies unrelated to this unit, or touch accepted
b8/config375/old inputs. No /tmp roots/raw-source snapshots. Keep compact evidence
under tracking/evidence/dependency-generator-implementer2-v1; root records shared
state. Stage only owned source. Report SOURCE_READY with exact files/diff,
quick-check receipts and any needed long check/setup commands; no commit/ref/push.
