# Direct warning authentication-boundary remediation

Implementer2 owns this bounded step9 correction in the existing clean frozen
confctl-gendata-warning root atabe2043ad00f52b13784e8872ee6f718a2a1942c,
tree34ca02dfb75f90d85b2555841ac109554fc30029/soleba788de parent.
Read COMPLETE go-gendata-warning-review.md and its native binding, original
review packet plus go-gendata-warning-review-reference-correction.md, prior
source assignment/activation/design/dispositions and all applicable guidance.
Actual root-level series.json owns history; no guessed diffs/series.json.
Saved imp2 Sol/xhigh/implementation/workspace_write/no overrides/delegation.

Lead accepts Important G2W-F1 and selects its smallest owning correction.
authenticationError currently uses recursive errors.As; a WarningError with an
older AuthenticationError in its trusted cause chain suppresses the current
required outer wrapper. The accepted API requires the current authentication
failure boundary while keeping safe WarningError and original cause unwrap.

Authorize ONLY minimal auth.go authenticationError classifier/comment edit
and owning warning_test.go regressions. Replace recursive cause-chain detection
with direct outer *AuthenticationError recognition. Nil stays nil; an already
outer AuthenticationError remains exact to avoid duplicate internal auth
wrappers. Every other error, including WarningError whose original cause has
an older auth wrapper, receives this attempt's outer AuthenticationError.
Do not change AuthenticationError.Error/Unwrap, WarningError.Error/Unwrap,
warning dispatch/constructor/I/O, prompt redaction/context, request/clock/auth
steps/coercion/token state or any other source. This is a direct correction
to the already accepted outer-boundary invariant, no new policy/framework.

Add meaningful finite actual Authenticate regressions with a trusted sink
returning an AuthenticationError obtained from an earlier actual failed
Authenticate and a wrapper around that same error. Verify the concrete returned
outer *AuthenticationError, its immediate WarningError cause, exact fixed safe
authentication-failed warning text and original nested cause identity through
Unwrap/errors.Is/As, with one body-close-before-warning/no later dispatch/cache/
auth state. Include resource-warning nested-cause behavior as appropriate,
asserting concrete outer WarningError rather than confusing recursive As with
the current boundary. Existing tests/helper recursive As checks may need a
small owning assertion adjustment for these new cases, without weakening
ordinary classification/secret-safe message assertions. No arbitrary error
contents printed. No restriction of sink domain or hidden As/Unwrap workaround.

First run the new exact focused regressions against current production source
to preserve actual failure and checked source. Then correct only the classifier,
run those regressions and relevant existing provider warning/auth/request/
expiry/bindings/redaction/file cases from prior finite selection; statically
record the exact selector before launch. UI/prompt/source dependencies are
unchanged; no unrelated dependency test replay. Affected gendata vet, two-file
format and staged/unit/fullrange whitespace, same declared Go/local/offline/
defaultCGO/own cache/environment route and ordinary hooks. Preserve exact
argv/env/CWD/DEVNULL/separate full stdout/stderr/native statuses and every
failure preimage. No native/transport/listener/TTY/PTY/child/network/original/
package/fullmodule/race/long check. Do not reconstruct missing prior streams.

Amend only owning warning capability through ordinary hooked commit-F, keep
exact ba788de prompt dependency and all ancestors/source blobs frozen. Message
describes the final safe warning/outer-auth contract within80 columns. No fixup
commit, hidden bypass, sign/install/config/provider/pin mutation. Final629 source
rows; now624 protected parent entries outside description.go/vpsadmin.go/auth.go
and the two new warning paths. Description/vpsadmin/warning.go stay byte-exact
to reviewedabe; only auth.go and warning_test.go differ fromabe. Preserve old
abe object/release/check/manifest/diffs/report as historical evidence, no overwrite.
Release a DISTINCT correction packet/source/failure/check/hook/full-index diff/
raw metadata/history binding. All other root/Expected/normalizer/tracking/
portal/artifact-writer/default/merge/push/deploy/lifecycle/I2/I3/79393 actions
excluded; source/index/ref held after delivery.

Lead directly verifies under mandatory-review step9; no automatic reviewer
rerun merely to confirm this requested narrow correction. Escalate if the
correction needs another design/scope/API change. Important G2C-H1 remains open
for final corrected shared-formatter assembly and complete history review;
no native/public/wholebranch/product/full29 readiness follows. Session open.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
