# HaveAPI Go generator context/raw unit

SOURCE_READY at root's ordinary commit `5ed0022adaced5bfc3c619f977755e4d22077a8b`,
tree `696a48ee78cc97ece0de436b1a8c836e8f042e31`, sole parent/base
`06865bb847a564fe20e59ea6d72856c2f01a82e3`
(tree `3f001393ef9f724ad51c2e661831a40037bd1573`). The registered
`haveapi-dependencies` worktree is clean on
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies`.
Implementer2 authored/staged the unit; root installed/signed hooks and committed
it. No implementer commit, ref change, regeneration or publication occurred.

The complete one-commit range changes exactly five paths, 530 insertions and
63 deletions:

- `clients/go/template/action.go.erb`
- `clients/go/template/request.go.erb`
- `clients/go/template/response.go.erb`
- `clients/go/spec/integration/generator_spec.rb`
- `clients/go/README.md`

[Source manifest](source-manifest.json) records each path's mode, size, SHA256,
base blob/hash and final commit/index/worktree equality. [Forward](source.diff)
and [inverse](source.inverse.diff) diffs cover the entire range; the forward
patch is 32019 bytes, SHA256
`7abc50710824a00d0ee5c4148754411b06b46661fe421c83eba6c199f7bb03bb`,
matching root's commit receipt. [History](source-series.stdout),
[stat](source-stat.stdout), empty [status](source-status.stdout), and
[receipt manifest](receipt-manifest.json) complete the bounded packet.

## Implemented contract

Invocation `Call()` delegates to `CallContext(context.Background())`;
`CallContext(ctx)` returns its existing typed action response and `CallRaw(ctx)`
returns `*RawResponse{StatusCode int, Body json.RawMessage}`. Existing
parameter-free action shortcuts gain matching context/raw methods. One request
builder owns validation and selected input/meta/namespace serialization. One
executor dispatches through the configured HTTP client, reads and closes the
body, preserves context error identity, and adds no retry. Raw mode retains
received bytes without eager decoding or HTTP/API status classification.

Typed calls retain existing HTTP/API status behavior and safely error for
missing/malformed required envelopes/output containers. Existing low-level
request helper signatures remain and use Background/shared execution. The body
request builder now returns the existing URL/path refusal before serialization
can overwrite it. Existing origin/security guards remain. Go1.16-compatible
syntax and stdlib only; no module, dependency, version, release, auth framework,
polling/OAuth2 redesign or persisted-state/migration change.

The new existing-harness example covers legacy/context/raw GET and body calls,
selected/nullable/omitted inputs, metadata/path/auth/language serialization,
parameter-free shortcuts, untouched null/large-number/meta/malformed bodies,
HTTP/API status, malformed typed responses, validation/path refusals,
cancellation before dispatch and during headers/body, deadline/client timeout,
body close, transport/read failure and no replay. These are authored assertions;
they have not yet been generated, compiled or executed by implementer2.

## Completed checks and actual failures

Declared HaveAPI lock tools: Ruby3.3.10, Go1.26.8 and GCC16.2. Static checks
passed: Ruby spec syntax0, all three ERB Ruby compilations0, embedded Go fixture
parse by `gofmt -e`0, scoped RuboCop0/no offenses, and final range whitespace0.
[Static receipt](static-quick-status.json), [RuboCop receipt](rubocop-status.json)
and their separate stdout/stderr files retain actual commands/results.
RuboCop emitted missing-extension warnings for default rbs/racc/debug and an
optional rubocop-rake suggestion; no gem/config edit suppressed them.
README API usage and behavior text received the owning writing-skill pass.

Root's [ordinary commit receipt](../dependency-implementation-root-v1/generator-commit.json)
records status0/5.991s. Its full [stdout](../dependency-implementation-root-v1/generator-commit.stdout)
and [stderr](../dependency-implementation-root-v1/generator-commit.stderr)
show HaveapiI18n/RuboCop and commit-message hooks passing, with TextWidth and
default debug-extension warnings retained. Root's first hook setup failed1
because GEM_PATH omitted declared default gems/rexml3.4.4; additive v2
install/sign both passed0. Original/v2 receipts remain in root's packet.
Quicks and the prepared watcher retain both owned gem paths plus
`/nix/store/mdxh20cd9flvz6bbr7xw0qsh1aa3mhni-ruby-3.3.10/lib/ruby/gems/3.3.0`.
No duplicate installation or hook bypass occurred.

The initial session-current call failed across a workspace package-generation
change; its ordinary retry and current handoff check succeeded with the exact
bound session. Both DEV_SESSION variables are absent. Native thread
`01a131f1-0c90-7620-8b44-f0da5e67383b` and the live saved implementer2
Sol/xhigh/workspace_write identity match. The
[precommit capture guard failure](precommit-capture-guard-failure.txt) is retained:
root's concurrent commit changed HEAD before capture. The subsequent packet
binds actual5ed; no failure is relabeled a passing product test.

## Pending root-owned steps

Reviewer0 has the complete immutable068..5ed unit/all-four High-risk review,
including the unexecuted generated-runtime gap. Source is held unchanged.
After root reconciles review and selects a fresh watcher, the finite command is:

```sh
python3 /home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language/evidence/dependency-generator-implementer2-v1/watch-generated-specs.py
```

`--all-generator-specs` selects the whole existing generator spec as an optional
broader check. The script uses the evaluated declared environment, owned caches,
offline Go settings and combined GEM_PATH. It runs the new generated Go tests
through the existing RSpec harness, whose suite helper also starts a disposable
Ruby server. It is prepared, not executed. No production API, credentials,
client regeneration, generated drift, release or installed behavior is claimed.
Root's successful bundle setup already satisfies dependencies; do not rerun the
older setup proposal in this packet.

Root maintains shared state/portal; this owning packet does not edit them.
The session remains open: [session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/).
