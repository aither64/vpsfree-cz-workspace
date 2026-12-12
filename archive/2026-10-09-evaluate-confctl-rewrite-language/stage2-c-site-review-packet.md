# Stage 2 C site-module final review

Review the completed committed site-only deliverable in all four lanes:
general, architecture/repetition, scope/proportionality, risk/compatibility.
Overall risk is high: cross-project executable SDK and persisted site state.
Selected independent reviewer is retained reviewer0, gpt-6.1-sol/xhigh/read_only.
Use saved settings, no overrides or nested review agents.

Session: `2026-10-09-evaluate-confctl-rewrite-language`.
Tracking owner: `/home/aither/workspace/ai/vpsfree.cz/work/2026-10-09-evaluate-confctl-rewrite-language`. Read plan.md, state.md and stage2-design.md,
especially C handoff and v2 prerequisite follow-through.
Application worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/vpsfree-cz-configuration`.
Base/initial feature start: `6e4947b52abe103c582bfab2d0b37a8f17a7c02d`. Head: `67e9be86bbb1bdfc369ba1ce194f60a4462b2af4`.
Complete chronological base-to-head series is ONE commit:
`67e9be86bbb1bdfc369ba1ce194f60a4462b2af4` — extensions: package Go netboot and runtime handlers.
Full final and affected diff are identical: `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-c-site-final.diff` (SHA256 `52e2e20ba4efbfcb220cfaa1ea71c243f693e98811fd068f5983c28a8789f375`).
No obsolete intermediate source commits or dependency streams exist here.
No migrations, conversion, rollout, release or production adoption. No earlier
site version was externally adopted; experimental bundled code remains in core
until a separately reviewed C removal/composition slice. No branch merge approved.
Please independently conclude on complete history and migration lineage.

## Contract and owners

Requested result: separately packaged configuration-owned Go netboot/runtime
handlers, pinned only to reviewed public SDK B, preserving current selection,
state, ordering and protocol. Configuration owns site behavior and static
registry.nix declarations/finite ten-source list. default.nix returns package,
bound operational registry, private fixture template from the same declarations.
Public import is github.com/vpsfreecz/confctl/extension; no private core imports.
Handler/pure-test bytes equal core B copies; entrypoint only changes its own
site module import. New public Peer/Serve subprocess tests exercise inherited
FD3/4 and finite services, failure ordering, state and cancellation.
No schema/wire/core/SDK API changes, no automatic discovery/rebinder.
Operational registry is immutable standard Nix JSON, exact source hashes and
package executable. Fixture template has empty bindings/@SITE@ and is not a
loadable authority. Live finite binding belongs to existing core A2 loader.

SDK owner/worktree is read-only confctl at
`719363dbce6d360db0eccbab6a694e026015d0c4`.
Version `v1.0.1-0.20261010191747-719363dbce6d`, Go1.23, Sum
`h1:0m9lfz/WupZNrNtzR32JrEmf5y1KGHlyRN3qJDY9drA=`, GoModSum
`h1:7DPDEtyyh6HeQ/0d+/xnIxjWXKqW5TSsdVl1I6hwGis=`. No local replace or invented release.
Actual SDK downloaded bytes were compared with B; see sdk acceptance below.
Actual consumers: this site's imports/module pin; core bundled site and
cmd/vpsfree-confctl-ext retained temporarily; core fixture/package registry
consumers and site/handler_test private core conformance belong to next C slice.
No normal core->configuration input is introduced. Configuration shell/flake
adoption and reviewed CLI pin follow site acceptance then reviewed core C.

Ten changed paths only: root README pointer plus extensions README, go.mod,
go.sum, default.nix, registry.nix, cmd entry, internal/site handler, pure tests,
public protocol tests. Documentation is owning extensions/README.md and root
README; lasting finite authority/state/failure/opt-in boundaries are explained.
This commit intentionally bundles module/package/declarations/tests because they
make one independently executable site contract. Core removal and configuration
flake input/shell adoption remain separate reviewable deliverables.
Protected production flake/lock, Ruby scripts, kernels.nix, Gemfile/lock and hooks
are exact base bytes. Core719 and retained41+B21 records are unchanged.

## Checks and evidence

Read evidence/stage2-c-site-quick-checks.json: focused public protocol 12.072s,
full Go module 1.321s, vet 3.132s, site race 28.864s; all exit0/empty stderr,
actual source maps equal v1 before/after. Go1.26.5 declared quick environment,
accepted SDK module cache, GOPROXY=off and readonly module. V2 changes only the
measured vendorHash/comment and one README word, with exact inverse proofs;
all Go files unchanged. No redundant Go rerun was required.
V2 freeze `/tmp/2026-10-09-evaluate-confctl-rewrite-language-stage2-c-site-source-freeze-v2.json`
SHA256 `d897bb1967a019d0ef87a094b10f375ddc4f0438d588c8dc14aa32467992f3ee`.
Declared nixfmt1.5.0 formatting/check and whitespace passed. Active Nixfmt
precommit and commit-message hooks passed in 3.156s; width warnings are
nonblocking and message meets repository's 80-column rule.
Whole-shell re-entry had temporal missing prerequisites and began standard
builds; lead stopped the exact owned request before git commit. No hook failure,
bypass or success is claimed for that attempt. Cached declared Ruby/Git/nixfmt
complete44-node reference proof then actual hooks succeeded. Inspect raw captures
linked from evidence/stage2-c-site-committed-source.json.

Useful curated receipts (all under tracking):
- evidence/stage2-c-sdk-acceptance.json
- evidence/stage2-c-site-environment.json
- evidence/stage2-c-site-quick-checks.json
- evidence/stage2-c-site-source-acceptance-v2.json
- evidence/stage2-c-site-vendor-hash.json
- evidence/stage2-c-site-prerequisite-acceptance.json
- evidence/stage2-c-site-prerequisite-recovery.json
- evidence/stage2-c-site-committed-source.json

Vendor hash is actual expected fakeHash-mismatch output
`sha256-MpAABlGxZ0PcTpdiKVAwcrmfi+367zuuu3WH5ipsg/4=`; discovery exited1,
not package success. Its impure-env option was ignored by daemon (warning retained);
proxy-only enforcement is not certified. One exact checksum-pinned SDK downloaded.
Package uses configuration's exact Go1.26.8/Nixpkgs inputs, not quick Go1.26.5.
Full package/text dry plan lists745 derivations and is REFUSED before realization.
Architecture diagnosis selects one additional stdenv output query, not compiler
or bootstrap build. Query/capacity/copy/replan gates remain parent-owned; no
package success/runtime/equivalence claim. Signed output recovery doesn't alter
source design. Package realization and operational registry/source-bound checks
wait for this committed final review and accepted exact replan.

## Boundaries

No production defaults, production confctl input/channel, Ruby scripts, SDK wire1.0,
state format or services are changed. Mixed Ruby/Go state behavior remains existing
experimental contract; actual cross-package core executable/SSH conformance is
pending next slice. No fleet call, benchmark/image, timeout/cap/retry, helper,
new framework, deployment, release, merge or session closure is authorized.
41+B21 retained cases alone cannot prove all29 command/deployment variants or full
rewrite readiness. Report concrete findings ordered by severity and distinct
lane conclusions plus residual package/integration limits. Stay read-only,
read mandatory-change-review and all four references, verify same-session and
exact head, inspect actual source/commits/artifacts directly. Do not run checks,
Nix/network/probes/builds or inspect canceled benchmark raw logs. Return report
through the same-session team channel; parent records disposition.
