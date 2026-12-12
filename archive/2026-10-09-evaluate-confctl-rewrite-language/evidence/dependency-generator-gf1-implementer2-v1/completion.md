# G-F1 correction handoff

SOURCE_READY for root's direct step9 inspection and ordinary owning amend.
HEAD remains `5ed0022adaced5bfc3c619f977755e4d22077a8b`, tree
`696a48ee78cc97ece0de436b1a8c836e8f042e31`, sole parent
`06865bb847a564fe20e59ea6d72856c2f01a82e3`. No commit/sign/ref/runtime
operation was performed by implementer2. Source/index are now held.

Exactly two paths staged, no tracked unstaged changes:
`clients/go/template/request.go.erb` and
`clients/go/spec/integration/generator_spec.rb`; correction91+/3-.
The request change only places successful-response deferred Close after the
unchanged client.do error/context-preference branch. http.Client.Do retains
ownership of its already-closed redirect-refusal response. Successful read,
close and raw/typed behavior are unchanged.

The existing generated fixture gains TestContextRawRedirectResponseOwnership:
302 plus Location through its supported custom Transport and CheckRedirect,
with a counted body that panics on a second Close or read-after-close. Sixteen
cases cover GET/POST legacy Call, CallContext, CallRaw and low-level helpers.
Refusals require errors.Is(refusal), one dispatch, one policy callback and one
Close. ErrUseLastResponse contrasts nil Do error with an open body that is read
and closed once; raw status/body and typed/low-level decoded value are checked.
These are authored regressions; no generated execution is claimed.

[Final source manifest](source-final-manifest.json) binds exact modes/sizes/
hashes/blobs, staged/working equality and unchanged three other original unit
paths. [Correction](correction.diff), [inverse](correction.inverse.diff) and
[whole capability](full-capability.diff) include all source deltas. Whole
capability remains five paths,617+/62-, one owning capability/no migrations.
[Series](series.stdout), [final status](final-status.stdout), preimages and
[receipt manifest](receipt-manifest.json) remain in this directory. The earlier
CHECK_BLOCKED source-manifest.json is preserved as the interim checkpoint.

All requested static checks passed in the restored original declared environment:
Ruby spec syntax0/0.048s, three ERB compilations0/0.170s, embedded Go fixture
parse/format0/0.019s, scoped RuboCop0/5.668s, whitespace0/0.013s; staged-whitespace
also0. [Actual argv/environment/status](static-quick-status.json) and separate
raw streams are retained. Gofmt stdout was discarded to avoid a raw source copy.
RuboCop's optional extension suggestion and rbs/racc/debug extension warnings
remain unmodified. No generated Go compilation or runtime/integration ran.

The first static launch failed1 before Ruby began because the original declared
Ruby/Go/GCC store paths were absent. [Failure receipt](static-launch-failure-v1.json)
and its tool-output traceback transcription remain; no child status is invented.
Root restored exact ordinary client-go/default environments, matching archived
PATH/GEM_PATH/RUBYLIB and unchanged lock, with rooted profiles. The additive
[restoration receipt](../dependency-implementation-root-v1/generator-environment-restoration-v1.json)
binds that result. The successful same-env rerun retains both owned gem paths
and declared Ruby default GEM_PATH; no version/dependency/compiler fallback.

Root next inspects this exact held delta and runs ordinary hooks/amend, then
its selected fresh watcher runs the existing generated context/raw integration
example (original watch-generated-specs.py). G-F1 has no automatic confirmation
review rerun under the accepted disposition. Prior reviewed5ed report and all
old evidence are unchanged; correction hooks/runtime remain pending. Licensing
is still unanswered and separate. Existing README contract needs no change for
this ownership fix. Root maintains shared state/portal.

Session remains open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
