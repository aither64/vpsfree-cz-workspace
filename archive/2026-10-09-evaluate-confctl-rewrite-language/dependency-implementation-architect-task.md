Implement-plan release to architect0, design ownership only.

User has approved implementation of the plan. Read current plan/state and the
full applicable workspace instructions, procedures and documentation skill.
Retain same session identity/model/effort/access; no overrides or delegation.
Reconcile ONLY dependency-simplification-design.md and design.md with these
accepted choices before substantive implementation; do not design a replacement
framework, edit application sources, build/test, mutate refs, or write /tmp.

Approved Go minimum is1.26.0 including SDK consumers; generated vpsAdmin v7.0
schema replaces arbitrary runtime description/auth/validator interpretation.
Selected term0.47.0/sys0.49.0/ansi0.11.9, current transitive versions preserved.
Broader TUI redesign deferred; retain live Nix logs with operation/machine context.

Generator public interface is CallContext(ctx) returning existing typed response
and CallRaw(ctx) returning *RawResponse{StatusCode int, Body json.RawMessage}.
Existing Call() uses Background. Matching no-input action convenience methods
also get these methods. One validation/serialization/HTTP owner; raw avoids typed
output decoding and leaves HTTP/API classification to caller. Typed APIs preserve
existing status semantics and fail malformed envelopes safely. Context covers
body reading, bodies close and no retry is added. Go1.16-compatible generated
syntax retained. All changes in HaveAPI clients/go templates/tests; regenerate
client via generator, never patch client/ manually. Explicit generated license
grant required; gemspec MIT alone is not that grant. Retain supported schema and
generator revision/digest and inspect generated drift; no generic interpreter.

Small app adapter preserves known auth/MFA/reset/expiry/no replay/protected
prompts, raw null/exact-number/association mapping, ordered requests and existing
file effects. Root will coordinate generator -> client public version -> core
adapter, with independent layout/terminal units and one packaging owner. Keep
existing b8/config375 and old0c/719 intact in new isolated registered worktrees.
Review committed units after quick checks/before long acceptance. Document
owning tests, packaging root vendor/proxy and filtered stdlib helpers, config
one final pin/SDK/vendor/proxy follow-up and rollback to b8/config375.
Report concise completion and remaining actual gaps; no new user decisions.
